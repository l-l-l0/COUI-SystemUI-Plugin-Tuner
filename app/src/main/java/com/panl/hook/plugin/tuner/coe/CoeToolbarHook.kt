package com.panl.hook.plugin.tuner.coe

import android.app.Activity
import android.content.ContextWrapper
import android.content.Intent
import android.graphics.Canvas
import android.graphics.Paint
import android.graphics.Rect
import android.graphics.RectF
import android.graphics.Typeface
import android.os.Bundle
import android.view.View
import android.view.ViewGroup
import android.view.ViewTreeObserver
import android.widget.TextView
import com.panl.hook.plugin.tuner.amalor.NativeRuntime
import java.lang.reflect.Method
import java.util.Collections
import java.util.Locale
import java.util.WeakHashMap

/**
 * one.dot.couiexpressive.hooks.widget.ToolbarHook 的移植。
 *
 * 挂的目标：
 * - com.android.settings.intelligence.search.SearchViewAnimate
 *     · 所有 declared 构造器 → after：Context 链里出现 SettingsHomepageActivity 就 initializeHomeSearch
 *     · 继承链上第一个声明 dispatchDraw(Canvas) 的类 → after：给搜索框画描边
 *     · changeStateWithAnimation(int) / changeStateImmediately(int) / notifyOnStateChange(int,int)
 *       （首个「名字 + 参数个数 + 全 int 参数」的 declared 方法）→ before/after 成对：搜索态切换
 *     · 继承链上第一个声明 onMeasure(int,int) 的类 → before：按 homepage_current_outer_height 固定高度
 * - android.app.Activity#onCreate(Bundle) → after：装全局布局监听，按 AppBarLayout 类型分派
 * - com.google.android.material.appbar.COUIFloatingScrollingViewBehavior#applyPaddingHeaderOffset
 * - android.view.View#setPadding / setPaddingRelative (int,int,int,int)
 * - com.oplus.settings.SettingsBaseFragment#initMainLayoutPaddingTop
 * - com.coui.appcompat.toolbar.AppBarBlurOverlayBehavior#updateOverlayBounds
 *   （仅 com.oplus.notificationmanager / com.oplus.wirelesssettings）
 *
 * COE 在 handleLoadPackage 里按 `enable_toolbar_hook` / `enable_home_header_hook` 决定是否安装，
 * 这里按要求改成「全部先挂上，运行时读 CoeConfig 判断」，保留 `if (!enabled) return` 的语义。
 */
internal object CoeToolbarHook {

    private const val TAG = "ToolbarHook"

    private const val AUDIO_FILE_PICKER_ACTIVITY = "AudioFilePickerActivity"
    private const val FONT_AND_DISPLAY_SETTINGS_ACTIVITY = "FontAndDisplaySettingsActivity"
    private const val FONT_AND_DISPLAY_SETTINGS_FRAGMENT = "FontAndDisplay"

    private const val SEARCH_VIEW_ANIMATE = "com.android.settings.intelligence.search.SearchViewAnimate"

    private const val TAG_SEARCH_INITIALIZED = "homepage_search_initialized"
    private const val TAG_NATIVE_SEARCH = "homepage_native_search"
    private const val TAG_CUSTOM_LAYOUT = "homepage_custom_layout"
    private const val TAG_NATIVE_LAYOUT = "homepage_native_layout"
    private const val TAG_NATIVE_STYLE = "homepage_native_style"
    private const val TAG_TRANSITION_STATE = "homepage_transition_state"
    private const val TAG_ANIMATION_HANDOFF = "homepage_animation_handoff"
    private const val TAG_FIXED_MODE = "homepage_fixed_mode"
    private const val TAG_TITLE_CACHES_CLEARED = "homepage_title_caches_cleared"
    private const val TAG_CURRENT_OUTER_HEIGHT = "homepage_current_outer_height"
    private const val TAG_LAYOUT_LISTENER = "coui_toolbar_layout_listener"

