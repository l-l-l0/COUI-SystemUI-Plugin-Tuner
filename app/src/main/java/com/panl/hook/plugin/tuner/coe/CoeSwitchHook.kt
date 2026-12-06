package com.panl.hook.plugin.tuner.coe

import android.animation.ValueAnimator
import android.content.Context
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.graphics.Path
import android.graphics.RectF
import android.graphics.drawable.ColorDrawable
import android.util.TypedValue
import android.view.View
import android.view.animation.PathInterpolator
import android.widget.CompoundButton
import com.panl.hook.plugin.tuner.amalor.NativeRuntime
import java.lang.reflect.Constructor
import java.util.Collections
import java.util.WeakHashMap
import kotlin.math.max
import kotlin.math.min

/**
 * one.dot.couiexpressive.hooks.widget.SwitchHook 的移植（Material 3 开关自绘）。
 *
 * 目标类：
 * - com.coui.appcompat.couiswitch.COUISwitch
 * - com.oplus.appcompat.couiswitch.COUISwitch
 *
 * 挂法（和 COE 一致，全部用 declared 方法/构造器）：
 * - 所有 declared 构造器 → after：applyMaterialSwitch
 * - onMeasure(int,int) → after：ensureMaterialSwitchSize
 * - onDraw(Canvas) → before：applyMaterialSwitch + drawMaterialSwitch，然后短路返回（不再走原 onDraw）
 * - onDetachedFromWindow() → after：取消动画、清状态
 *
 * COE 在 handleLoadPackage 里按 `enable_switch_hook` 决定是否挂；这里按要求「先挂上、运行时判断」，
 * 每个回调开头读 [CoeKeys.ENABLE_SWITCH_HOOK]，保留 `if (!enabled) return` 的语义。
 */
internal object CoeSwitchHook {

    private const val CHECK_ICON_SIZE_RATIO = 0.77f
    private const val CHECK_PATH_DATA =
        "m379.33-339.33 355-355q10-10 23.67-10 13.67 0 23.67 10 10 10 10 23.83 0 13.83-10 23.83l-379 379.34q-10 10-23.34 10-13.33 0-23.33-10L177.33-446q-10-10-9.5-23.83.5-13.84 10.5-23.84t23.84-10q13.83 0 23.83 10l153.33 154.34Z"
    private const val CLOSE_ICON_SIZE_RATIO = 0.73f
    private const val CLOSE_PATH_DATA =
        "M480-433.33 274.67-228q-9.67 9.67-23.34 9.67-13.66 0-23.33-9.67-9.67-9.67-9.67-23.33 0-13.67 9.67-23.34L433.33-480 228-685.33q-9.67-9.67-9.67-23.34 0-13.66 9.67-23.33 9.67-9.67 23.33-9.67 13.67 0 23.34 9.67L480-526.67 685.33-732q9.67-9.67 23.34-9.67 13.66 0 23.33 9.67 9.67 9.67 9.67 23.33 0 13.67-9.67 23.34L526.67-480 732-274.67q9.67 9.67 9.67 23.34 0 13.66-9.67 23.33-9.67 9.67-23.33 9.67-13.67 0-23.34-9.67L480-433.33Z"
    private const val DISABLED_ALPHA = 128
    private const val DISABLE_ICON_FADE_END = 0.95f
    private const val DISABLE_ICON_FADE_START = 0.5f
    private const val ENABLE_ICON_FADE_END = 0.5f
    private const val ENABLE_ICON_FADE_START = 0.05f
    private const val FIELD_APPLIED = "expressive_switch_applied"
    private const val FIELD_DRAW_STATE = "expressive_switch_draw_state"
    private const val ICON_VIEWPORT = 960.0f
    private const val SWITCH_ANIMATION_DURATION_MS = 250L
    private const val SWITCH_WIDTH_DP = 52.0f
    private const val THUMB_INSET_DP = 4.0f
    private const val THUMB_SIZE_DP = 24.0f
    private const val TRACK_HEIGHT_DP = 32.0f
    private const val TRACK_STROKE_DP = 2.0f

    private const val TAG = "SwitchHook"

