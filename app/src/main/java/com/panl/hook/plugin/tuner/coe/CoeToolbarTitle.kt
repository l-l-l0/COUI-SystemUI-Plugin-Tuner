package com.panl.hook.plugin.tuner.coe

import android.content.Context
import android.graphics.Rect
import android.graphics.Typeface
import android.util.TypedValue
import android.view.View
import android.view.ViewGroup
import android.view.ViewTreeObserver
import android.widget.LinearLayout
import android.widget.TextView
import kotlin.math.max
import kotlin.math.min

/**
 * ToolbarHookScale / CouiToolbarHookFade 的移植：设置页 CollapsingToolbar 标题的
 * 「缩放」和「淡入淡出」两套 pre-draw 动画。
 *
 * 两者的 onPreDraw 在 jadx 里都没反编译出来，这里是按 smali 逐条指令还原的：
 * - 第一帧做布局改造（AppBarLayout 加高、RecyclerView 顶 padding、去掉 behavior、
 *   关闭 clipChildren/clipToPadding、scrollToPositionWithOffset），然后 return false 跳过这一帧绘制
 * - 之后每帧按 scrollOffset 算进度并更新标题，返回 true
 * - 滚动状态从「滚动中」回到「空闲」且进度停在中间时，post 一次 smoothScrollBy 吸附到两端
 */

private const val TITLE_TAG = "ToolbarHook"

// ----------------------------------------------------------------------
// 缩放（ToolbarHookScale）
// ----------------------------------------------------------------------

internal object CoeToolbarScale {

    fun applyAntiFlickerMagic(decorView: ViewGroup, appBar: ViewGroup) {
        val context = appBar.context
        val toolbar = findViewByClassNameKeyword(appBar, "COUIToolbar") as? ViewGroup ?: return
        val recycler = findViewByClassNameKeyword(decorView, "RecyclerView") as? ViewGroup ?: return
        val title = CoeReflect.invoke(toolbar, "getCOUITitleTextView") as? TextView ?: return

        val expandedHeightDp = CoeKeys.int(CoeKeys.TOOLBAR_EXPANDED_HEIGHT, 100)
        val expandedScale = CoeKeys.float(CoeKeys.TOOLBAR_EXPANDED_FONT_SCALE, 1.94f)
        val collapsedScale = CoeKeys.float(CoeKeys.TOOLBAR_COLLAPSED_FONT_SCALE, 1.1f)
        val expandedWeight = CoeKeys.int(CoeKeys.TOOLBAR_EXPANDED_WEIGHT, 450)
        val collapsedWeight = CoeKeys.int(CoeKeys.TOOLBAR_COLLAPSED_WEIGHT, 500)
        val titleOffsetYPercent = CoeKeys.int(CoeKeys.TOOLBAR_TITLE_OFFSET_Y, 95) / 100.0f
        val titleOffsetXDp = CoeKeys.int(CoeKeys.TOOLBAR_TITLE_OFFSET_X, 45)

        appBar.viewTreeObserver.addOnPreDrawListener(
            ScalePreDrawListener(
                context, expandedHeightDp, appBar, recycler, toolbar, title,
                collapsedScale, expandedScale, titleOffsetYPercent, titleOffsetXDp,
                collapsedWeight, expandedWeight
            )
        )
    }

