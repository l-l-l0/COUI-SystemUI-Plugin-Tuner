package com.panl.hook.plugin.tuner.coe

import android.content.Context
import android.content.res.ColorStateList
import android.view.View
import android.view.ViewGroup
import com.panl.hook.plugin.tuner.amalor.NativeRuntime
import java.lang.ref.WeakReference
import java.lang.reflect.Field
import java.lang.reflect.Method
import java.lang.reflect.Modifier
import kotlin.math.max

/**
 * ToolbarHook 用到的辅助类，全部按反编译结果内联重写（不照抄混淆类）。
 *
 * - [CoeToolbarLayoutCompat]      ← ToolbarLayoutCompat
 * - [CoeToolbarBlurCompat]        ← ToolbarBlurCompat + ToolbarBlurGeometry
 * - [CoeCoordinatorBehaviorAccess]← CoordinatorBehaviorAccess
 * - [CoeHomeHeaderHeights]        ← HomeHeaderHeights
 * - [CoeHomeHeaderNativeLayout]   ← HomeHeaderNativeLayout
 * - [CoeHomeSearchTransition]     ← HomeSearchTransition
 * - [CoeHomeSearchNativeAnimation]← HomeSearchNativeAnimation
 * - [CoeHomeSearchNativeStyle]    ← HomeSearchNativeStyle
 */

private const val TOOLBAR_TAG = "ToolbarHook"

private fun classHierarchy(type: Class<*>): Sequence<Class<*>> = generateSequence(type) { it.superclass }

internal fun dpToPx(context: Context, value: Int): Int =
    ((value * context.resources.displayMetrics.density) + 0.5f).toInt()

// ----------------------------------------------------------------------
// CoordinatorBehaviorAccess
// ----------------------------------------------------------------------

/** CoordinatorLayout.LayoutParams 上「behavior 字段 + 同类型单参 setter」的访问器。 */
internal class CoeCoordinatorBehaviorAccess(
    private val field: Field,
    private val setter: Method
) {

    fun get(target: Any): Any? = field.get(target)

    fun clear(target: Any) {
        setter.invoke(target, null)
    }

    companion object {

        fun find(target: Any, behaviorType: Class<*>): CoeCoordinatorBehaviorAccess? {
            for (owner in classHierarchy(target.javaClass)) {
                for (field in owner.declaredFields) {
                    if (Modifier.isStatic(field.modifiers)) continue
                    val fieldType = field.type
                    if (fieldType == Any::class.java) continue
                    if (!fieldType.isAssignableFrom(behaviorType)) continue
                    var setter: Method? = null
                    for (candidate in owner.declaredMethods) {
                        if (Modifier.isStatic(candidate.modifiers)) continue
                        if (candidate.returnType != Void.TYPE) continue
                        if (!candidate.parameterTypes.contentEquals(arrayOf(fieldType))) continue
                        if (setter == null) setter = candidate
                    }
                    if (setter == null) continue
                    field.isAccessible = true
                    setter.isAccessible = true
                    return CoeCoordinatorBehaviorAccess(field, setter)
                }
            }
            return null
        }
    }
}

// ----------------------------------------------------------------------
// ToolbarLayoutCompat
// ----------------------------------------------------------------------

internal object CoeToolbarLayoutCompat {

    private const val BASE_PADDING = "coui_toolbar_base_padding"
    private const val HEADER_HEIGHT = "coui_toolbar_header_height"
    private const val APP_BAR_CLASS = "com.google.android.material.appbar.COUIAppBarLayout"
    private const val SCROLLING_BEHAVIOR_CLASS =
        "com.google.android.material.appbar.COUIAppBarLayout\$ScrollingViewBehavior"
    private const val FLOATING_BEHAVIOR_CLASS =
        "com.google.android.material.appbar.COUIFloatingScrollingViewBehavior"

    fun setPaddingTop(view: View, top: Int) {
        if (view.paddingTop != top) {
            view.setPadding(view.paddingLeft, top, view.paddingRight, view.paddingBottom)
        }
    }