    private val SWITCH_INTERPOLATOR = PathInterpolator(0.2f, 0.0f, 0.0f, 1.0f)

    private val hookedTargetClasses: MutableMap<Class<*>, Any> =
        Collections.synchronizedMap(WeakHashMap())

    private val loggedDrawClasses: MutableSet<String> = Collections.synchronizedSet(HashSet())

    private val checkPath: Path by lazy { CoeSvgPath.parse(CHECK_PATH_DATA) }
    private val closePath: Path by lazy { CoeSvgPath.parse(CLOSE_PATH_DATA) }

    /** SwitchHook.DrawState */
    private class DrawState {
        var animator: ValueAnimator? = null
        val arcRect = RectF()
        val iconPaint = Paint(Paint.ANTI_ALIAS_FLAG).apply { style = Paint.Style.FILL }
        val innerTrackRect = RectF()
        var lastChecked: Boolean? = null
        val paint = Paint(Paint.ANTI_ALIAS_FLAG)
        var progress = 0f
        val thumbRect = RectF()
        val trackRect = RectF()
    }

    /** SwitchHook.MaterialSwitchColors */
    private class MaterialSwitchColors(
        val primary: Int,
        val onPrimary: Int,
        val onPrimaryContainer: Int,
        val outline: Int,
        val surfaceVariant: Int
    )

    // ------------------------------------------------------------------ 入口

    @JvmStatic
    fun install(loader: ClassLoader) = install(loader, null)

    /**
     * @param packageName 可选；COE 在 handleLoadPackage 里对 `android` 包直接跳过，这里保留同样的语义。
     */
    @JvmStatic
    fun install(loader: ClassLoader, packageName: String?) {
        if (packageName == "android") return
        val runtime = NativeRuntime(loader)
        runtime.installAlways("coe-switch-hook") {
            val targets = listOf(
                "com.coui.appcompat.couiswitch.COUISwitch",
                "com.oplus.appcompat.couiswitch.COUISwitch"
            ).mapNotNull { CoeReflect.findClass(loader, it) }.distinct()
            for (target in targets) hookSwitchClass(runtime, target)
        }
    }

    private fun enabled(): Boolean = CoeKeys.bool(CoeKeys.ENABLE_SWITCH_HOOK, true)

    // ------------------------------------------------------------------ 挂钩

    private fun claimTargetClass(type: Class<*>): Boolean = synchronized(hookedTargetClasses) {
        if (hookedTargetClasses.containsKey(type)) return@synchronized false
        hookedTargetClasses[type] = Any()
        true
    }

