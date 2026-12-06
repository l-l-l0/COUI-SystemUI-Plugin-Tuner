package com.panl.hook.plugin.tuner.coe

import android.animation.Animator
import android.content.Context
import android.content.res.ColorStateList
import android.graphics.Canvas
import android.view.MotionEvent
import android.view.View
import android.view.ViewGroup
import android.widget.FrameLayout
import android.widget.LinearLayout
import android.widget.TextView
import com.panl.hook.plugin.tuner.amalor.NativeRuntime
import java.lang.reflect.Method

/**
 * 移植自 COE `one.dot.couiexpressive.hooks.widget.WifiButtonHook`（继承 AppInfoButtonHook）。
 *
 * 原始行为：在 `com.oplus.wirelesssettings` 进程里，把
 * `com.oplus.wirelesssettings.wifi.detail.WifiOperateItemView` 整个压平（去掉自带背景 / 前景 /
 * 动画 / padding，高度钉死 86dp），再把它内部的操作 TextView 换成 AppInfoButtonHook 那套胶囊。
 *
 * 开关：与 AppInfoButtonHook 共用 cr.G -> "widget.enable_button_hook"（别名 "enable_button_hook"），默认 true。
 *
 * 注意（忠实移植）：COE 的 hookInheritedMethod 会沿继承链找到第一个声明该方法的类去 hook，
 * 也就是把 View.setBackgroundColor / onMeasure / onAttachedToWindow / setLayoutParams /
 * onTouchEvent / setPressed / setSelected / drawableStateChanged 全部挂成进程级 View hook，
 * 再用 isWifiHost() 做类名过滤。这里保持一致。
 */
internal object CoeWifiButtonHook {

    private const val TAG = "WifiButtonHook"

    /** 调用方需要自己按包名过滤。 */
    const val PACKAGE = "com.oplus.wirelesssettings"

    private const val WIFI_OPERATE_ITEM_VIEW =
        "com.oplus.wirelesssettings.wifi.detail.WifiOperateItemView"

    private const val HOST_HEIGHT_DP = 86f

    private const val FIELD_CAPSULE = CoeAppInfoButtonHook.FIELD_CAPSULE
    private const val FIELD_LABEL = CoeAppInfoButtonHook.FIELD_LABEL
    private const val FIELD_WRAPPER = CoeAppInfoButtonHook.FIELD_WRAPPER
    private const val FIELD_WIFI_TRANSFORM_SCHEDULED = "expressive_wifi_button_transform_scheduled"

    private val ANIMATOR_FIELDS = arrayOf("mBackgroundAppearAnimator", "mBackgroundDisappearAnimator")

    /** setEnabled 的 before -> after 传值（对应 COE 的 y82.c(value, "enabledChanged")）。 */
    private val enabledChangedStack = ThreadLocal<ArrayDeque<Boolean>>()

    // ---------------------------------------------------------------- install

    @JvmStatic
    fun install(loader: ClassLoader) {
        val runtime = NativeRuntime(loader)
        runtime.installAlways("coe:wifi-button") {
            val target = CoeRefl.findClass(loader, WIFI_OPERATE_ITEM_VIEW)
            if (target == null) {
                CoeLog.info(TAG, "install: $WIFI_OPERATE_ITEM_VIEW not found")
                return@installAlways
            }
            hookWifiOperateItemView(runtime, target)
            CoeLog.info(TAG, "installed: event-driven styling installed for ${target.name}")
        }
    }

    private fun enabled(): Boolean = CoeAppInfoButtonHook.enabled()

    private fun isWifiHost(view: View): Boolean = view.javaClass.name == WIFI_OPERATE_ITEM_VIEW

    private fun logInstallFailure(what: String, error: Throwable) {
        CoeLog.warn(TAG, "install-$what: method hook unavailable", error)
    }

    /** COE 的 hookInheritedMethod：沿继承链找第一个 declared 该方法的类。 */
    private fun inheritedMethod(cls: Class<*>, name: String, vararg params: Class<*>): Method? {
        var current: Class<*>? = cls
        while (current != null) {
            val method = CoeRefl.declaredMethod(current, name, *params)
            if (method != null) return method
            current = current.superclass
        }
        return null
    }