    /** dispatchDraw 描边用：框架颜色 id（0x01060021 / 0x01060023），原实现直接写死这两个 id。 */
    private const val OUTLINE_COLOR_RES_LIGHT = 0x01060021
    private const val OUTLINE_COLOR_RES_DARK = 0x01060023
    private const val OUTLINE_COLOR_FALLBACK_LIGHT = -8817538
    private const val OUTLINE_COLOR_FALLBACK_DARK = -3488560

    private val collapsedOnlyToolbarTitles: Set<String> = linkedSetOf(
        "无障碍", "Accessibility", "無障礙", "ユーザー補助", "管理语言", "Edit", "管理語言", "編集"
    )

    private val processedViews: MutableMap<View, Boolean> = WeakHashMap()

    /** 同一个 ClassLoader 只装一次，避免重复挂钩。 */
    private val installedLoaders: MutableMap<ClassLoader, Boolean> =
        Collections.synchronizedMap(WeakHashMap())

    @Volatile
    private var borderPaint: Paint? = null

    @Volatile
    private var lastDarkModeState: Boolean? = null

    // ------------------------------------------------------------------ 入口

    @JvmStatic
    fun install(loader: ClassLoader) = install(loader, null)

    /** @param packageName 可选；COE 对 com.android.systemui 直接跳过，这里保留同样的语义。 */
    @JvmStatic
    fun install(loader: ClassLoader, packageName: String?) {
        if (packageName == "com.android.systemui") return
        synchronized(installedLoaders) {
            if (installedLoaders.put(loader, true) != null) return
        }
        val runtime = NativeRuntime(loader)
        runtime.installAlways("coe-toolbar-hook") {
            CoeToolbarLayoutCompat.install(runtime, loader)
            CoeToolbarBlurCompat.install(runtime, loader, packageName)
            installSearchHooks(runtime, loader)
            installActivityHook(runtime)
        }
    }

    // ------------------------------------------------------------------ 运行时开关

    private fun enableToolbarHook(): Boolean = CoeKeys.bool(CoeKeys.ENABLE_TOOLBAR_HOOK, true)

    private fun enableHomeHeaderHook(): Boolean = CoeKeys.bool(CoeKeys.ENABLE_HOME_HEADER_HOOK, true)

    private fun useScaleAnim(): Boolean = CoeKeys.bool(CoeKeys.TOOLBAR_USE_SCALE_ANIM, false)

    private fun homeHeaderHeightDp(): Int = CoeKeys.int(CoeKeys.HOME_HEADER_HEIGHT, 80)

    private fun homeSearchHeightDp(): Int = CoeKeys.int(CoeKeys.HOME_SEARCH_HEIGHT, 65)

    private fun homeSearchDarkBg(): Boolean = CoeKeys.bool(CoeKeys.HOME_SEARCH_DARK_BG, false)

    // ------------------------------------------------------------------ 安装