    private class ScalePreDrawListener(
        private val context: Context,
        private val expandedHeightDp: Int,
        private val appBarLayout: ViewGroup,
        private val recyclerView: ViewGroup,
        private val toolbar: ViewGroup,
        private val titleTextView: TextView,
        private val collapsedScale: Float,
        private val expandedScale: Float,
        private val titleOffsetYPercent: Float,
        private val titleOffsetXDp: Int,
        private val collapsedWeight: Int,
        private val expandedWeight: Int
    ) : ViewTreeObserver.OnPreDrawListener {

        var extraHeightPx = 0
            private set
        var lastOffset = 0
            private set
        private var lastScrollState = 0
        private var isFirstFrame = true

        override fun onPreDraw(): Boolean {
            try {
                if (isFirstFrame) {
                    isFirstFrame = false
                    extraHeightPx = max(1, dpToPx(context, expandedHeightDp))
                    val total = appBarLayout.height + extraHeightPx
                    val topPadding = CoeToolbarLayoutCompat.prepare(
                        appBarLayout, recyclerView, total, extraHeightPx
                    )
                    appBarLayout.layoutParams.height = total
                    recyclerView.setPadding(
                        recyclerView.paddingLeft, topPadding,
                        recyclerView.paddingRight, recyclerView.paddingBottom
                    )
                    clearCoordinatorBehavior(appBarLayout)
                    toolbar.clipChildren = false
                    appBarLayout.clipChildren = false
                    recyclerView.clipToPadding = false
                    CoeToolbarLayoutCompat.expandList(recyclerView)
                    appBarLayout.requestLayout()
                    return false
                }

                lastOffset = CoeToolbarLayoutCompat.scrollOffset(recyclerView, extraHeightPx, lastOffset)
                val progress = lastOffset.toFloat() / extraHeightPx.toFloat()
                updateScaleTitle(
                    progress, extraHeightPx, appBarLayout, toolbar, titleTextView, context,
                    collapsedScale, expandedScale, titleOffsetYPercent, titleOffsetXDp,
                    collapsedWeight, expandedWeight
                )

                val scrollState = CoeReflect.invoke(recyclerView, "getScrollState") as Int
                if (scrollState == 0 && lastScrollState != 0 &&
                    lastOffset >= 1 && lastOffset < extraHeightPx
                ) {
                    val captured = lastOffset
                    recyclerView.post {
                        val extra = extraHeightPx
                        if (captured < extra / 2) {
                            CoeReflect.invoke(recyclerView, "smoothScrollBy", 0, -captured)
                        } else {
                            CoeReflect.invoke(recyclerView, "smoothScrollBy", 0, extra - captured)
                        }
                    }
                }
                lastScrollState = scrollState
            } catch (t: Throwable) {
                CoeLog.error(TITLE_TAG, "scale-layout", "title layout update failed", t)
            }
            return true
        }
    }

}

private fun updateScaleTitle(
    progress: Float,
    extraHeightPx: Int,
    appBar: View,
    toolbar: View,
    title: TextView,
    context: Context,
    collapsedScale: Float,
    expandedScale: Float,
    titleOffsetYPercent: Float,
    titleOffsetXDp: Int,
    collapsedWeight: Int,
    expandedWeight: Int
) {
    val height = extraHeightPx.toFloat()
    val translate = height * progress
    appBar.translationY = -translate
    toolbar.translationY = translate
    CoeToolbarBlurCompat.update(appBar)

    val inverse = 1.0f - progress
    val scale = ((expandedScale - collapsedScale) * inverse) + collapsedScale
    title.pivotX = 0.0f
    title.pivotY = title.height / 2.0f
    title.scaleX = scale
    title.scaleY = scale
    title.translationY = height * titleOffsetYPercent * inverse
    title.translationX = (-dpToPx(context, titleOffsetXDp)) * inverse
    title.typeface = Typeface.create(
        Typeface.SANS_SERIF,
        collapsedWeight - (inverse * (collapsedWeight - expandedWeight)).toInt(),
        false
    )
}

// ----------------------------------------------------------------------
// 淡入淡出（CouiToolbarHookFade）
// ----------------------------------------------------------------------

private const val EXPANDED_HEIGHT_DP = 42
private const val EXPANDED_SCALE = 1.92f
private const val TITLE_OFFSET_Y_PERCENT = 1.35f
private const val TITLE_OFFSET_X_DP = 23

internal object CoeToolbarFade {