    private fun hookWifiOperateItemView(runtime: NativeRuntime, cls: Class<*>) {
        val prefix = "coe:wifi-button:${cls.name}"

        // ---- 构造器：after -> prepareHost + scheduleTransform ----
        runCatching {
            CoeRefl.declaredConstructors(cls).forEachIndexed { index, ctor ->
                runtime.hookAfter("$prefix:ctor:$index", ctor) { chain ->
                    if (!enabled()) return@hookAfter
                    val view = chain.thisObject as? View ?: return@hookAfter
                    prepareHost(view)
                    scheduleTransform(view)
                }
            }
        }.onFailure { logInstallFailure("constructors", it) }

        // ---- initAnimation(Context)：after -> prepareHost ----
        val initAnimation = CoeRefl.declaredMethod(cls, "initAnimation", Context::class.java)
        if (initAnimation == null) {
            logInstallFailure("initAnimation", NoSuchMethodException("${cls.name}#initAnimation"))
        } else {
            runCatching {
                runtime.hookAfter("$prefix:initAnimation", initAnimation) { chain ->
                    if (!enabled()) return@hookAfter
                    val view = chain.thisObject as? View ?: return@hookAfter
                    prepareHost(view)
                }
            }.onFailure { logInstallFailure("initAnimation", it) }
        }

        // ---- draw(Canvas)：before -> clearHostDrawing ----
        val draw = CoeRefl.declaredMethod(cls, "draw", Canvas::class.java)
        if (draw == null) {
            logInstallFailure("draw", NoSuchMethodException("${cls.name}#draw"))
        } else {
            runCatching {
                runtime.hookBefore("$prefix:draw", draw) { chain ->
                    if (!enabled()) return@hookBefore
                    val view = chain.thisObject as? View ?: return@hookBefore
                    clearHostDrawing(view)
                }
            }.onFailure { logInstallFailure("draw", it) }
        }

        // ---- setBackgroundColor(int)：before 把颜色改成 0，after 清掉背景绘制 ----
        hookInherited("setBackgroundColor", cls, java.lang.Integer.TYPE) { method ->
            runtime.hookGuarded(
                "$prefix:setBackgroundColor",
                method,
                before@ { chain ->
                    val view = chain.thisObject as? View ?: return@before false
                    if (!enabled()) return@before false
                    // COE 的 after 无条件执行，所以这里必须返回 true 让 after 跑起来
                    if (isWifiHost(view)) chain.param.args[0] = 0
                    true
                },
                after@ { chain ->
                    val view = chain.thisObject as? View ?: return@after
                    if (isWifiHost(view)) clearHostDrawing(view)
                },
            )
        }

        // ---- onMeasure(int,int)：after 把高度钉到 86dp ----
        hookInherited(
            "onMeasure", cls,
            java.lang.Integer.TYPE, java.lang.Integer.TYPE,
        ) { method ->
            runtime.hookAfter("$prefix:onMeasure", method) { chain ->
                if (!enabled()) return@hookAfter
                val view = chain.thisObject as? View ?: return@hookAfter
                if (!isWifiHost(view)) return@hookAfter
                val height = dp(view.context, HOST_HEIGHT_DP)
                if (view.measuredHeight == height) return@hookAfter
                runCatching {
                    CoeRefl.invoke(view, "setMeasuredDimension", view.measuredWidth, height)
                }.onFailure { CoeLog.error(TAG, "onMeasure", it) }
            }
        }

        // ---- onAttachedToWindow()：after -> prepareHost + 钉高度 + scheduleTransform ----
        hookInherited("onAttachedToWindow", cls) { method ->
            runtime.hookAfter("$prefix:onAttachedToWindow", method) { chain ->
                if (!enabled()) return@hookAfter
                val view = chain.thisObject as? View ?: return@hookAfter
                if (!isWifiHost(view)) return@hookAfter
                prepareHost(view)
                forceHostLayoutHeight(view)
                scheduleTransform(view)
            }
        }

        // ---- setLayoutParams(LayoutParams)：before 把高度改成 86dp，after -> prepareHost ----
        hookInherited(
            "setLayoutParams", cls,
            ViewGroup.LayoutParams::class.java,
        ) { method ->
            runtime.hookGuarded(
                "$prefix:setLayoutParams",
                method,
                before@ { chain ->
                    val view = chain.thisObject as? View ?: return@before false
                    if (!enabled()) return@before false
                    // COE 的 after 无条件执行，所以这里必须返回 true 让 after 跑起来
                    if (isWifiHost(view)) {
                        val params = chain.getArg(0) as? ViewGroup.LayoutParams
                        if (params != null) params.height = dp(view.context, HOST_HEIGHT_DP)
                    }
                    true
                },
                after@ { chain ->
                    val view = chain.thisObject as? View ?: return@after
                    if (isWifiHost(view)) prepareHost(view)
                },
            )
        }

        // ---- onTouchEvent(MotionEvent)：before 里吞掉事件并自己 performClick ----
        hookInherited("onTouchEvent", cls, MotionEvent::class.java) { method ->
            runtime.hookBefore("$prefix:onTouchEvent", method) { chain ->
                if (!enabled()) return@hookBefore
                val view = chain.thisObject as? View ?: return@hookBefore
                if (!isWifiHost(view)) return@hookBefore
                val event = chain.getArg(0) as? MotionEvent ?: return@hookBefore

                prepareHost(view)
                setHostStateFieldsIdle(view)
                when (event.actionMasked) {
                    MotionEvent.ACTION_DOWN -> chain.setResult(true)
                    MotionEvent.ACTION_UP -> {
                        if (view.isEnabled && view.isShown) view.performClick()
                        chain.setResult(true)
                    }
                    MotionEvent.ACTION_MOVE, MotionEvent.ACTION_CANCEL -> chain.setResult(true)
                    else -> Unit
                }
            }
        }

        // ---- setPressed(boolean)：before 强制 false，after -> prepareHost ----
        hookInherited("setPressed", cls, java.lang.Boolean.TYPE) { method ->
            runtime.hookGuarded(
                "$prefix:setPressed",
                method,
                before@ { chain ->
                    val view = chain.thisObject as? View ?: return@before false
                    if (!enabled()) return@before false
                    // COE 的 after 无条件执行，所以这里必须返回 true 让 after 跑起来
                    if (isWifiHost(view)) chain.param.args[0] = false
                    true
                },
                after@ { chain ->
                    val view = chain.thisObject as? View ?: return@after
                    if (isWifiHost(view)) prepareHost(view)
                },
            )
        }

        // ---- setSelected(boolean)：before 强制 false，after -> 复位状态 + prepareHost ----
        hookInherited("setSelected", cls, java.lang.Boolean.TYPE) { method ->
            runtime.hookGuarded(
                "$prefix:setSelected",
                method,
                before@ { chain ->
                    val view = chain.thisObject as? View ?: return@before false
                    if (!enabled()) return@before false
                    // COE 的 after 无条件执行，所以这里必须返回 true 让 after 跑起来
                    if (isWifiHost(view)) chain.param.args[0] = false
                    true
                },
                after@ { chain ->
                    val view = chain.thisObject as? View ?: return@after
                    if (!isWifiHost(view)) return@after
                    setHostStateFieldsIdle(view)
                    prepareHost(view)
                },
            )
        }

        // ---- drawableStateChanged()：after -> 复位状态 + prepareHost ----
        hookInherited("drawableStateChanged", cls) { method ->
            runtime.hookAfter("$prefix:drawableStateChanged", method) { chain ->
                if (!enabled()) return@hookAfter
                val view = chain.thisObject as? View ?: return@hookAfter
                if (!isWifiHost(view)) return@hookAfter
                setHostStateFieldsIdle(view)
                prepareHost(view)
            }
        }

        // ---- setTitle(int)：after -> 重建文字胶囊 ----
        val setTitle = CoeRefl.declaredMethod(cls, "setTitle", java.lang.Integer.TYPE)
        if (setTitle == null) {
            logInstallFailure("setTitle", NoSuchMethodException("${cls.name}#setTitle"))
        } else {
            runCatching {
                runtime.hookAfter("$prefix:setTitle", setTitle) { chain ->
                    if (!enabled()) return@hookAfter
                    val view = chain.thisObject as? View ?: return@hookAfter
                    val text = findOperateText(view) ?: return@hookAfter
                    CoeAppInfoButtonHook.setButtonClickTarget(text, view)
                    compactOriginalHierarchy(text)
                    CoeAppInfoButtonHook.updateTransformedButtonText(text, text.text)
                    CoeAppInfoButtonHook.refreshTransformedButton(text)
                    compactTransformedHierarchy(text)
                    applyWifiLabelColor(text)
                }
            }.onFailure { logInstallFailure("setTitle", it) }
        }

        // ---- setIcon(int)：after -> 重建图标胶囊 ----
        val setIcon = CoeRefl.declaredMethod(cls, "setIcon", java.lang.Integer.TYPE)
        if (setIcon == null) {
            logInstallFailure("setIcon", NoSuchMethodException("${cls.name}#setIcon"))
        } else {
            runCatching {
                runtime.hookAfter("$prefix:setIcon", setIcon) { chain ->
                    if (!enabled()) return@hookAfter
                    val view = chain.thisObject as? View ?: return@hookAfter
                    val text = findOperateText(view) ?: return@hookAfter
                    CoeAppInfoButtonHook.setButtonClickTarget(text, view)
                    compactOriginalHierarchy(text)
                    CoeAppInfoButtonHook.updateTransformedButtonIcon(text)
                    compactTransformedHierarchy(text)
                    applyWifiLabelColor(text)
                }
            }.onFailure { logInstallFailure("setIcon", it) }
        }

        // ---- setEnabled(boolean)：只有「真的变了」才重新排一次 ----
        val setEnabled = CoeRefl.declaredMethod(cls, "setEnabled", java.lang.Boolean.TYPE)
        if (setEnabled == null) {
            logInstallFailure("setEnabled", NoSuchMethodException("${cls.name}#setEnabled"))
        } else {
            runCatching {
                runtime.hookGuarded(
                    "$prefix:setEnabled",
                    setEnabled,
                    before@ { chain ->
                        val view = chain.thisObject as? View ?: return@before false
                        if (!enabled()) return@before false
                        // 与 COE 一致：!Boolean.valueOf(view.isEnabled()).equals(args[0])
                        val changed = !java.lang.Boolean.valueOf(view.isEnabled).equals(chain.getArg(0))
                        val stack = enabledChangedStack.get()
                            ?: ArrayDeque<Boolean>().also { enabledChangedStack.set(it) }
                        stack.addLast(changed)
                        true
                    },
                    after@ { chain ->
                        val stack = enabledChangedStack.get()
                        val changed = if (stack != null && stack.isNotEmpty()) stack.removeLast() else false
                        if (stack != null && stack.isEmpty()) enabledChangedStack.remove()
                        if (!changed) return@after
                        val view = chain.thisObject as? View ?: return@after
                        scheduleTransform(view)
                    },
                )
            }.onFailure { logInstallFailure("setEnabled", it) }
        }
    }