    private fun installSearchHooks(runtime: NativeRuntime, loader: ClassLoader) {
        try {
            val searchClass = CoeReflect.findClass(loader, SEARCH_VIEW_ANIMATE) ?: return

            // 1) 所有 declared 构造器
            for (constructor in searchClass.declaredConstructors) {
                constructor.isAccessible = true
                runtime.hookAfter(
                    "coe-toolbar:search-ctor" + constructor.parameterTypes.joinToString(",", "(", ")") { it.name },
                    constructor
                ) { chain ->
                    if (!enableHomeHeaderHook()) return@hookAfter
                    val view = chain.thisObject as? View ?: return@hookAfter
                    var context = view.context
                    for (i in 0 until 12) {
                        if (context.javaClass.name.contains("SettingsHomepageActivity")) {
                            initializeHomeSearch(view)
                            return@hookAfter
                        }
                        context = (context as? ContextWrapper)?.baseContext ?: return@hookAfter
                    }
                }
            }

            // 2) dispatchDraw(Canvas)：沿继承链找第一个声明它的类
            var owner: Class<*>? = searchClass
            while (owner != null && owner != Any::class.java) {
                val current = owner
                val method = try {
                    current.getDeclaredMethod("dispatchDraw", Canvas::class.java)
                } catch (_: NoSuchMethodException) {
                    null
                } catch (_: Throwable) {
                    break
                }
                if (method == null) {
                    owner = current.superclass
                    continue
                }
                method.isAccessible = true
                runtime.hookAfter("coe-toolbar:search-dispatchDraw", method) { chain ->
                    val view = chain.thisObject as? View ?: return@hookAfter
                    if (CoeReflect.tag(view, TAG_CUSTOM_LAYOUT) != true) return@hookAfter
                    val canvas = chain.getArg(0) as? Canvas ?: return@hookAfter
                    drawSearchOutline(view, canvas)
                }
                break
            }

            // 3) 状态切换方法
            for ((name, argCount) in listOf(
                "changeStateWithAnimation" to 1,
                "changeStateImmediately" to 1,
                "notifyOnStateChange" to 2
            )) {
                val method = findStateMethod(searchClass, name, argCount) ?: continue
                CoeHooks.guarded(
                    runtime,
                    "coe-toolbar:search-$name",
                    method,
                    before = { chain ->
                        val view = chain.thisObject as? View
                        val arg = if (view != null) chain.getArg(argCount - 1) as? Int else null
                        if (view != null && arg != null &&
                            beginHomeSearchTransition(view, arg != 0, name == "notifyOnStateChange")
                        ) {
                            view
                        } else {
                            null
                        }
                    },
                    after = { _, payload ->
                        val view = payload as? View
                        if (view != null) endHomeSearchTransition(view)
                    }
                )
                CoeLog.info(TAG, "home-search-state-hook", "method=${method.declaringClass.name}.$name")
            }

            // 4) onMeasure(int,int)
            var measureOwner: Class<*>? = searchClass
            while (measureOwner != null) {
                val current = measureOwner
                val method = try {
                    current.getDeclaredMethod("onMeasure", Integer.TYPE, Integer.TYPE)
                } catch (_: Throwable) {
                    null
                }
                if (method != null) {
                    method.isAccessible = true
                    runtime.hookBefore("coe-toolbar:search-onMeasure", method) { chain ->
                        val view = chain.thisObject as? View ?: return@hookBefore
                        if (CoeReflect.tag(view, TAG_CUSTOM_LAYOUT) != true) return@hookBefore
                        val height = CoeReflect.tag(view, TAG_CURRENT_OUTER_HEIGHT) as? Int
                            ?: return@hookBefore
                        val args = chain.param.args
                        if (args != null && args.size > 1) {
                            args[1] = View.MeasureSpec.makeMeasureSpec(height, View.MeasureSpec.EXACTLY)
                        }
                    }
                    CoeLog.info(TAG, "home-search-measure", "owner=${method.declaringClass.name}")
                    break
                }
                measureOwner = current.superclass
            }
        } catch (t: Throwable) {
            CoeLog.error(TAG, "home-search-install", "search hooks failed", t)
        }
    }

    /** 继承链上第一个「名字匹配 + 参数个数匹配 + 参数全是 int」的 declared 方法。 */
    private fun findStateMethod(type: Class<*>, name: String, argCount: Int): Method? {
        var owner: Class<*>? = type
        while (owner != null) {
            for (method in owner.declaredMethods) {
                if (method.name != name) continue
                if (method.parameterTypes.size != argCount) continue
                if (!method.parameterTypes.all { it == Integer.TYPE }) continue
                method.isAccessible = true
                return method
            }
            owner = owner.superclass
        }
        return null
    }

    private fun installActivityHook(runtime: NativeRuntime) {
        try {
            for (method in CoeReflect.declaredMethods(Activity::class.java, "onCreate")) {
                runtime.hookAfter("coe-toolbar:activity-onCreate${method.parameterTypes.size}", method) { chain ->
                    val activity = chain.thisObject as? Activity ?: return@hookAfter
                    if (activity.packageName == "com.android.systemui") return@hookAfter
                    val decor = activity.window?.decorView as? ViewGroup ?: return@hookAfter
                    if (CoeReflect.tag(decor, TAG_LAYOUT_LISTENER) == true) return@hookAfter
                    CoeReflect.putTag(decor, true, TAG_LAYOUT_LISTENER)
                    decor.viewTreeObserver.addOnGlobalLayoutListener {
                        onGlobalLayout(activity, decor)
                    }
                }
            }
        } catch (t: Throwable) {
            CoeLog.error(TAG, "install", "core hook installation failed", t)
        }
    }