    fun expandList(list: ViewGroup) {
        val layoutManager = CoeReflect.invoke(list, "getLayoutManager") ?: return
        CoeReflect.invoke(layoutManager, "scrollToPositionWithOffset", 0, 0)
    }

    fun scrollOffset(list: ViewGroup, extraHeightPx: Int, lastOffset: Int): Int {
        val child = list.getChildAt(0) ?: return lastOffset
        val position = CoeReflect.invoke(list, "getChildAdapterPosition", child) as Int
        if (position < 0) return lastOffset
        if (!list.canScrollVertically(-1)) return 0
        if (position > 0) return extraHeightPx
        val params = child.layoutParams
        val margin = (params as? ViewGroup.MarginLayoutParams)?.topMargin ?: 0
        return (list.paddingTop + margin - child.top).coerceIn(0, extraHeightPx)
    }

    /** 返回 RecyclerView 应该用的 top padding。 */
    fun prepare(appBar: ViewGroup, content: ViewGroup, appBarHeight: Int, extraHeight: Int): Int {
        val defaultPadding = content.paddingTop + extraHeight
        for (owner in classHierarchy(appBar.javaClass)) {
            if (owner.name != APP_BAR_CLASS) continue

            CoeToolbarBlurCompat.bind(appBar)

            val parent = appBar.parent as? ViewGroup ?: return defaultPadding

            val anchorId = appBar.resources.getIdentifier(
                "appbar_floating_behavior_anchor", "id", "com.oplus.notificationmanager"
            )
            if (anchorId != 0 && parent.findViewById<View>(anchorId) != null) {
                CoeLog.debug(
                    TOOLBAR_TAG, "notification-search-spacer",
                    "native adapter header retained; appBarHeight=$appBarHeight extraHeight=$extraHeight"
                )
                return content.paddingTop
            }

            // 从 content 往上找到 parent 的直接子节点
            var owner2: View = content
            while (owner2.parent !== parent) {
                owner2 = owner2.parent as? View ?: return defaultPadding
            }
            val contentParams = owner2.layoutParams

            val behaviorType = CoeReflect.findClass(appBar.javaClass.classLoader, SCROLLING_BEHAVIOR_CLASS)
                ?: return defaultPadding
            val access = CoeCoordinatorBehaviorAccess.find(contentParams, behaviorType)
            if (access == null) {
                CoeLog.warn(
                    TOOLBAR_TAG, "content-behavior-missing",
                    "params=${contentParams.javaClass.name}"
                )
                return defaultPadding
            }
            val behavior = access.get(contentParams) ?: return defaultPadding
            if (!behavior.javaClass.name.contains("ScrollingViewBehavior")) return defaultPadding

            val stored = CoeReflect.tag(content, BASE_PADDING) as? Int
            val basePadding = stored ?: try {
                val appliedHeaderHeight = CoeReflect.getInt(behavior, "mAppliedHeaderHeight")
                val lastAppliedPaddingTop = CoeReflect.getInt(behavior, "mLastAppliedPaddingTop")
                if (lastAppliedPaddingTop >= 0 && lastAppliedPaddingTop == content.paddingTop) {
                    lastAppliedPaddingTop - appliedHeaderHeight
                } else {
                    content.paddingTop
                }
            } catch (_: Throwable) {
                content.paddingTop
            }
            CoeReflect.putTag(content, basePadding, BASE_PADDING)

            try {
                val retry = CoeReflect.get(behavior, "mHeaderOffsetRetryRunnable") as? Runnable
                if (retry != null) owner2.removeCallbacks(retry)
            } catch (_: Throwable) {
            }

            access.clear(contentParams)

            val appBarAccess = CoeCoordinatorBehaviorAccess.find(appBar.layoutParams, behaviorType)
            if (appBarAccess != null) appBarAccess.clear(appBar.layoutParams)

            owner2.translationY = 0f
            owner2.layoutParams = contentParams
            CoeReflect.putTag(content, appBarHeight, HEADER_HEIGHT)
            parent.requestLayout()

            CoeLog.debug(
                TOOLBAR_TAG, "floating-content-owned",
                "appBar=${appBar.javaClass.simpleName} behavior=${behavior.javaClass.simpleName}" +
                    " oldPadding=${content.paddingTop} basePadding=$basePadding headerHeight=$appBarHeight"
            )
            return basePadding + appBarHeight
        }
        return defaultPadding
    }