    private fun hookInherited(
        name: String,
        cls: Class<*>,
        vararg params: Class<*>,
        block: (Method) -> Unit,
    ) {
        val method = inheritedMethod(cls, name, *params)
        if (method == null) {
            CoeLog.info(TAG, "install-$name: no declaring class in hierarchy of ${cls.name}")
            return
        }
        runCatching { block(method) }.onFailure { logInstallFailure(name, it) }
    }

    // ------------------------------------------------------------ 业务逻辑

    private fun applyWifiButton(view: View) {
        prepareHost(view)
        forceHostLayoutHeight(view)
        val text = findOperateText(view) ?: return
        CoeAppInfoButtonHook.setButtonClickTarget(text, view)
        compactOriginalHierarchy(text)
        CoeAppInfoButtonHook.updateTransformedButtonText(text, text.text)
        CoeAppInfoButtonHook.refreshTransformedButton(text)
        compactTransformedHierarchy(text)
        applyWifiLabelColor(text)
    }

    private fun scheduleTransform(view: View) {
        if (CoeStore.isTrue(view, FIELD_WIFI_TRANSFORM_SCHEDULED)) return
        CoeStore.put(view, FIELD_WIFI_TRANSFORM_SCHEDULED, true)
        view.post {
            CoeStore.put(view, FIELD_WIFI_TRANSFORM_SCHEDULED, false)
            runCatching { applyWifiButton(view) }
                .onFailure { CoeLog.error(TAG, "transform: deferred button transform failed", it) }
        }
    }