    fun applyAntiFlickerMagic(decorView: ViewGroup, appBar: ViewGroup) {
        val context = appBar.context
        val toolbar = findViewByClassNameKeyword(appBar, "COUIToolbar") as? ViewGroup ?: return
        val recycler = findViewByClassNameKeyword(decorView, "RecyclerView") as? ViewGroup ?: return
        val title = CoeReflect.invoke(toolbar, "getCOUITitleTextView") as? TextView ?: return

        val collapsedScale = CoeKeys.float(CoeKeys.TOOLBAR_COLLAPSED_FONT_SCALE, 1.1f)
        val collapsedWeight = CoeKeys.int(CoeKeys.TOOLBAR_COLLAPSED_WEIGHT, 500)
        val expandedWeight = CoeKeys.int(CoeKeys.TOOLBAR_EXPANDED_WEIGHT, 450)
        val expandedTitleOffsetXPx = CoeKeys.int(CoeKeys.TOOLBAR_FADE_TITLE_OFFSET_X, 0)
            .coerceIn(-100, 100) * context.resources.displayMetrics.density

        appBar.viewTreeObserver.addOnPreDrawListener(
            FadePreDrawListener(
                title, collapsedWeight, context, appBar, recycler, toolbar,
                collapsedScale, expandedTitleOffsetXPx, expandedWeight
            )
        )
    }

    private class FadePreDrawListener(
        private val titleTextView: TextView,
        private val collapsedWeight: Int,
        private val context: Context,
        private val appBarLayout: ViewGroup,
        private val recyclerView: ViewGroup,
        private val toolbar: ViewGroup,
        private val collapsedScale: Float,
        private val expandedTitleOffsetXPx: Float,
        private val expandedWeight: Int
    ) : ViewTreeObserver.OnPreDrawListener {

        var extraHeightPx = 0
            private set
        var lastOffset = 0
            private set
        private var lastScrollState = 0
        private var isFirstFrame = true
        private var largeTitleView: TextView? = null

        override fun onPreDraw(): Boolean {
            try {
                if (isFirstFrame) {
                    isFirstFrame = false
                    titleTextView.typeface =
                        Typeface.create(Typeface.SANS_SERIF, collapsedWeight, false)
                    titleTextView.pivotX = 0.0f
                    titleTextView.pivotY = titleTextView.height / 2.0f

                    val large = TextView(context)
                    large.text = titleTextView.text
                    large.translationX = expandedTitleOffsetXPx
                    large.setTextSize(
                        TypedValue.COMPLEX_UNIT_PX,
                        titleTextView.textSize * EXPANDED_SCALE
                    )
                    large.typeface = Typeface.create(Typeface.SANS_SERIF, expandedWeight, false)
                    large.setTextColor(titleTextView.currentTextColor)
                    large.setPadding(
                        dpToPx(context, TITLE_OFFSET_X_DP),
                        dpToPx(context, (EXPANDED_HEIGHT_DP * TITLE_OFFSET_Y_PERCENT).toInt()),
                        dpToPx(context, TITLE_OFFSET_X_DP),
                        dpToPx(context, 8)
                    )
                    large.measure(
                        View.MeasureSpec.makeMeasureSpec(
                            context.resources.displayMetrics.widthPixels,
                            View.MeasureSpec.EXACTLY
                        ),
                        0
                    )
                    extraHeightPx = max(1, large.measuredHeight)

                    val total = appBarLayout.height + extraHeightPx
                    val topPadding = CoeToolbarLayoutCompat.prepare(
                        appBarLayout, recyclerView, total, extraHeightPx
                    )
                    appBarLayout.layoutParams.height = total
                    recyclerView.setPadding(
                        recyclerView.paddingLeft, topPadding,
                        recyclerView.paddingRight, recyclerView.paddingBottom
                    )
                    appBarLayout.addView(
                        large,
                        LinearLayout.LayoutParams(
                            LinearLayout.LayoutParams.MATCH_PARENT,
                            LinearLayout.LayoutParams.WRAP_CONTENT
                        )
                    )
                    largeTitleView = large

                    clearCoordinatorBehavior(appBarLayout)
                    toolbar.clipChildren = false
                    appBarLayout.clipChildren = false
                    recyclerView.clipToPadding = false
                    CoeToolbarLayoutCompat.expandList(recyclerView)
                    appBarLayout.requestLayout()
                    return false
                }

                lastOffset = CoeToolbarLayoutCompat.scrollOffset(recyclerView, extraHeightPx, lastOffset)
                val progress = lastOffset.toFloat() / extraHeightPx.toFloat()
                updateFadeTitle(
                    progress, extraHeightPx, lastOffset, appBarLayout, toolbar,
                    titleTextView, largeTitleView, context, collapsedScale
                )

                val scrollState = CoeReflect.invoke(recyclerView, "getScrollState") as Int
                if (scrollState == 0 && lastScrollState != 0 &&
                    lastOffset >= 1 && lastOffset < extraHeightPx
                ) {
                    val captured = lastOffset
                    recyclerView.post {
                        val extra = extraHeightPx
                        if (captured < extra / 2) {
                            CoeReflect.invoke(recyclerView, "smoothScrollBy", 0, -captured)
                        } else {
                            CoeReflect.invoke(recyclerView, "smoothScrollBy", 0, extra - captured)
                        }
                    }
                }
                lastScrollState = scrollState
            } catch (t: Throwable) {
                CoeLog.error(TITLE_TAG, "fade-layout", "title layout update failed", t)
            }
            return true
        }
    }

}