    fun install(runtime: NativeRuntime, loader: ClassLoader) {
        installFloatingInsets(runtime, loader)

        val fragment = CoeReflect.findClass(loader, "com.oplus.settings.SettingsBaseFragment") ?: return
        val hasField = fragment.declaredFields.any { it.name == "mFloatingBehaviorAppBarHeight" }
        if (!hasField) return
        try {
            for (method in CoeReflect.declaredMethods(fragment, "initMainLayoutPaddingTop")) {
                runtime.hookAfter(
                    "coe-toolbar:floating-padding:${method.name}${method.parameterTypes.size}", method
                ) { chain ->
                    if (!CoeKeys.bool(CoeKeys.ENABLE_TOOLBAR_HOOK, true)) return@hookAfter
                    try {
                        val target = chain.thisObject ?: return@hookAfter
                        val listView = CoeReflect.invoke(target, "getListView") as? View ?: return@hookAfter
                        val origin = CoeReflect.get(target, "mOriginContentPaddingTop") as? Int
                            ?: return@hookAfter
                        val contentPaddingTopSize = CoeReflect.invoke(target, "getContentPaddingTopSize") as Int
                        val base = origin + contentPaddingTopSize
                        CoeReflect.putTag(listView, base, BASE_PADDING)
                        val headerHeight = CoeReflect.tag(listView, HEADER_HEIGHT) as? Int
                        if (headerHeight != null) setPaddingTop(listView, base + headerHeight)
                    } catch (t: Throwable) {
                        CoeLog.warn(TOOLBAR_TAG, "floating-padding", "unable to reconcile fragment padding", t)
                    }
                }
            }
            CoeLog.info(TOOLBAR_TAG, "floating-padding-installed", "ColorOS floating content inset adapter installed")
        } catch (t: Throwable) {
            CoeLog.error(TOOLBAR_TAG, "floating-padding-install", "unable to install floating inset adapter", t)
        }
    }

    private fun installFloatingInsets(runtime: NativeRuntime, loader: ClassLoader) {
        val behavior = CoeReflect.findClass(loader, FLOATING_BEHAVIOR_CLASS) ?: return
        try {
            for (method in CoeReflect.declaredMethods(behavior, "applyPaddingHeaderOffset")) {
                runtime.hookBefore(
                    "coe-toolbar:floating-base-padding:${method.parameterTypes.size}", method
                ) { chain ->
                    if (!CoeKeys.bool(CoeKeys.ENABLE_TOOLBAR_HOOK, true)) return@hookBefore
                    try {
                        val view = chain.getArg(0) as? View ?: return@hookBefore
                        if (CoeReflect.tag(view, HEADER_HEIGHT) != null) {
                            chain.setResult(null)
                        } else {
                            val target = chain.thisObject ?: return@hookBefore
                            val lastApplied = CoeReflect.getInt(target, "mLastAppliedPaddingTop")
                            val base = if (lastApplied < 0 || view.paddingTop != lastApplied) {
                                view.paddingTop
                            } else {
                                lastApplied - CoeReflect.getInt(target, "mAppliedHeaderHeight")
                            }
                            CoeReflect.putTag(view, base, BASE_PADDING)
                        }
                    } catch (t: Throwable) {
                        CoeLog.warn(TOOLBAR_TAG, "floating-base-padding", "unable to capture COUI content inset", t)
                    }
                }
            }
            for (name in arrayOf("setPadding", "setPaddingRelative")) {
                val method = CoeReflect.declaredMethod(
                    View::class.java, name, Integer.TYPE, Integer.TYPE, Integer.TYPE, Integer.TYPE
                )
                runtime.hookBefore("coe-toolbar:view-$name", method) { chain ->
                    if (!CoeKeys.bool(CoeKeys.ENABLE_TOOLBAR_HOOK, true)) return@hookBefore
                    val target = chain.thisObject ?: return@hookBefore
                    val headerHeight = CoeReflect.tag(target, HEADER_HEIGHT) as? Int ?: return@hookBefore
                    val basePadding = CoeReflect.tag(target, BASE_PADDING) as? Int ?: return@hookBefore
                    val args = chain.param.args
                    if (args != null && args.size > 1) args[1] = basePadding + headerHeight
                }
            }
            CoeLog.info(TOOLBAR_TAG, "coui-floating-insets-installed", "shared floating inset adapter installed")
        } catch (t: Throwable) {
            CoeLog.error(TOOLBAR_TAG, "coui-floating-insets-install", "unable to install shared inset adapter", t)
        }
    }
}