    // ------------------------------------------------------------------ 全局布局回调

    private fun onGlobalLayout(activity: Activity, decorView: ViewGroup) {
        try {
            val appBar = findViewByClassNameKeyword(decorView, "AppBarLayout") as? ViewGroup ?: return
            val hasHomeCoordinator = findViewByClassNameKeyword(decorView, "HomePageCoordinatorLayout") != null
            if (appBar.height <= 0) return
            if (hasHomeCoordinator) {
                applyHomePageSlimMagic(appBar)
                return
            }
            if (!enableToolbarHook()) return
            synchronized(processedViews) {
                if (processedViews.containsKey(appBar)) return
            }
            val toolbar = findViewByClassNameKeyword(appBar, "COUIToolbar") as? ViewGroup ?: return
            val title = CoeReflect.invoke(toolbar, "getCOUITitleTextView") as? TextView ?: return
            val text = title.text ?: return
            if (isBlank(text)) return
            synchronized(processedViews) { processedViews[appBar] = true }

            if (shouldUseCollapsedOnlyTitleStyle(activity, decorView, appBar)) {
                applyStaticTitleStyle(appBar)
            } else if (useScaleAnim()) {
                CoeToolbarScale.applyAntiFlickerMagic(decorView, appBar)
            } else {
                CoeToolbarFade.applyAntiFlickerMagic(decorView, appBar)
            }
        } catch (_: Throwable) {
        }
    }

    /** du1.G：全部字符都是空白（Character.isWhitespace || isSpaceChar）。 */
    private fun isBlank(text: CharSequence): Boolean {
        for (i in 0 until text.length) {
            val c = text[i]
            if (!Character.isWhitespace(c) && !Character.isSpaceChar(c)) return false
        }
        return true
    }

    // ------------------------------------------------------------------ 标题

    private fun applyStaticTitleStyle(appBar: ViewGroup) {
        val collapsedScale = CoeKeys.float(CoeKeys.TOOLBAR_COLLAPSED_FONT_SCALE, 1.1f)
        val collapsedWeight = CoeKeys.int(CoeKeys.TOOLBAR_COLLAPSED_WEIGHT, 500)
        val toolbar = findViewByClassNameKeyword(appBar, "COUIToolbar") as? ViewGroup ?: return
        val title = CoeReflect.invoke(toolbar, "getCOUITitleTextView") as? TextView ?: return
        appBar.viewTreeObserver.addOnPreDrawListener(object : ViewTreeObserver.OnPreDrawListener {
            override fun onPreDraw(): Boolean {
                try {
                    title.pivotX = 0.0f
                    title.pivotY = title.height / 2.0f
                    title.scaleX = collapsedScale
                    title.scaleY = collapsedScale
                    title.typeface = Typeface.create(Typeface.SANS_SERIF, collapsedWeight, false)
                } catch (_: Throwable) {
                }
                appBar.viewTreeObserver.removeOnPreDrawListener(this)
                return true
            }
        })
    }

    private fun shouldUseCollapsedOnlyTitleStyle(
        activity: Activity,
        decorView: ViewGroup,
        appBar: ViewGroup
    ): Boolean = hasSearchBox(decorView) ||
        hasCollapsedOnlyToolbarTitle(appBar) ||
        isCollapsedOnlyActivity(activity)

    private fun hasSearchBox(root: ViewGroup): Boolean {
        for (i in 0 until root.childCount) {
            val child = root.getChildAt(i) ?: continue
            val lower = child.javaClass.name.lowercase(Locale.ROOT)
            if (lower.contains("search") || lower.contains("edittext")) return true
            if (child is ViewGroup && hasSearchBox(child)) return true
        }
        return false
    }