    private fun hookSwitchClass(runtime: NativeRuntime, type: Class<*>) {
        if (!claimTargetClass(type)) {
            CoeLog.debug(TAG, "install-skip", "already hooked target=${type.name}")
            return
        }
        val name = type.name
        val constructors: Array<Constructor<*>> = type.declaredConstructors
        for (constructor in constructors) {
            constructor.isAccessible = true
            runtime.hookAfter(
                "coe-switch:$name:<init>${signature(constructor.parameterTypes)}", constructor
            ) { chain ->
                if (!enabled()) return@hookAfter
                val view = chain.thisObject as? View ?: return@hookAfter
                try {
                    applyMaterialSwitch(view)
                } catch (t: Throwable) {
                    CoeLog.error(TAG, "constructor-$name", "view=${view.javaClass.name}", t)
                }
            }
        }
        CoeLog.info(TAG, "install", "target=$name constructors=${constructors.size}")

        safeHook(runtime, type, "onMeasure", arrayOf(Integer.TYPE, Integer.TYPE)) { method ->
            runtime.hookAfter("coe-switch:$name:onMeasure", method) { chain ->
                if (!enabled()) return@hookAfter
                val view = chain.thisObject as? View ?: return@hookAfter
                try {
                    val widthSpec = chain.getArg(0) as Int
                    val heightSpec = chain.getArg(1) as Int
                    ensureMaterialSwitchSize(view, widthSpec, heightSpec)
                } catch (t: Throwable) {
                    CoeLog.error(TAG, "measure-${view.javaClass.name}", "view=${view.javaClass.name}", t)
                }
            }
        }

        safeHook(runtime, type, "onDraw", arrayOf(Canvas::class.java)) { method ->
            runtime.hookBefore("coe-switch:$name:onDraw", method) { chain ->
                if (!enabled()) return@hookBefore
                val view = chain.thisObject as? View ?: return@hookBefore
                val canvas = chain.getArg(0) as? Canvas ?: return@hookBefore
                try {
                    applyMaterialSwitch(view)
                    drawMaterialSwitch(view, canvas)
                    chain.setResult(null)
                    if (loggedDrawClasses.add(view.javaClass.name)) {
                        val c = materialColors(view.context)
                        val st = drawState(view)
                        CoeLog.info(
                            TAG, "draw-once",
                            "class=${view.javaClass.name} w=${view.width} h=${view.height} " +
                                "checked=${(view as? CompoundButton)?.isChecked} enabled=${view.isEnabled} " +
                                "progress=${st.progress} track=${st.trackRect} thumb=${st.thumbRect} " +
                                "outline=${Integer.toHexString(c.outline)} " +
                                "surfaceVariant=${Integer.toHexString(c.surfaceVariant)} " +
                                "primary=${Integer.toHexString(c.primary)}"
                        )
                    }
                } catch (t: Throwable) {
                    CoeLog.error(TAG, "draw-${view.javaClass.name}", "view=${view.javaClass.name}", t)
                }
            }
        }

        safeHook(runtime, type, "onDetachedFromWindow", emptyArray()) { method ->
            runtime.hookAfter("coe-switch:$name:onDetachedFromWindow", method) { chain ->
                if (!enabled()) return@hookAfter
                val view = chain.thisObject as? View ?: return@hookAfter
                try {
                    val state = drawStateOrNull(view)
                    if (state != null) {
                        state.animator?.cancel()
                        state.animator = null
                        state.lastChecked = null
                    }
                } catch (t: Throwable) {
                    CoeLog.error(TAG, "detach-${view.javaClass.name}", "view=${view.javaClass.name}", t)
                }
            }
        }
    }

    private fun safeHook(
        runtime: NativeRuntime,
        type: Class<*>,
        name: String,
        params: Array<Class<*>>,
        hook: (java.lang.reflect.Method) -> Unit
    ) {
        try {
            hook(CoeReflect.declaredMethod(type, name, *params))
        } catch (t: Throwable) {
            CoeLog.warn(TAG, "install-$name", "failed", t)
        }
    }

    private fun signature(params: Array<Class<*>>): String =
        params.joinToString(prefix = "(", postfix = ")") { it.name }

    // ------------------------------------------------------------------ 行为

    private fun dpFloat(context: Context, value: Float): Float =
        TypedValue.applyDimension(TypedValue.COMPLEX_UNIT_DIP, value, context.resources.displayMetrics)

    private fun dp(context: Context, value: Float): Int = dpFloat(context, value).toInt()

    private fun blendColor(from: Int, to: Int, ratio: Float): Int {
        val p = ratio.coerceIn(0f, 1f)
        val inv = 1f - p
        return Color.argb(
            ((Color.alpha(to) * p) + (Color.alpha(from) * inv)).toInt(),
            ((Color.red(to) * p) + (Color.red(from) * inv)).toInt(),
            ((Color.green(to) * p) + (Color.green(from) * inv)).toInt(),
            ((Color.blue(to) * p) + (Color.blue(from) * inv)).toInt()
        )
    }

    private fun multiplyAlpha(color: Int, alpha: Int): Int = Color.argb(
        ((Color.alpha(color) * alpha) / 255.0f).toInt().coerceIn(0, 255),
        Color.red(color),
        Color.green(color),
        Color.blue(color)
    )

    private fun lerp(from: Float, to: Float, ratio: Float): Float =
        (ratio.coerceIn(0f, 1f) * (to - from)) + from

    private fun smoothStep(edge0: Float, edge1: Float, value: Float): Float {
        val p = ((value - edge0) / (edge1 - edge0)).coerceIn(0f, 1f)
        return (3.0f - (p * TRACK_STROKE_DP)) * p * p
    }