// ----------------------------------------------------------------------
// ToolbarBlurCompat + ToolbarBlurGeometry
// ----------------------------------------------------------------------

internal object CoeToolbarBlurCompat {

    private const val OVERLAY_CLASS = "com.coui.appcompat.toolbar.AppBarBlurOverlayView"
    private const val STATE = "coui_toolbar_blur_bounds"

    @Volatile
    private var installed = false

    class State(val compactHeight: Int) {
        var fadeHeight = 0
        var overlay: WeakReference<View>? = null
    }

    private fun state(view: View): State? = CoeReflect.tag(view, STATE) as? State

    /** ToolbarBlurGeometry.bottom */
    private fun bottom(top: Int, viewBottom: Int, translationY: Float, compactHeight: Int, fadeHeight: Int): Int {
        val base = max(top + compactHeight, Math.round(viewBottom + translationY))
        return base + max(fadeHeight, 0)
    }

    private fun align(appBar: View, overlay: View, state: State): Boolean {
        val target = bottom(appBar.top, appBar.bottom, appBar.translationY, state.compactHeight, state.fadeHeight)
        if (overlay.left == appBar.left && overlay.top == appBar.top &&
            overlay.right == appBar.right && overlay.bottom == target
        ) {
            return false
        }
        overlay.layout(appBar.left, appBar.top, appBar.right, target)
        return true
    }

    private fun rememberOverlay(state: State, overlay: View) {
        if (state.overlay?.get() !== overlay) state.overlay = WeakReference(overlay)
        val extra = CoeReflect.invoke(overlay, "getExtraHeightPx") as Int
        state.fadeHeight = if (extra >= 0) extra else 0
    }

    fun bind(appBar: ViewGroup) {
        if (!installed || state(appBar) != null) return
        try {
            val created = State(appBar.height)
            CoeReflect.putTag(appBar, created, STATE)
            val parent = appBar.parent as? ViewGroup
            if (parent != null) {
                for (i in 0 until parent.childCount) {
                    val child = parent.getChildAt(i)
                    if (child.javaClass.name == OVERLAY_CLASS) {
                        rememberOverlay(created, child)
                        break
                    }
                }
                CoeLog.debug(
                    TOOLBAR_TAG, "blur-bounds-bound",
                    "appBar=${appBar.javaClass.simpleName} compactHeight=${created.compactHeight}" +
                        " overlay=${created.overlay != null}"
                )
            }
        } catch (t: Throwable) {
            CoeLog.warn(TOOLBAR_TAG, "blur-bind", "unable to bind header blur overlay", t)
        }
    }

    fun update(appBar: View) {
        val state = state(appBar) ?: return
        val overlay = state.overlay?.get() ?: return
        try {
            align(appBar, overlay, state)
        } catch (t: Throwable) {
            CoeLog.warn(TOOLBAR_TAG, "blur-frame-bounds", "unable to update translated blur bounds", t)
        }
    }