    private fun hasCollapsedOnlyToolbarTitle(appBar: ViewGroup): Boolean {
        val toolbar = findViewByClassNameKeyword(appBar, "COUIToolbar") as? ViewGroup ?: return false
        val title = CoeReflect.invoke(toolbar, "getCOUITitleTextView") as? TextView ?: return false
        val text = title.text?.toString()
        return collapsedOnlyToolbarTitles.contains(text)
    }

    private fun isCollapsedOnlyActivity(activity: Activity): Boolean {
        val candidates = ArrayList<String?>()
        candidates.add(activity.javaClass.name)
        candidates.add(activity.localClassName)
        candidates.add(activity.componentName.className)
        val intent: Intent? = activity.intent
        candidates.add(intent?.component?.className)
        val extras = activity.intent?.extras
        if (extras != null) collectStringValues(extras, candidates)
        for (candidate in candidates) {
            if (candidate == null) continue
            if (candidate.contains(FONT_AND_DISPLAY_SETTINGS_ACTIVITY, ignoreCase = true) ||
                candidate.contains(FONT_AND_DISPLAY_SETTINGS_FRAGMENT, ignoreCase = true) ||
                candidate.contains(AUDIO_FILE_PICKER_ACTIVITY, ignoreCase = true)
            ) {
                return true
            }
        }
        return false
    }

    private fun collectStringValues(bundle: Bundle, out: MutableList<String?>) {
        for (key in bundle.keySet()) {
            out.add(key)
            when (val value = bundle.get(key)) {
                is String -> out.add(value)
                is CharSequence -> out.add(value.toString())
                is Array<*> -> for (item in value) out.add(item?.toString())
                is Bundle -> collectStringValues(value, out)
            }
        }
    }

    // ------------------------------------------------------------------ 搜索框描边

    private fun drawSearchOutline(view: View, canvas: Canvas) {
        try {
            val context = view.context
            val dark = (context.resources.configuration.uiMode and 48) == 32
            if (borderPaint == null || lastDarkModeState != dark) {
                val fallback = if (dark) OUTLINE_COLOR_FALLBACK_DARK else OUTLINE_COLOR_FALLBACK_LIGHT
                val resId = if (dark) OUTLINE_COLOR_RES_DARK else OUTLINE_COLOR_RES_LIGHT
                val color = try {
                    context.resources.getColor(resId, context.theme)
                } catch (_: Throwable) {
                    fallback
                }
                val paint = borderPaint ?: Paint().apply {
                    style = Paint.Style.STROKE
                    isAntiAlias = true
                }
                paint.strokeWidth = dpToPx(context, 1).toFloat()
                paint.color = color
                borderPaint = paint
                lastDarkModeState = dark
            }
            val paint = borderPaint ?: return
            paint.alpha = 255
            drawHomeSearchOutline(view, canvas, paint)
        } catch (t: Throwable) {
            CoeLog.error(TAG, "home-search-outline", "outline drawing failed", t)
        }
    }

    private fun drawHomeSearchOutline(view: View, canvas: Canvas, paint: Paint) {
        val backgroundView = try {
            CoeReflect.get(view, "mSearchBarBackgroundView") as? View
        } catch (_: Throwable) {
            null
        }
        if (backgroundView == null) {
            val rect = CoeReflect.get(view, "mBackgroundRect") as? Rect ?: return
            val radius = rect.height() / 2.0f
            canvas.drawRoundRect(
                rect.left.toFloat(), rect.top.toFloat(), rect.right.toFloat(), rect.bottom.toFloat(),
                radius, radius, paint
            )
            return
        }
        val bounds = CoeReflect.get(backgroundView, "mBackgroundBounds") as? RectF ?: return
        if (bounds.isEmpty) return
        val save = canvas.save()
        try {
            canvas.translate(
                (backgroundView.left - view.scrollX).toFloat(),
                (backgroundView.top - view.scrollY).toFloat()
            )
            canvas.concat(backgroundView.matrix)
            val radius = bounds.height() / 2.0f
            canvas.drawRoundRect(bounds, radius, radius, paint)
        } finally {
            canvas.restoreToCount(save)
        }
    }

    // ------------------------------------------------------------------ 首页头部