    private fun prepareHost(view: View) {
        clearHostDrawing(view)
        if (view.minimumHeight != 0) view.minimumHeight = 0
        clearPadding(view)
        if (view.stateListAnimator != null) view.stateListAnimator = null
        view.scaleX = 1f
        view.scaleY = 1f
        if (view is ViewGroup) {
            view.clipChildren = false
            view.clipToPadding = false
        }
        cancelHostAnimations(view)
    }

    private fun clearHostDrawing(view: View) {
        if (view.background != null) view.setBackground(null)
        if (view.foreground != null) view.setForeground(null)
    }

    private fun clearPadding(view: View) {
        if (view.paddingLeft == 0 && view.paddingTop == 0 &&
            view.paddingRight == 0 && view.paddingBottom == 0
        ) return
        view.setPadding(0, 0, 0, 0)
    }

    private fun cancelHostAnimations(view: View) {
        for (name in ANIMATOR_FIELDS) {
            try {
                val animator = CoeRefl.get(view, name) as? Animator ?: continue
                if (animator.isStarted) animator.cancel()
            } catch (_: Throwable) {
            }
        }
    }

    private fun setHostStateFieldsIdle(view: View) {
        try {
            CoeRefl.setInt(view, "mState", 0)
        } catch (_: Throwable) {
        }
        try {
            CoeRefl.setBoolean(view, "mNeedAutoStartDisAppear", false)
        } catch (_: Throwable) {
        }
        cancelHostAnimations(view)
    }