    fun install(runtime: NativeRuntime, loader: ClassLoader, packageName: String?) {
        if (packageName != "com.oplus.notificationmanager" && packageName != "com.oplus.wirelesssettings") return
        val behavior = CoeReflect.findClass(loader, "com.coui.appcompat.toolbar.AppBarBlurOverlayBehavior")
            ?: return
        try {
            val methods = CoeReflect.declaredMethods(behavior, "updateOverlayBounds")
            installed = methods.isNotEmpty()
            if (!installed) {
                CoeLog.warn(TOOLBAR_TAG, "blur-bounds-target-missing", "updateOverlayBounds not found in ${behavior.name}")
                return
            }
            for (method in methods) {
                runtime.hookBefore(
                        "coe-toolbar:blur-bounds:${method.parameterTypes.size}", method
                    ) { chain ->
                    if (!CoeKeys.bool(CoeKeys.ENABLE_TOOLBAR_HOOK, true)) return@hookBefore
                    try {
                        val overlay = chain.getArg(0) as? View ?: return@hookBefore
                        val appBar = chain.getArg(1) as? View ?: return@hookBefore
                        val state = state(appBar) ?: return@hookBefore
                        rememberOverlay(state, overlay)
                        val changed = align(appBar, overlay, state)
                        chain.setResult(changed)
                    } catch (t: Throwable) {
                        CoeLog.warn(TOOLBAR_TAG, "blur-native-bounds", "unable to align native blur overlay", t)
                    }
                }
            }
            CoeLog.info(TOOLBAR_TAG, "blur-bounds-installed", "translated header blur bounds adapter installed")
        } catch (t: Throwable) {
            CoeLog.error(TOOLBAR_TAG, "blur-bounds-install", "unable to install blur bounds adapter", t)
        }
    }
}

// ----------------------------------------------------------------------
// HomeHeaderHeights
// ----------------------------------------------------------------------

internal class CoeHomeHeaderHeights(
    val normalInner: Int,
    val activeInner: Int,
    val normalOuter: Int,
    val activeOuter: Int
) {

    companion object {

        fun fromDp(headerDp: Int, searchDp: Int): CoeHomeHeaderHeights {
            var search = searchDp
            if (search < 48) search = 48
            val activeInner = if (search - 8 >= 48) search - 8 else 48
            var header = headerDp
            if (header < search) header = search
            val activeOuter = if (header - 8 < search) search else header - 8
            return CoeHomeHeaderHeights(search, activeInner, header, activeOuter)
        }
    }
}

// ----------------------------------------------------------------------
// HomeHeaderNativeLayout
// ----------------------------------------------------------------------

internal class CoeHomeHeaderNativeLayout(
    private val views: List<NativeView>,
    private val titleHeights: List<Pair<Field, Int>>,
    private val mode: Int?
) {

    class NativeView(view: View) {
        private val reference = WeakReference(view)
        private val height: Int? = view.layoutParams?.height
        private val topMargin: Int? = (view.layoutParams as? ViewGroup.MarginLayoutParams)?.topMargin
        private val visibility: Int = view.visibility
        private val paddingBottom: Int = view.paddingBottom
        private val hint: String? = (view as? android.widget.TextView)?.hint?.toString()
        private val scrollFlags: Int? = view.layoutParams?.let { params ->
            try {
                CoeReflect.invoke(params, "getScrollFlags") as? Int
            } catch (_: Throwable) {
                null
            }
        }

        fun restore() {
            val view = reference.get() ?: return
            val params = view.layoutParams
            var changed = false
            if (params != null && height != null && params.height != height) {
                params.height = height
                changed = true
            }
            if (params is ViewGroup.MarginLayoutParams && topMargin != null &&
                params.topMargin != topMargin
            ) {
                params.topMargin = topMargin
                changed = true
            }
            if (params != null && scrollFlags != null) {
                val current = CoeReflect.invoke(params, "getScrollFlags")
                if (current != scrollFlags) {
                    CoeReflect.invoke(params, "setScrollFlags", scrollFlags)
                    changed = true
                }
            }
            if (changed) view.layoutParams = params
            if (view.visibility != visibility) view.visibility = visibility
            if (view.paddingBottom != paddingBottom) {
                view.setPadding(view.paddingLeft, view.paddingTop, view.paddingRight, paddingBottom)
            }
            if (view is android.widget.TextView) {
                val current = view.hint?.toString()
                if (current != hint) view.hint = hint
            }
        }
    }

    fun restore(root: ViewGroup) {
        if (mode != null) CoeReflect.invoke(root, "setMode", mode)
        for (view in views) view.restore()
        for ((field, value) in titleHeights) field.setInt(root, value)
        root.requestLayout()
    }

    companion object {

        private fun visit(out: MutableList<NativeView>, view: View) {
            out.add(NativeView(view))
            if (view is ViewGroup) {
                for (i in 0 until view.childCount) visit(out, view.getChildAt(i))
            }
        }

        fun capture(root: ViewGroup): CoeHomeHeaderNativeLayout {
            val views = ArrayList<NativeView>()
            visit(views, root)
            val titleHeights = ArrayList<Pair<Field, Int>>()
            for (owner in classHierarchy(root.javaClass)) {
                val field = try {
                    owner.getDeclaredField("mCollapsingToolbarHeight")
                } catch (_: Throwable) {
                    null
                }
                if (field != null) {
                    field.isAccessible = true
                    titleHeights.add(field to field.getInt(root))
                }
            }
            val mode = try {
                CoeReflect.invoke(root, "getMode") as? Int
            } catch (_: Throwable) {
                null
            }
            return CoeHomeHeaderNativeLayout(views, titleHeights, mode)
        }
    }
}