    private fun getBooleanFieldOr(target: Any, name: String, def: Boolean): Boolean =
        try {
            CoeReflect.getBoolean(target, name)
        } catch (_: Throwable) {
            def
        }

    private fun getFloatFieldOr(target: Any, name: String, def: Float): Float =
        try {
            CoeReflect.getFloat(target, name)
        } catch (_: Throwable) {
            def
        }

    private fun applyMaterialSwitch(view: View) {
        if (CoeReflect.tag(view, FIELD_APPLIED) == true) {
            view.setForceDarkAllowed(false)
            return
        }
        val context = view.context
        val width = dp(context, SWITCH_WIDTH_DP)
        val height = dp(context, TRACK_HEIGHT_DP)
        view.setForceDarkAllowed(false)
        try {
            CoeReflect.invoke(view, "setSwitchMinWidth", width)
        } catch (_: Throwable) {
        }
        try {
            CoeReflect.invoke(view, "setShowText", false)
        } catch (_: Throwable) {
        }
        try {
            CoeReflect.invoke(view, "setSplitTrack", false)
        } catch (_: Throwable) {
        }
        try {
            CoeReflect.invoke(view, "setThumbDrawable", ColorDrawable(0))
        } catch (_: Throwable) {
        }
        // 原厂轨道同样置透明：我们的自绘不依赖「短路原厂 onDraw」，
        // 即使原厂 onDraw 仍然执行，也画不出东西盖住我们
        try {
            CoeReflect.invoke(view, "setTrackDrawable", ColorDrawable(0))
        } catch (_: Throwable) {
        }
        view.minimumWidth = max(view.minimumWidth, width)
        view.minimumHeight = max(view.minimumHeight, height)
        CoeReflect.putTag(view, true, FIELD_APPLIED)
    }

    private fun resolveMeasuredSize(measured: Int, minimum: Int, spec: Int): Int {
        val size = View.MeasureSpec.getSize(spec)
        return when (View.MeasureSpec.getMode(spec)) {
            View.MeasureSpec.AT_MOST -> min(max(measured, minimum), size)
            View.MeasureSpec.EXACTLY -> size
            else -> max(measured, minimum)
        }
    }

    private fun ensureMaterialSwitchSize(view: View, widthSpec: Int, heightSpec: Int) {
        val context = view.context
        val minWidth = dp(context, SWITCH_WIDTH_DP)
        val minHeight = dp(context, TRACK_HEIGHT_DP)
        val width = resolveMeasuredSize(view.measuredWidth, minWidth, widthSpec)
        val height = resolveMeasuredSize(view.measuredHeight, minHeight, heightSpec)
        if (width == view.measuredWidth && height == view.measuredHeight) return
        CoeReflect.invoke(view, "setMeasuredDimension", width, height)
    }

    private fun drawState(view: View): DrawState {
        val existing = CoeReflect.tag(view, FIELD_DRAW_STATE)
        if (existing is DrawState) return existing
        val created = DrawState()
        CoeReflect.putTag(view, created, FIELD_DRAW_STATE)
        return created
    }

    private fun drawStateOrNull(view: View): DrawState? =
        CoeReflect.tag(view, FIELD_DRAW_STATE) as? DrawState

    private fun frameworkColor(context: Context, name: String, fallback: Int): Int =
        try {
            val id = context.resources.getIdentifier(name, "color", "android")
            if (id == 0) fallback else context.getColor(id)
        } catch (_: Throwable) {
            fallback
        }