    private fun forceHostLayoutHeight(view: View) {
        val height = dp(view.context, HOST_HEIGHT_DP)
        val params = view.layoutParams ?: return
        if (params.height == height) return
        params.height = height
        view.layoutParams = params
    }

    private fun findOperateText(view: View): TextView? {
        val direct = try {
            CoeRefl.get(view, "e") as? TextView
        } catch (_: Throwable) {
            null
        }
        return direct ?: findFirstTextView(view)
    }

    private fun findFirstTextView(view: View): TextView? {
        if (view is TextView) return view
        if (view !is ViewGroup) return null
        for (i in 0 until view.childCount) {
            val found = findFirstTextView(view.getChildAt(i))
            if (found != null) return found
        }
        return null
    }

    /** jadx 没反编译出来，按 smali 还原：把原层级（自身 + 最多 3 层祖先）压到 86dp。 */
    private fun compactOriginalHierarchy(textView: TextView) {
        if (CoeStore.get(textView, FIELD_WRAPPER) != null) return
        val hostHeight = dp(textView.context, HOST_HEIGHT_DP)
        var current: View? = textView
        var depth = 0
        while (current != null && depth < 3) {
            if (current.minimumHeight != 0) current.minimumHeight = 0
            clearPadding(current)

            val params = current.layoutParams
            if (params != null) {
                var changed = false
                if (params.height > hostHeight || params.height == ViewGroup.LayoutParams.WRAP_CONTENT) {
                    params.height = hostHeight
                    changed = true
                }
                if (params is ViewGroup.MarginLayoutParams &&
                    (params.topMargin != 0 || params.bottomMargin != 0)
                ) {
                    params.topMargin = 0
                    params.bottomMargin = 0
                    changed = true
                }
                if (changed) current.layoutParams = params
            }

            current = current.parent as? View
            depth++
        }
    }

    private fun compactTransformedHierarchy(textView: TextView) {
        val wrapper = CoeStore.get(textView, FIELD_WRAPPER) as? LinearLayout ?: return
        val capsule = CoeStore.get(textView, FIELD_CAPSULE) as? FrameLayout
        val hostHeight = dp(textView.context, HOST_HEIGHT_DP)

        if (wrapper.minimumHeight != hostHeight) wrapper.minimumHeight = hostHeight
        clearPadding(wrapper)

        val wrapperParams = wrapper.layoutParams
        if (wrapperParams is ViewGroup.MarginLayoutParams &&
            (wrapperParams.topMargin != 0 || wrapperParams.bottomMargin != 0)
        ) {
            wrapperParams.topMargin = 0
            wrapperParams.bottomMargin = 0
            wrapper.layoutParams = wrapperParams
        }

        if (capsule != null) {
            val capsuleParams = capsule.layoutParams
            if (capsuleParams is ViewGroup.MarginLayoutParams) {
                if (capsuleParams.topMargin == 0 && capsuleParams.bottomMargin == 0) return
                capsuleParams.topMargin = 0
                capsuleParams.bottomMargin = 0
                capsule.layoutParams = capsuleParams
            }
        }
    }

    private fun applyWifiLabelColor(textView: TextView) {
        val label = CoeStore.get(textView, FIELD_LABEL) as? TextView ?: return
        label.setTextColor(createWifiLabelTextColor(label.context))
    }

    private fun createWifiLabelTextColor(context: Context): ColorStateList {
        val night = isNightMode(context)
        val enabledName = if (night) "Indigo_700" else "Teal_700"
        val enabledFallback = if (night) -1 else -14935265
        val disabledFallback = if (night) -7106663 else -8817538
        return ColorStateList(
            arrayOf(intArrayOf(-android.R.attr.state_enabled), IntArray(0)),
            intArrayOf(
                CoeAppInfoButtonHook.systemColor(context, "Purple_700", disabledFallback),
                CoeAppInfoButtonHook.systemColor(context, enabledName, enabledFallback),
            ),
        )
    }
}