// ----------------------------------------------------------------------
// HomeSearchTransition
// ----------------------------------------------------------------------

internal class CoeHomeSearchTransition(var targetSearch: Boolean) {
    var depth = 0
    var settling = false

    fun begin(search: Boolean): Boolean {
        val changed = targetSearch != search
        targetSearch = search
        depth++
        return changed
    }

    fun end(): Boolean {
        if (depth <= 0) return false
        depth -= 1
        return depth == 0
    }
}

// ----------------------------------------------------------------------
// HomeSearchNativeAnimation
// ----------------------------------------------------------------------

internal object CoeHomeSearchNativeAnimation {

    private val animationFields = arrayOf(
        "mStateChangedAnimation",
        "mFunBtnSpringAnimation",
        "mOuterBtnSpringAnimation",
        "mIconExpandAnimation",
        "mToolbarIconSpringAnimation",
        "mFadeInFadeOutAnimation"
    )

    fun cancel(target: Any) {
        val listener = CoeReflect.get(target, "mOnAnimationListener")
        CoeReflect.set(target, null, "mOnAnimationListener")
        try {
            for (name in animationFields) {
                val animation = CoeReflect.get(target, name)
                if (animation != null) CoeReflect.invoke(animation, "cancelComplete")
            }
            CoeReflect.setBoolean(target, "mStateToEditAnimation", false)
            CoeReflect.setBoolean(target, "mStateToNormalAnimation", false)
            CoeReflect.setBoolean(target, "mIconStartExpand", false)
            CoeReflect.setBoolean(target, "mIconStartCollapse", false)
            CoeReflect.setBoolean(target, "mFadeInToolbar", false)
            CoeReflect.setBoolean(target, "mFadeOutToolbar", false)
            val background = CoeReflect.get(target, "mSearchBarBackgroundView")
            if (background != null) CoeReflect.invoke(background, "doAnimateEnd")
        } finally {
            CoeReflect.set(target, listener, "mOnAnimationListener")
        }
    }

    fun finishNormal(target: Any) {
        cancel(target)
        CoeReflect.setBoolean(target, "mStateAnimEnded", true)
        CoeReflect.setBoolean(target, "mFunBtnAnimEnded", true)
        CoeReflect.setBoolean(target, "mOuterBtnAnimEnded", true)
        CoeReflect.setFloat(target, "mLastStateAnimEndValue", 0f)
        CoeReflect.invoke(target, "checkAllStateAnimationsEnded")
    }

    fun isSupported(target: Any): Boolean = try {
        for (name in animationFields) CoeReflect.field(target.javaClass, name)
        CoeReflect.method(target.javaClass, "checkAllStateAnimationsEnded", arrayOfNulls<Any?>(0))
        true
    } catch (_: Throwable) {
        false
    }
}