    private fun applyHomePageSlimMagic(root: ViewGroup) {
        if (!enableHomeHeaderHook()) return
        try {
            val search = findViewByClassNameKeyword(root, "SearchViewAnimate") ?: return
            initializeHomeSearch(search)
            if (CoeReflect.tag(search, TAG_SEARCH_INITIALIZED) != true ||
                CoeReflect.tag(search, TAG_NATIVE_SEARCH) == true
            ) {
                return
            }
            if (CoeReflect.tag(root, TAG_NATIVE_LAYOUT) == null) {
                CoeReflect.putTag(root, CoeHomeHeaderNativeLayout.capture(root), TAG_NATIVE_LAYOUT)
            }
            CoeReflect.putTag(search, true, TAG_CUSTOM_LAYOUT)
            applyHomeSearchLayout(search)

            val mode = try {
                CoeReflect.invoke(root, "getMode") as? Int
            } catch (_: Throwable) {
                null
            }
            if (CoeReflect.tag(root, TAG_FIXED_MODE) != true || (mode != null && mode != 2)) {
                try {
                    CoeReflect.invoke(root, "setMode", 2)
                } catch (t: Throwable) {
                    CoeLog.warn(TAG, "home-fixed-mode", "fixed mode unavailable; pinning child flags", t)
                }
                try {
                    CoeReflect.invoke(root, "setExpanded", true, false)
                } catch (t: Throwable) {
                    CoeLog.warn(TAG, "home-expand", "initial offset reset unavailable", t)
                }
                CoeReflect.putTag(root, true, TAG_FIXED_MODE)
                CoeLog.info(TAG, "home-header", "fixed header class=${root.javaClass.name}")
            }

            var changed = false
            for (i in 0 until root.childCount) {
                val child = root.getChildAt(i)
                val params = child.layoutParams
                try {
                    val flags = CoeReflect.invoke(params, "getScrollFlags") as? Int
                    if (flags == null || flags != 0) {
                        CoeReflect.invoke(params, "setScrollFlags", 0)
                        child.layoutParams = params
                        changed = true
                    }
                } catch (_: Throwable) {
                }
            }
            changed = nukeSpaceAndFixMargin(root) || changed

            val collapsing = findViewByClassNameKeyword(root, "CollapsingToolbarLayout") as? ViewGroup
            if (collapsing != null) {
                if (CoeReflect.tag(root, TAG_TITLE_CACHES_CLEARED) != true) {
                    var owner: Class<*>? = root.javaClass
                    while (owner != null) {
                        val field = try {
                            owner.getDeclaredField("mCollapsingToolbarHeight")
                        } catch (_: Throwable) {
                            null
                        }
                        if (field != null) {
                            field.isAccessible = true
                            field.setInt(root, 0)
                        }
                        owner = owner.superclass
                    }
                    CoeReflect.putTag(root, true, TAG_TITLE_CACHES_CLEARED)
                }
                if (collapsing.visibility != View.GONE) {
                    collapsing.visibility = View.GONE
                    changed = true
                }
                if (collapsing.layoutParams.height != 0) {
                    collapsing.layoutParams.height = 0
                    changed = true
                }
            }

            if (root.layoutParams.height != ViewGroup.LayoutParams.WRAP_CONTENT) {
                root.layoutParams.height = ViewGroup.LayoutParams.WRAP_CONTENT
                changed = true
            }
            replaceSearchHint(root)
            if (root.paddingBottom != 0) {
                root.setPadding(root.paddingLeft, root.paddingTop, root.paddingRight, 0)
                changed = true
            }
            if (changed) root.requestLayout()
        } catch (t: Throwable) {
            CoeLog.error(TAG, "home-header-layout", "header adjustment failed", t)
        }
    }