private fun updateFadeTitle(
    progress: Float,
    extraHeightPx: Int,
    lastOffset: Int,
    appBar: View,
    toolbar: View,
    title: TextView,
    largeTitle: TextView?,
    context: Context,
    collapsedScale: Float
) {
    val translate = extraHeightPx * progress
        appBar.translationY = -translate
        toolbar.translationY = translate
        CoeToolbarBlurCompat.update(appBar)

        val fadeStart = dpToPx(context, EXPANDED_HEIGHT_DP + 10)
        val fadeEnd = extraHeightPx - dpToPx(context, 24)
        val fadeMin = min(fadeStart, fadeEnd - dpToPx(context, 1))
        val largeAlpha = when {
            lastOffset <= fadeMin -> 1.0f
            lastOffset >= fadeEnd -> 0.0f
            else -> 1.0f - ((lastOffset - fadeMin).toFloat() / (fadeEnd - fadeMin).toFloat())
        }
        val titleAlpha = when {
            lastOffset <= fadeEnd -> 0.0f
            lastOffset < extraHeightPx ->
                (lastOffset - fadeEnd).toFloat() / (extraHeightPx - fadeEnd).toFloat()
            else -> 1.0f
        }
        title.alpha = titleAlpha
        title.scaleX = collapsedScale
        title.scaleY = collapsedScale
        title.translationX = 0.0f
        title.translationY = 0.0f

        if (largeTitle != null) {
            largeTitle.alpha = largeAlpha
            val clip = (toolbar.translationY + toolbar.bottom) - largeTitle.top
            if (clip <= 0.0f || largeTitle.height <= 0) {
                largeTitle.setClipBounds(null)
            } else {
                largeTitle.setClipBounds(
                    Rect(0, min(clip.toInt(), largeTitle.height), largeTitle.width, largeTitle.height)
                )
            }
        }
}

/**
 * ToolbarHookScale / CouiToolbarHookFade 第一帧里共用的动作：
 * 如果 AppBarLayout 的 LayoutParams 是 CoordinatorLayout$LayoutParams，就调 setBehavior(null)。
 */
private fun clearCoordinatorBehavior(appBar: ViewGroup) {
    val params = appBar.layoutParams ?: return
    if (!params.javaClass.name.contains("CoordinatorLayout\$LayoutParams")) return
    try {
        for (method in params.javaClass.methods) {
            if (method.name == "setBehavior") {
                method.invoke(params, null)
                break
            }
        }
    } catch (_: Throwable) {
    }
}