// ----------------------------------------------------------------------
// HomeSearchNativeStyle
// ----------------------------------------------------------------------

internal class CoeHomeSearchNativeStyle(
    private val normalHeight: Int,
    private val collapsedHeight: Int,
    private val initialHeight: Int,
    private val paddingOwner: WeakReference<Any>,
    private val startGap: Int,
    private val endGap: Int,
    private val backgroundColor: Int?
) {

    private fun setColor(view: View, color: Int) {
        if (CoeReflect.getInt(view, "mNormalBackgroundColor") != color) {
            CoeReflect.invoke(view, "setSearchBackgroundColor", ColorStateList.valueOf(color))
        }
    }

    private fun setInt(target: Any, name: String, value: Int): Boolean {
        if (CoeReflect.getInt(target, name) == value) return false
        CoeReflect.setInt(target, name, value)
        return true
    }

    fun applyHomepage(view: View, innerPx: Int, extraPx: Int, darkBg: Boolean): Boolean {
        var changed = setInt(view, "mInitSearchBarHeight", innerPx) ||
            setInt(view, "mCollapsedMinHeight", innerPx) ||
            setInt(view, "mNormalBackgroundHeight", innerPx)
        val owner = paddingOwner.get()
        if (owner != null) {
            val withStart = setInt(owner, "mSearchIconStartGap", startGap + extraPx) || changed
            changed = setInt(owner, "mEditFrameEndGap", endGap + extraPx) || withStart
        }
        if (darkBg && backgroundColor != null &&
            (view.resources.configuration.uiMode and 48) == 32
        ) {
            setColor(view, -16777216)
        }
        return changed
    }

    fun restore(view: View) {
        setInt(view, "mNormalBackgroundHeight", normalHeight)
        setInt(view, "mCollapsedMinHeight", collapsedHeight)
        setInt(view, "mInitSearchBarHeight", initialHeight)
        val owner = paddingOwner.get()
        if (owner != null) {
            setInt(owner, "mSearchIconStartGap", startGap)
            setInt(owner, "mEditFrameEndGap", endGap)
        }
        if (backgroundColor != null) setColor(view, backgroundColor)
    }

    companion object {

        fun capture(view: View): CoeHomeSearchNativeStyle {
            val backgroundView = try {
                CoeReflect.get(view, "mSearchBarBackgroundView")
            } catch (_: Throwable) {
                null
            }
            var owner: Any = view
            if (backgroundView != null) {
                val readable = try {
                    CoeReflect.getInt(backgroundView, "mSearchIconStartGap")
                    true
                } catch (_: Throwable) {
                    false
                }
                if (readable) owner = backgroundView
            }
            val normalHeight = CoeReflect.getInt(view, "mNormalBackgroundHeight")
            val collapsedHeight = CoeReflect.getInt(view, "mCollapsedMinHeight")
            val initialHeight = CoeReflect.getInt(view, "mInitSearchBarHeight")
            val startGap = CoeReflect.getInt(owner, "mSearchIconStartGap")
            val endGap = CoeReflect.getInt(owner, "mEditFrameEndGap")
            val backgroundColor = try {
                CoeReflect.getInt(view, "mNormalBackgroundColor")
            } catch (_: Throwable) {
                null
            }
            return CoeHomeSearchNativeStyle(
                normalHeight, collapsedHeight, initialHeight, WeakReference(owner),
                startGap, endGap, backgroundColor
            )
        }
    }
}

// ----------------------------------------------------------------------
// 供 CoeToolbarHook 复用的小工具
// ----------------------------------------------------------------------

internal fun findViewByClassNameKeyword(root: ViewGroup, keyword: String): View? {
    if (root.javaClass.name.contains(keyword)) return root
    for (i in 0 until root.childCount) {
        val child = root.getChildAt(i)
        if (child.javaClass.name.contains(keyword)) return child
        if (child is ViewGroup) {
            val found = findViewByClassNameKeyword(child, keyword)
            if (found != null) return found
        }
    }
    return null
}