    private fun applyHomeSearchLayout(view: View) {
        val nativeStyle = CoeReflect.tag(view, TAG_NATIVE_STYLE) as? CoeHomeSearchNativeStyle ?: return
        val heights = CoeHomeHeaderHeights.fromDp(homeHeaderHeightDp(), homeSearchHeightDp())
        val innerPx = dpToPx(view.context, heights.normalInner)
        val outerPx = dpToPx(view.context, heights.normalOuter)
        CoeReflect.putTag(view, outerPx, TAG_CURRENT_OUTER_HEIGHT)
        var changed = nativeStyle.applyHomepage(view, innerPx, dpToPx(view.context, 8), homeSearchDarkBg())
        val params = view.layoutParams
        if (params != null && params.height != outerPx) {
            params.height = outerPx
            view.layoutParams = params
            changed = true
        }
        if (changed) view.requestLayout()
        view.invalidate()
    }

    private fun initializeHomeSearch(view: View) {
        if (!enableHomeHeaderHook() || CoeReflect.tag(view, TAG_SEARCH_INITIALIZED) == true) return
        try {
            CoeReflect.putTag(view, CoeHomeSearchNativeStyle.capture(view), TAG_NATIVE_STYLE)
            val state = try {
                CoeReflect.invoke(view, "getSearchState") as? Int
            } catch (_: Throwable) {
                null
            } ?: 0
            CoeReflect.putTag(view, state != 0, TAG_NATIVE_SEARCH)
            CoeReflect.putTag(view, CoeHomeSearchTransition(state != 0), TAG_TRANSITION_STATE)
            val supported = CoeHomeSearchNativeAnimation.isSupported(view)
            CoeReflect.putTag(view, supported, TAG_ANIMATION_HANDOFF)
            if (!supported) {
                CoeLog.warn(
                    TAG, "home-search-animation-compat",
                    "native spring completion unavailable class=${view.javaClass.name}"
                )
            }
            CoeReflect.putTag(view, true, TAG_SEARCH_INITIALIZED)
            CoeLog.info(TAG, "home-search-init", "state=$state native snapshot captured")
        } catch (t: Throwable) {
            CoeLog.error(TAG, "home-search-init", "search initialization failed", t)
        }
    }

    private fun beginHomeSearchTransition(view: View, search: Boolean, notify: Boolean): Boolean {
        val transition = CoeReflect.tag(view, TAG_TRANSITION_STATE) as? CoeHomeSearchTransition ?: return false
        if (transition.settling || (notify && transition.depth > 0)) return false
        if (transition.begin(search)) {
            try {
                transition.settling = true
                try {
                    if (CoeReflect.tag(view, TAG_ANIMATION_HANDOFF) == true) {
                        CoeHomeSearchNativeAnimation.cancel(view)
                    }
                    if (search) setHomeSearchLayoutMode(view, true)
                    return true
                } finally {
                    transition.settling = false
                }
            } catch (t: Throwable) {
                CoeLog.error(TAG, "home-search-transition-begin", "native animation handoff failed", t)
            }
        }
        return true
    }

    private fun endHomeSearchTransition(view: View) {
        val transition = CoeReflect.tag(view, TAG_TRANSITION_STATE) as? CoeHomeSearchTransition ?: return
        if (!transition.end()) return
        try {
            if (transition.targetSearch) return
            transition.settling = true
            try {
                if (CoeReflect.tag(view, TAG_ANIMATION_HANDOFF) == true &&
                    CoeReflect.tag(view, TAG_CUSTOM_LAYOUT) != true
                ) {
                    CoeHomeSearchNativeAnimation.finishNormal(view)
                }
                setHomeSearchLayoutMode(view, false)
            } finally {
                transition.settling = false
            }
        } catch (t: Throwable) {
            CoeLog.error(TAG, "home-search-transition-end", "native animation completion failed", t)
        }
    }