    /**
     * 原实现直接引用 android.R.color.car_*（框架私有资源，编译期拿不到），
     * 这里改成运行时按名字解析 framework 资源，解析不到就用反编译代码里写死的同一组兜底色值。
     */
    private fun materialColors(context: Context): MaterialSwitchColors {
        val night = (context.resources.configuration.uiMode and 48) == 32
        val primary = if (night) {
            frameworkColor(context, "car_cyan_50", -4667666)
        } else {
            frameworkColor(context, "car_action1_dark", -11772277)
        }
        val onPrimary = if (night) {
            frameworkColor(context, "car_cyan_500", -13484192)
        } else {
            frameworkColor(context, "car_action1_light", -395009)
        }
        val onPrimaryContainer = if (night) {
            frameworkColor(context, "car_cyan_400", -2432001)
        } else {
            frameworkColor(context, "car_action1", -13614226)
        }
        val outline = if (night) {
            frameworkColor(context, "car_grey_200", -9210497)
        } else {
            frameworkColor(context, "car_body3_light", -8881532)
        }
        val surfaceVariant = if (night) {
            frameworkColor(context, "car_grey_100", -14473682)
        } else {
            frameworkColor(context, "car_body3", -1973523)
        }
        val resolved = MaterialSwitchColors(primary, onPrimary, onPrimaryContainer, outline, surfaceVariant)
        // 框架里的 car_* 颜色在部分 ROM 上解析不到或彼此太接近（滑块和轨道同色就看不见），
        // 这时整体退回反编译里那组已知有对比的兜底色值
        if (colorDistance(resolved.outline, resolved.surfaceVariant) >= 40) return resolved
        return MaterialSwitchColors(
            if (night) -4667666 else -11772277,
            if (night) -13484192 else -395009,
            if (night) -2432001 else -13614226,
            if (night) -9210497 else -8881532,
            if (night) -14473682 else -1973523
        )
    }

    private fun colorDistance(a: Int, b: Int): Int =
        kotlin.math.abs(Color.red(a) - Color.red(b)) +
            kotlin.math.abs(Color.green(a) - Color.green(b)) +
            kotlin.math.abs(Color.blue(a) - Color.blue(b))

    private fun syncCheckedState(view: View, state: DrawState, checked: Boolean) {
        val target = if (checked) 1f else 0f
        val last = state.lastChecked
        if (last == null) {
            state.lastChecked = checked
            state.progress = target
            return
        }
        if (last == checked) return
        state.lastChecked = checked
        state.animator?.cancel()
        if (!view.isAttachedToWindow || view.width <= 0 || view.height <= 0) {
            state.progress = target
            return
        }
        val animator = ValueAnimator.ofFloat(state.progress, target)
        animator.duration = SWITCH_ANIMATION_DURATION_MS
        animator.interpolator = SWITCH_INTERPOLATOR
        animator.addUpdateListener { animation ->
            val value = animation.animatedValue as Float
            state.progress = value.coerceIn(0f, 1f)
            view.invalidate()
        }
        animator.start()
        state.animator = animator
    }

    private fun drawLoadingIndicator(
        view: View,
        canvas: Canvas,
        state: DrawState,
        progress: Float,
        colors: MaterialSwitchColors,
        alpha: Int
    ) {
        val loadingAlpha = (getFloatFieldOr(view, "mLoadingAlpha", 1.0f) * alpha).toInt().coerceIn(0, 255)
        val rotation = getFloatFieldOr(view, "mLoadingRotation", 0.0f)
        val inset = dpFloat(view.context, 4.0f)
        state.arcRect.set(state.thumbRect)
        state.arcRect.inset(inset, inset)
        state.paint.style = Paint.Style.STROKE
        state.paint.strokeCap = Paint.Cap.ROUND
        state.paint.strokeWidth = dpFloat(view.context, TRACK_STROKE_DP)
        state.paint.color = multiplyAlpha(
            blendColor(colors.surfaceVariant, colors.onPrimaryContainer, progress),
            loadingAlpha
        )
        canvas.save()
        canvas.rotate(rotation, state.thumbRect.centerX(), state.thumbRect.centerY())
        canvas.drawArc(state.arcRect, -90.0f, 270.0f, false, state.paint)
        canvas.restore()
        state.paint.strokeCap = Paint.Cap.BUTT
    }

    private fun drawStateIconPath(
        canvas: Canvas,
        state: DrawState,
        path: Path,
        ratio: Float,
        color: Int,
        alpha: Int
    ) {
        if (alpha <= 0) return
        state.iconPaint.color = multiplyAlpha(color, alpha.coerceIn(0, 255))
        val size = state.thumbRect.width() * ratio
        val scale = size / ICON_VIEWPORT
        canvas.save()
        canvas.translate(state.thumbRect.centerX() - size / TRACK_STROKE_DP, state.thumbRect.centerY() + size / TRACK_STROKE_DP)
        canvas.scale(scale, scale)
        canvas.drawPath(path, state.iconPaint)
        canvas.restore()
    }