    private fun setHomeSearchLayoutMode(view: View, native: Boolean) {
        if (CoeReflect.tag(view, TAG_SEARCH_INITIALIZED) != true) return
        try {
            val wasNative = CoeReflect.tag(view, TAG_NATIVE_SEARCH) == true
            CoeReflect.putTag(view, native, TAG_NATIVE_SEARCH)

            var appBar: ViewGroup? = null
            var parent = view.parent
            while (parent != null) {
                if (parent is ViewGroup && parent.javaClass.name.contains("AppBarLayout")) {
                    appBar = parent
                    break
                }
                parent = parent.parent
            }

            if (native) {
                CoeReflect.putTag(view, false, TAG_CUSTOM_LAYOUT)
                if (!wasNative) {
                    if (appBar != null && CoeReflect.tag(appBar, TAG_NATIVE_LAYOUT) == null) {
                        CoeReflect.putTag(
                            appBar,
                            CoeHomeHeaderNativeLayout.capture(appBar),
                            TAG_NATIVE_LAYOUT
                        )
                    }
                    (CoeReflect.tag(view, TAG_NATIVE_STYLE) as? CoeHomeSearchNativeStyle)?.restore(view)
                    if (appBar != null) {
                        (CoeReflect.tag(appBar, TAG_NATIVE_LAYOUT) as? CoeHomeHeaderNativeLayout)
                            ?.restore(appBar)
                        CoeReflect.removeTag(appBar, TAG_FIXED_MODE)
                        CoeReflect.removeTag(appBar, TAG_TITLE_CACHES_CLEARED)
                    }
                    view.requestLayout()
                }
            } else if (appBar != null) {
                applyHomePageSlimMagic(appBar)
            }
            if (wasNative != native) {
                CoeLog.debug(TAG, "home-search-layout", "native=$native")
            }
        } catch (t: Throwable) {
            CoeLog.error(TAG, "home-search-layout", "layout handoff failed", t)
        }
    }

    // ------------------------------------------------------------------ 子节点清理

    /**
     * 注意：反编译结果里递归分支是
     * `if (!nuke(child) && !z) z = false; z = true`
     * 也就是只要递归进了一个 ViewGroup 子节点就把 changed 置 true —— 这是 COE 的原始行为，这里照抄。
     */
    private fun nukeSpaceAndFixMargin(root: ViewGroup): Boolean {
        var changed = false
        for (i in 0 until root.childCount) {
            val child = root.getChildAt(i) ?: continue
            val lower = child.javaClass.name.lowercase(Locale.ROOT)
            if (lower.contains("search") || lower.contains("edittext")) {
                val params = child.layoutParams
                if (params is ViewGroup.MarginLayoutParams && params.topMargin < 0) {
                    params.topMargin = 0
                    child.layoutParams = params
                    changed = true
                }
                if (lower.contains("searchviewanimate")) {
                    val stored = CoeReflect.tag(child, TAG_CURRENT_OUTER_HEIGHT) as? Int
                    val height = stored ?: dpToPx(child.context, homeHeaderHeightDp())
                    if (params.height != height) {
                        params.height = height
                        child.layoutParams = params
                        changed = true
                    }
                }
            } else {
                if (child is TextView) {
                    if (child.text.toString() == "设置" || child.textSize > 50.0f) {
                        if (child.visibility != View.GONE) {
                            child.visibility = View.GONE
                            changed = true
                        }
                    }
                }
                if (lower.contains("space")) {
                    if (child.visibility != View.GONE) {
                        child.visibility = View.GONE
                        changed = true
                    }
                    if (child.layoutParams.height != 0) {
                        child.layoutParams.height = 0
                        changed = true
                    }
                } else if (child is ViewGroup) {
                    nukeSpaceAndFixMargin(child)
                    changed = true
                }
            }
        }
        return changed
    }

    private fun replaceSearchHint(root: ViewGroup) {
        for (i in 0 until root.childCount) {
            val child = root.getChildAt(i)
            if (child is TextView) {
                val hint = child.hint?.toString()
                val language = child.resources.configuration.locales[0].language
                when {
                    hint == "搜索设置项" -> child.hint = "搜索设置"
                    hint == "Search" -> child.hint = "Search Settings"
                    hint == "搜尋設定項目" || hint == "搜尋設定" ||
                        (hint == "おたおめww" && language == "zh") -> child.hint = "搜尋設定"
                    hint == "検索" || hint == "設定を検索" ||
                        (hint == "おたおめww" && language == "ja") -> child.hint = "設定を検索"
                }
            } else if (child is ViewGroup) {
                replaceSearchHint(child)
            }
        }
    }
}