    private fun drawStateIcon(
        canvas: Canvas,
        state: DrawState,
        progress: Float,
        checked: Boolean,
        colors: MaterialSwitchColors,
        alpha: Int
    ) {
        val step = if (checked) {
            smoothStep(ENABLE_ICON_FADE_START, ENABLE_ICON_FADE_END, progress)
        } else {
            smoothStep(DISABLE_ICON_FADE_START, DISABLE_ICON_FADE_END, progress)
        }
        val alphaF = alpha.toFloat()
        drawStateIconPath(
            canvas, state, closePath, CLOSE_ICON_SIZE_RATIO, colors.surfaceVariant,
            ((1.0f - step) * alphaF).toInt()
        )
        drawStateIconPath(
            canvas, state, checkPath, CHECK_ICON_SIZE_RATIO, colors.primary,
            (step * alphaF).toInt()
        )
    }

    private fun drawMaterialSwitch(view: View, canvas: Canvas) {
        val context = view.context
        val colors = materialColors(context)
        val state = drawState(view)
        val checked = (view as? CompoundButton)?.isChecked == true
        syncCheckedState(view, state, checked)

        val widthDp = dpFloat(context, SWITCH_WIDTH_DP)
        val heightDp = dpFloat(context, TRACK_HEIGHT_DP)
        var scale = min(1.0f, min(view.width / widthDp, view.height / heightDp))
        if (scale < 0f) scale = 0f
        val trackWidth = widthDp * scale
        val trackHeight = heightDp * scale
        val thumbSize = dpFloat(context, THUMB_SIZE_DP) * scale
        val thumbInset = dpFloat(context, THUMB_INSET_DP) * scale
        val stroke = dpFloat(context, TRACK_STROKE_DP) * scale
        val alpha = if (view.isEnabled) 255 else DISABLED_ALPHA
        val progress = state.progress

        val left = (view.width - trackWidth) / TRACK_STROKE_DP
        val top = (view.height - trackHeight) / TRACK_STROKE_DP
        state.trackRect.set(left, top, left + trackWidth, top + trackHeight)
        state.paint.style = Paint.Style.FILL
        state.paint.color = multiplyAlpha(blendColor(colors.outline, colors.primary, progress), alpha)
        val radius = trackHeight / TRACK_STROKE_DP
        canvas.drawRoundRect(state.trackRect, radius, radius, state.paint)

        val innerAlpha = ((1.0f - progress) * alpha).toInt().coerceIn(0, 255)
        if (innerAlpha > 0) {
            state.innerTrackRect.set(state.trackRect)
            state.innerTrackRect.inset(stroke, stroke)
            state.paint.color = multiplyAlpha(colors.surfaceVariant, innerAlpha)
            val innerRadius = state.innerTrackRect.height() / TRACK_STROKE_DP
            canvas.drawRoundRect(state.innerTrackRect, innerRadius, innerRadius, state.paint)
        }

        val rtl = view.layoutDirection == 1
        val from = if (rtl) {
            (state.trackRect.right - thumbInset) - thumbSize
        } else {
            state.trackRect.left + thumbInset
        }
        val to = if (rtl) {
            state.trackRect.left + thumbInset
        } else {
            (state.trackRect.right - thumbInset) - thumbSize
        }
        val thumbLeft = lerp(from, to, progress)
        val thumbTop = state.trackRect.top + thumbInset
        state.thumbRect.set(thumbLeft, thumbTop, thumbLeft + thumbSize, thumbTop + thumbSize)
        state.paint.style = Paint.Style.FILL
        state.paint.color = multiplyAlpha(blendColor(colors.outline, colors.onPrimary, progress), alpha)
        canvas.drawOval(state.thumbRect, state.paint)

        if (getBooleanFieldOr(view, "mIsLoading", false)) {
            drawLoadingIndicator(view, canvas, state, progress, colors, alpha)
        } else {
            drawStateIcon(canvas, state, progress, checked, colors, alpha)
        }
    }
}
