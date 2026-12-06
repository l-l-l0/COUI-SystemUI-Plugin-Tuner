package com.panl.hook.plugin.tuner.coe

import android.animation.ValueAnimator
import android.content.Context
import android.content.res.ColorStateList
import android.graphics.Typeface
import android.graphics.drawable.ColorDrawable
import android.graphics.drawable.Drawable
import android.graphics.drawable.GradientDrawable
import android.graphics.drawable.RippleDrawable
import android.util.TypedValue
import android.view.Gravity
import android.view.MotionEvent
import android.view.View
import android.view.ViewGroup
import android.widget.FrameLayout
import android.widget.ImageView
import android.widget.LinearLayout
import android.widget.TextView
import android.view.animation.DecelerateInterpolator
import com.panl.hook.plugin.tuner.amalor.NativeRuntime

/**
 * 移植自 COE `one.dot.couiexpressive.hooks.widget.AppInfoButtonHook`
 * （WifiButtonHook 继承它，所以这里的逻辑也被 CoeWifiButtonHook 复用）。
 *
 * 原始行为：把 COUIButton（com.coui.appcompat / com.oplus.appcompat 两个候选类）
 * 在「有文字 + 有 compound icon」时替换成一整套胶囊（FrameLayout 圆角 + ImageView 图标 + 外挂 TextView 标签）。
 *
 * 开关：cr.G -> ho.o0("enable_button_hook", true)
 *   真实键名 "widget.enable_button_hook"，别名 "enable_button_hook"，默认 true。
 * COE 在 handleLoadPackage 里读开关决定是否安装；这里改成无条件安装、回调里运行时判断。
 */
internal object CoeAppInfoButtonHook {

    private const val TAG = "AppInfoButtonHook"

    private const val KEY = "widget.enable_button_hook"
    private const val KEY_ALIAS = "enable_button_hook"
    private const val KEY_DEFAULT = true

    /** COE 的 HookEntry 只在系统设置相关进程里装它。 */
    val PACKAGES = listOf(
        "com.android.settings",
        "com.oplus.wirelesssettings",
        "com.oplus.notificationmanager",
    )

    private val TARGET_CLASSES = listOf(
        "com.coui.appcompat.button.COUIButton",
        "com.oplus.appcompat.button.COUIButton",
    )

    // ---- j92 状态表字段名（保持与 COE 一致，WifiButtonHook 也按这些名字读） ----
    internal const val FIELD_BG = "expressive_button_bg"
    internal const val FIELD_CAPSULE = "expressive_button_capsule"
    internal const val FIELD_CLICK_TARGET = "expressive_button_click_target"
    internal const val FIELD_CURRENT_RADIUS = "expressive_button_current_radius"
    internal const val FIELD_ICON = "expressive_button_icon"
    internal const val FIELD_INTERNAL_TEXT = "expressive_button_internal_text"
    internal const val FIELD_LABEL = "expressive_button_label"
    internal const val FIELD_LABEL_TEXT = "expressive_button_label_text"
    internal const val FIELD_PENDING_LABEL_TEXT = "expressive_button_pending_label_text"
    internal const val FIELD_RADIUS_ANIMATOR = "expressive_button_radius_animator"
    internal const val FIELD_RIPPLE_MASK = "expressive_button_ripple_mask"
    internal const val FIELD_TRANSFORM_FAILED = "expressive_button_transform_failed"
    internal const val FIELD_WRAPPED = "expressive_button_wrapped"
    internal const val FIELD_WRAPPER = "expressive_button_wrapper"
    internal const val FIELD_WRAPPING = "expressive_button_wrapping"

    // ---------------------------------------------------------------- install

    @JvmStatic
    fun install(loader: ClassLoader) {
        val runtime = NativeRuntime(loader)
        runtime.installAlways("coe:app-info-button") {
            val targets = TARGET_CLASSES.mapNotNull { CoeRefl.findClass(loader, it) }.distinct()
            if (targets.isEmpty()) {
                CoeLog.info(TAG, "install: no COUIButton candidate found")
                return@installAlways
            }
            targets.forEach { hookButtonClass(runtime, it) }
        }
    }

    internal fun enabled(): Boolean = coeBool(KEY, KEY_ALIAS, KEY_DEFAULT)

    private fun hookButtonClass(runtime: NativeRuntime, cls: Class<*>) {
        val prefix = "coe:app-info-button:${cls.name}"

        // e92.a(cls, hooker)：所有 declared 构造器，after 里 post 一个 ensureTransformed
        runCatching {
            CoeRefl.declaredConstructors(cls).forEachIndexed { index, ctor ->
                runtime.hookAfter("$prefix:ctor:$index", ctor) { chain ->
                    if (!enabled()) return@hookAfter
                    val textView = chain.thisObject as? TextView ?: return@hookAfter
                    textView.post {
                        runCatching { ensureTransformed(textView) }
                            .onFailure { CoeLog.error(TAG, "transform", it) }
                    }
                }
            }
        }.onFailure { CoeLog.error(TAG, "install-constructors failed", it) }

        // onLayout(boolean,int,int,int,int)
        val onLayout = CoeRefl.declaredMethod(
            cls, "onLayout",
            java.lang.Boolean.TYPE, java.lang.Integer.TYPE, java.lang.Integer.TYPE,
            java.lang.Integer.TYPE, java.lang.Integer.TYPE,
        )
        if (onLayout == null) {
            CoeLog.error(TAG, "install-onLayout failed", NoSuchMethodException("${cls.name}#onLayout"))
        } else {
            runCatching {
                runtime.hookAfter("$prefix:onLayout", onLayout) { chain ->
                    if (!enabled()) return@hookAfter
                    val textView = chain.thisObject as? TextView ?: return@hookAfter
                    ensureTransformed(textView)
                    if (CoeStore.isTrue(textView, FIELD_WRAPPED)) applyButtonShape(textView)
                }
            }.onFailure { CoeLog.error(TAG, "install-onLayout failed", it) }
        }

        // onMeasure(int,int)
        val onMeasure = CoeRefl.declaredMethod(cls, "onMeasure", java.lang.Integer.TYPE, java.lang.Integer.TYPE)
        if (onMeasure == null) {
            CoeLog.error(TAG, "install-onMeasure failed", NoSuchMethodException("${cls.name}#onMeasure"))
        } else {
            runCatching {
                runtime.hookAfter("$prefix:onMeasure", onMeasure) { chain ->
                    if (!enabled()) return@hookAfter
                    val textView = chain.thisObject as? TextView ?: return@hookAfter
                    ensureTransformed(textView)
                }
            }.onFailure { CoeLog.error(TAG, "install-onMeasure failed", it) }
        }

        // onTouchEvent(MotionEvent)
        val onTouchEvent = CoeRefl.declaredMethod(cls, "onTouchEvent", MotionEvent::class.java)
        if (onTouchEvent == null) {
            CoeLog.error(TAG, "install-onTouchEvent failed", NoSuchMethodException("${cls.name}#onTouchEvent"))
        } else {
            runCatching {
                runtime.hookGuarded(
                    "$prefix:onTouchEvent",
                    onTouchEvent,
                    before@ { chain ->
                        if (!enabled()) return@before false
                        val textView = chain.thisObject as? TextView ?: return@before false
                        // COE 的 after 无条件执行，所以这里必须返回 true 让 after 跑起来
                        if (CoeStore.isTrue(textView, FIELD_WRAPPED)) {
                            val event = chain.getArg(0) as? MotionEvent
                            if (event != null) syncButtonTouchToCapsule(textView, event)
                            disableCouiEffects(textView)
                        }
                        true
                    },
                    after@ { chain ->
                        val textView = chain.thisObject as? TextView ?: return@after
                        if (!CoeStore.isTrue(textView, FIELD_WRAPPED)) return@after
                        textView.scaleX = 1f
                        textView.scaleY = 1f
                        (CoeStore.get(textView, FIELD_CAPSULE) as? View)?.let {
                            it.scaleX = 1f
                            it.scaleY = 1f
                        }
                    },
                )
            }.onFailure { CoeLog.error(TAG, "install-onTouchEvent failed", it) }
        }

        // setEnabled(boolean)
        val setEnabled = CoeRefl.declaredMethod(cls, "setEnabled", java.lang.Boolean.TYPE)
        if (setEnabled == null) {
            CoeLog.error(TAG, "install-setEnabled failed", NoSuchMethodException("${cls.name}#setEnabled"))
        } else {
            runCatching {
                runtime.hookAfter("$prefix:setEnabled", setEnabled) { chain ->
                    if (!enabled()) return@hookAfter
                    val textView = chain.thisObject as? TextView ?: return@hookAfter
                    if (CoeStore.isTrue(textView, FIELD_WRAPPED)) applyButtonShape(textView)
                }
            }.onFailure { CoeLog.error(TAG, "install-setEnabled failed", it) }
        }

        // setText(CharSequence, TextView.BufferType)
        val setText = CoeRefl.declaredMethod(cls, "setText", CharSequence::class.java, TextView.BufferType::class.java)
        if (setText == null) {
            CoeLog.error(TAG, "install-setText failed", NoSuchMethodException("${cls.name}#setText"))
        } else {
            runCatching {
                runtime.hookGuarded(
                    "$prefix:setText",
                    setText,
                    before@ { chain ->
                        if (!enabled()) return@before false
                        val textView = chain.thisObject as? TextView ?: return@before false
                        // COE 的 after 无条件执行，所以这里必须返回 true 让 after 跑起来
                        if (CoeStore.isTrue(textView, FIELD_INTERNAL_TEXT)) return@before true
                        if (!CoeStore.isTrue(textView, FIELD_WRAPPED)) return@before true
                        val text = chain.getArg(0) as? CharSequence
                        if (text.isNullOrEmpty()) return@before true
                        CoeStore.put(textView, FIELD_PENDING_LABEL_TEXT, text)
                        chain.param.args[0] = ""
                        true
                    },
                    after@ { chain ->
                        val textView = chain.thisObject as? TextView ?: return@after
                        if (!CoeStore.isTrue(textView, FIELD_WRAPPED)) {
                            textView.post {
                                runCatching { ensureTransformed(textView) }
                                    .onFailure { CoeLog.error(TAG, "transform", it) }
                            }
                        }
                        val pending = CoeStore.get(textView, FIELD_PENDING_LABEL_TEXT) as? CharSequence
                        if (pending.isNullOrEmpty()) return@after
                        updateExternalLabel(textView, pending)
                        CoeStore.remove(textView, FIELD_PENDING_LABEL_TEXT)
                    },
                )
            }.onFailure { CoeLog.error(TAG, "install-setText failed", it) }
        }
    }

    // ------------------------------------------------------------ 公共 API

    internal fun ensureTransformed(textView: TextView) {
        if (CoeStore.isTrue(textView, FIELD_TRANSFORM_FAILED)) return
        if (!shouldTransform(textView)) return
        val parent = textView.parent as? ViewGroup ?: return
        val index = parent.indexOfChild(textView)
        if (index < 0) return
        val text = textView.text ?: return
        val visibility = textView.visibility
        val enabled = textView.isEnabled
        val icon = extractIcon(textView) ?: return

        CoeStore.put(textView, FIELD_WRAPPING, true)
        try {
            loosenParentClipping(textView)
            val layoutParams = textView.layoutParams
            parent.removeView(textView)

            val wrapper = LinearLayout(textView.context)
            wrapper.orientation = LinearLayout.VERTICAL
            wrapper.gravity = Gravity.CENTER
            wrapper.clipChildren = false
            wrapper.clipToPadding = false
            wrapper.minimumHeight = dp(wrapper.context, 82f)
            wrapper.visibility = visibility
            wrapper.isEnabled = enabled
            wrapper.isClickable = enabled
            wrapper.isFocusable = false
            wrapper.setOnClickListener {
                if (textView.isEnabled) performButtonClick(textView)
            }
            wrapper.setOnLongClickListener {
                textView.isEnabled && performButtonLongClick(textView)
            }
            wrapper.layoutParams = layoutParams

            val capsule = FrameLayout(textView.context)
            capsule.clipChildren = false
            capsule.clipToPadding = false
            capsule.isEnabled = enabled
            capsule.isClickable = enabled
            capsule.isFocusable = false
            val capsuleWidth = dp(textView.context, 68f)
            val capsuleHeight = dp(textView.context, 52f)
            capsule.layoutParams = LinearLayout.LayoutParams(capsuleWidth, capsuleHeight).apply {
                gravity = Gravity.CENTER_HORIZONTAL
            }

            textView.layoutParams = FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT,
                Gravity.CENTER,
            )

            val iconView = ImageView(textView.context)
            iconView.setImageDrawable(icon)
            iconView.imageTintList = iconTintFor(textView, icon)
            iconView.isEnabled = enabled
            iconView.scaleType = ImageView.ScaleType.CENTER
            iconView.importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO
            val iconSize = dp(textView.context, 28f)
            iconView.layoutParams = FrameLayout.LayoutParams(iconSize, iconSize, Gravity.CENTER)

            val label = createLabel(textView, text)
            label.layoutParams = LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.WRAP_CONTENT,
            ).apply {
                topMargin = dp(textView.context, 7f)
                gravity = Gravity.CENTER_HORIZONTAL
            }

            capsule.addView(textView)
            capsule.addView(iconView)
            wrapper.addView(capsule)
            wrapper.addView(label)
            installPressTouch(capsule, capsule, textView)
            installPressTouch(wrapper, capsule, textView)
            parent.addView(wrapper, index)

            CoeStore.put(textView, FIELD_WRAPPED, true)
            CoeStore.put(textView, FIELD_WRAPPER, wrapper)
            CoeStore.put(textView, FIELD_CAPSULE, capsule)
            CoeStore.put(textView, FIELD_ICON, iconView)
            CoeStore.put(textView, FIELD_LABEL, label)
            CoeStore.put(textView, FIELD_LABEL_TEXT, text)
            CoeStore.put(capsule, FIELD_CURRENT_RADIUS, normalRadius(capsule))

            applyButtonShape(textView)
            hideInternalText(textView, text)
        } catch (t: Throwable) {
            CoeStore.put(textView, FIELD_TRANSFORM_FAILED, true)
            CoeLog.error(
                TAG,
                "transform class=${textView.javaClass.name} text=${textView.text}",
                t,
            )
        } finally {
            CoeStore.put(textView, FIELD_WRAPPING, false)
        }
    }

    internal fun applyButtonShape(textView: TextView) {
        val context = textView.context
        disableCouiEffects(textView)
        textView.minWidth = 0
        textView.minimumWidth = 0
        textView.minHeight = 0
        textView.minimumHeight = 0
        textView.gravity = Gravity.CENTER
        textView.setPadding(0, 0, 0, 0)
        textView.compoundDrawablePadding = 0
        textView.setTextColor(0)
        textView.setCompoundDrawables(null, null, null, null)
        textView.setCompoundDrawablesRelative(null, null, null, null)
        textView.alpha = 0f
        textView.isClickable = false
        textView.isLongClickable = false
        textView.isFocusable = false

        val capsule = CoeStore.get(textView, FIELD_CAPSULE) as? FrameLayout
        if (capsule != null) {
            applyCapsuleVisual(capsule, textView.isEnabled)
            capsule.scaleX = 1f
            capsule.scaleY = 1f
        }
        val iconView = CoeStore.get(textView, FIELD_ICON) as? ImageView
        if (iconView != null) {
            iconView.imageTintList = iconTintFor(textView, iconView.drawable)
        }
        syncWrapperState(textView, textView.isEnabled)
        textView.invalidate()
    }

    internal fun refreshTransformedButton(textView: TextView) {
        if (CoeStore.isTrue(textView, FIELD_WRAPPED)) applyButtonShape(textView)
        else ensureTransformed(textView)
    }

    internal fun setButtonClickTarget(textView: TextView, target: View?) {
        if (target == null) CoeStore.remove(textView, FIELD_CLICK_TARGET)
        else CoeStore.put(textView, FIELD_CLICK_TARGET, target)
    }

    internal fun updateTransformedButtonIcon(textView: TextView) {
        val iconView = CoeStore.get(textView, FIELD_ICON) as? ImageView
        if (iconView == null) {
            ensureTransformed(textView)
            return
        }
        val icon = extractIcon(textView) ?: return
        iconView.setImageDrawable(icon)
        applyButtonShape(textView)
    }

    internal fun updateTransformedButtonText(textView: TextView, text: CharSequence?) {
        if (!CoeStore.isTrue(textView, FIELD_WRAPPED)) {
            ensureTransformed(textView)
        } else {
            if (text.isNullOrEmpty()) return
            hideInternalText(textView, text)
        }
    }

    internal fun updateExternalLabel(textView: TextView, text: CharSequence?) {
        val label = CoeStore.get(textView, FIELD_LABEL) as? TextView ?: return
        if (text.isNullOrEmpty()) return
        label.text = text
        textView.contentDescription = text
        CoeStore.put(textView, FIELD_LABEL_TEXT, text)
    }

    internal fun syncButtonTouchToCapsule(textView: TextView, event: MotionEvent) {
        val capsule = CoeStore.get(textView, FIELD_CAPSULE) as? FrameLayout ?: return
        if (!textView.isEnabled || !capsule.isEnabled) return

        val x = event.x.coerceIn(0f, capsule.width.toFloat())
        val y = event.y.coerceIn(0f, capsule.height.toFloat())
        capsule.drawableHotspotChanged(x, y)
        capsule.foreground?.setHotspot(x, y)

        when (event.actionMasked) {
            MotionEvent.ACTION_DOWN -> {
                capsule.isPressed = true
                animateCapsuleRadius(capsule, true)
            }
            MotionEvent.ACTION_UP -> {
                capsule.isPressed = false
                animateCapsuleRadius(capsule, false)
            }
            MotionEvent.ACTION_MOVE -> {
                val outside = event.x < 0f || event.x > textView.width ||
                    event.y < 0f || event.y > textView.height
                if (outside && capsule.isPressed) {
                    capsule.isPressed = false
                    animateCapsuleRadius(capsule, false)
                }
            }
            MotionEvent.ACTION_CANCEL -> {
                capsule.isPressed = false
                animateCapsuleRadius(capsule, false)
            }
        }
    }

    /** COE 的 disableCouiEffects：全部走反射，失败静默。 */
    internal fun disableCouiEffects(textView: TextView) {
        try {
            CoeRefl.invoke(textView, "setAnimEnable", false)
        } catch (_: Throwable) {
            runCatching { CoeRefl.setBoolean(textView, "mAnimEnable", false) }
        }
        try {
            CoeRefl.invoke(textView, "setScaleEnable", false)
        } catch (_: Throwable) {
        }
        try {
            CoeRefl.setBoolean(textView, "mScaleEnable", false)
        } catch (_: Throwable) {
        }
        for (name in arrayOf("mMaskDrawable", "mStrokeDrawable", "mRippleBackgroundDrawable")) {
            try {
                val drawable = CoeRefl.get(textView, name) ?: throw NullPointerException(name)
                CoeRefl.invoke(drawable, "setDrawableEnabled", false)
            } catch (_: Throwable) {
            }
        }
        try {
            val stateEffect = CoeRefl.get(textView, "mStateEffectBackground")
                ?: throw NullPointerException("mStateEffectBackground")
            CoeRefl.invoke(stateEffect, "setTouched", false)
            CoeRefl.invoke(stateEffect, "setViewBackground", ColorDrawable(0))
        } catch (_: Throwable) {
            textView.setBackground(ColorDrawable(0))
        }
        textView.stateListAnimator = null
        textView.scaleX = 1f
        textView.scaleY = 1f
    }

    // ------------------------------------------------------------ 内部实现

    private fun shouldTransform(textView: TextView): Boolean {
        if (CoeStore.isTrue(textView, FIELD_WRAPPED)) return false
        if (CoeStore.isTrue(textView, FIELD_WRAPPING)) return false
        if (textView.visibility != View.VISIBLE) return false
        val trimmed = textView.text?.toString()?.trim() ?: return false
        if (trimmed.isEmpty()) return false
        return hasCompoundIcon(textView)
    }

    private fun hasCompoundIcon(textView: TextView): Boolean {
        if (textView.compoundDrawables.any { it != null }) return true
        return textView.compoundDrawablesRelative.any { it != null }
    }

    private fun extractIcon(textView: TextView): Drawable? {
        val drawable = textView.compoundDrawablesRelative.firstOrNull { it != null }
            ?: textView.compoundDrawables.firstOrNull { it != null }
            ?: return null
        if (drawable.bounds.isEmpty) {
            drawable.setBounds(0, 0, drawable.intrinsicWidth, drawable.intrinsicHeight)
        }
        return drawable
    }

    private fun loosenParentClipping(view: View) {
        var parent = view.parent
        var depth = 0
        while (parent is ViewGroup && depth < 3) {
            parent.clipChildren = false
            parent.clipToPadding = false
            parent = parent.parent
            depth++
        }
    }

    private fun hideInternalText(textView: TextView, text: CharSequence) {
        CoeStore.put(textView, FIELD_INTERNAL_TEXT, true)
        try {
            textView.setText("", TextView.BufferType.NORMAL)
            CoeStore.put(textView, FIELD_INTERNAL_TEXT, false)
            updateExternalLabel(textView, text)
        } catch (t: Throwable) {
            CoeStore.put(textView, FIELD_INTERNAL_TEXT, false)
            throw t
        }
    }

    private fun installPressTouch(view: View, capsule: FrameLayout, textView: TextView) {
        view.setOnTouchListener { _, event -> onPressTouch(view, capsule, textView, event) }
    }

    private fun onPressTouch(
        view: View,
        capsule: FrameLayout,
        textView: TextView,
        event: MotionEvent,
    ): Boolean {
        if (!view.isEnabled || !capsule.isEnabled || !textView.isEnabled) return false

        var x = event.x
        var y = event.y
        if (view !== capsule) {
            x -= capsule.left
            y -= capsule.top
        }
        val hx = x.coerceIn(0f, capsule.width.toFloat())
        val hy = y.coerceIn(0f, capsule.height.toFloat())
        capsule.drawableHotspotChanged(hx, hy)
        capsule.foreground?.setHotspot(hx, hy)

        when (event.actionMasked) {
            MotionEvent.ACTION_DOWN -> {
                capsule.isPressed = true
                animateCapsuleRadius(capsule, true)
            }
            MotionEvent.ACTION_UP -> {
                capsule.isPressed = false
                animateCapsuleRadius(capsule, false)
                if (view.isShown) performButtonClick(textView)
            }
            MotionEvent.ACTION_CANCEL -> {
                capsule.isPressed = false
                animateCapsuleRadius(capsule, false)
            }
        }
        return true
    }

    private fun buttonClickTarget(textView: TextView): View =
        CoeStore.get(textView, FIELD_CLICK_TARGET) as? View ?: textView

    private fun performButtonClick(textView: TextView): Boolean {
        val target = buttonClickTarget(textView)
        return if (target.isEnabled) target.performClick() else false
    }

    private fun performButtonLongClick(textView: TextView): Boolean {
        val target = buttonClickTarget(textView)
        return if (target.isEnabled) target.performLongClick() else false
    }

    private fun animateCapsuleRadius(capsule: FrameLayout, pressed: Boolean) {
        val target = if (pressed) pressedRadius(capsule.context) else normalRadius(capsule)
        val current = (CoeStore.get(capsule, FIELD_CURRENT_RADIUS) as? Float) ?: normalRadius(capsule)
        if (current == target) return

        (CoeStore.get(capsule, FIELD_RADIUS_ANIMATOR) as? ValueAnimator)?.cancel()

        val animator = ValueAnimator.ofFloat(current, target)
        animator.duration = if (pressed) 120L else 180L
        animator.interpolator = DecelerateInterpolator()
        animator.addUpdateListener { anim ->
            val value = anim.animatedValue as? Float ?: return@addUpdateListener
            CoeStore.put(capsule, FIELD_CURRENT_RADIUS, value)
            (CoeStore.get(capsule, FIELD_BG) as? GradientDrawable)?.cornerRadius = value
            (CoeStore.get(capsule, FIELD_RIPPLE_MASK) as? GradientDrawable)?.cornerRadius = value
        }
        CoeStore.put(capsule, FIELD_RADIUS_ANIMATOR, animator)
        animator.start()
    }

    private fun applyCapsuleVisual(capsule: FrameLayout, enabled: Boolean) {
        val context = capsule.context
        val radius = (CoeStore.get(capsule, FIELD_CURRENT_RADIUS) as? Float) ?: normalRadius(capsule)
        val containerColor = if (enabled) getDynamicContainerColor(context) else getDisabledContainerColor(context)

        val background = CoeStore.get(capsule, FIELD_BG) as? GradientDrawable ?: createShape(containerColor, radius).also {
            CoeStore.put(capsule, FIELD_BG, it)
            capsule.setBackground(it)
        }
        background.setColor(containerColor)
        background.cornerRadius = radius

        val rippleMask = CoeStore.get(capsule, FIELD_RIPPLE_MASK) as? GradientDrawable ?: createShape(-1, radius).also {
            CoeStore.put(capsule, FIELD_RIPPLE_MASK, it)
        }
        rippleMask.cornerRadius = radius

        if (capsule.foreground !is RippleDrawable) {
            capsule.setForeground(createRippleForeground(context, rippleMask))
        }
        capsule.isEnabled = enabled
    }

    private fun syncWrapperState(textView: TextView, enabled: Boolean) {
        val wrapper = CoeStore.get(textView, FIELD_WRAPPER) as? View
        val capsule = CoeStore.get(textView, FIELD_CAPSULE) as? FrameLayout
        val label = CoeStore.get(textView, FIELD_LABEL) as? TextView
        val iconView = CoeStore.get(textView, FIELD_ICON) as? ImageView

        if (wrapper != null) {
            wrapper.isEnabled = enabled
            wrapper.isClickable = enabled
        }
        if (capsule != null) capsule.isEnabled = enabled
        if (iconView != null) iconView.isEnabled = enabled
        if (label != null) label.isEnabled = enabled

        if (!enabled) {
            if (wrapper != null) wrapper.isPressed = false
            if (capsule != null) {
                capsule.isPressed = false
                animateCapsuleRadius(capsule, false)
            }
        }

        wrapper?.refreshDrawableState()
        capsule?.refreshDrawableState()
        label?.refreshDrawableState()
        iconView?.refreshDrawableState()
    }

    private fun createShape(color: Int, radius: Float): GradientDrawable {
        val shape = GradientDrawable()
        shape.shape = GradientDrawable.RECTANGLE
        shape.setColor(color)
        shape.cornerRadius = radius
        return shape
    }

    private fun createRippleForeground(context: Context, mask: GradientDrawable): RippleDrawable {
        val color = if (isNightMode(context)) 872415231 else 603979776
        return RippleDrawable(ColorStateList.valueOf(color), null, mask)
    }


    private class IconStats(val distinct: Int, val dominant: Int?)

    /** 把图标渲染成 32x32 小位图，统计不透明颜色的种类与主色。 */
    private fun iconStats(icon: Drawable): IconStats? = try {
        val size = 32
        val bitmap = android.graphics.Bitmap.createBitmap(size, size, android.graphics.Bitmap.Config.ARGB_8888)
        val canvas = android.graphics.Canvas(bitmap)
        val old = icon.bounds
        icon.setBounds(0, 0, size, size)
        icon.draw(canvas)
        icon.bounds = old
        val pixels = IntArray(size * size)
        bitmap.getPixels(pixels, 0, size, 0, 0, size, size)
        bitmap.recycle()
        val histogram = HashMap<Int, Int>()
        for (p in pixels) {
            if ((p ushr 24) >= 128) {
                val rgb = p and 0x00FFFFFF
                histogram[rgb] = (histogram[rgb] ?: 0) + 1
            }
        }
        val dominant = histogram.maxByOrNull { it.value }?.key
        IconStats(histogram.size, dominant)
    } catch (_: Throwable) {
        null
    }

    private fun colorDistance(a: Int, b: Int): Int =
        kotlin.math.abs(android.graphics.Color.red(a) - android.graphics.Color.red(b)) +
            kotlin.math.abs(android.graphics.Color.green(a) - android.graphics.Color.green(b)) +
            kotlin.math.abs(android.graphics.Color.blue(a) - android.graphics.Color.blue(b))

    /**
     * 胶囊图标的染色策略：
     * 1. 宿主 TextView 自己给 compound drawable 套了 tint → 直接沿用（Wi-Fi 详情那三个按钮就靠这个）
     * 2. 单色图标 → 套 COE 的主题色（单色化）
     * 3. 彩色图标 → 保持原样；但主色和胶囊底色太接近（白底白图标）时也套主题色，否则看不见
     */
    private fun iconTintFor(textView: TextView, icon: Drawable?): ColorStateList? {
        val hostTint = runCatching { textView.compoundDrawableTintList }.getOrNull()
        if (hostTint != null) return hostTint
        if (icon == null) return null
        val stats = iconStats(icon) ?: return createIconTint(textView.context)
        val container = getDynamicContainerColor(textView.context)
        val tinted = stats.distinct <= 3 ||
            (stats.dominant != null && colorDistance(stats.dominant, container) < 40)
        if (!loggedIconHosts.add(textView.javaClass.name)) {
            return if (tinted) createIconTint(textView.context) else null
        }
        CoeLog.info(
            TAG, "icon-tint",
            "host=${textView.javaClass.name} drawable=${icon.javaClass.name} " +
                "intrinsic=${icon.intrinsicWidth}x${icon.intrinsicHeight} " +
                "distinct=${stats.distinct} dominant=${stats.dominant?.let { Integer.toHexString(it) }} " +
                "container=${Integer.toHexString(container)} tint=$tinted " +
                "tintColor=${Integer.toHexString(contentColor(textView.context))}"
        )
        return if (tinted) createIconTint(textView.context) else null
    }

    private val loggedIconHosts: MutableSet<String> =
        java.util.Collections.synchronizedSet(HashSet())

    private fun createIconTint(context: Context): ColorStateList = ColorStateList(
        arrayOf(intArrayOf(-android.R.attr.state_enabled), IntArray(0)),
        intArrayOf(getDisabledContentColor(context), contentColor(context)),
    )

    private fun createLabel(source: TextView, text: CharSequence): TextView {
        val label = TextView(source.context)
        label.text = text
        label.gravity = Gravity.CENTER
        label.includeFontPadding = false
        label.maxLines = 1
        label.setSingleLine(true)
        label.textAlignment = View.TEXT_ALIGNMENT_CENTER
        label.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13f)
        label.setTypeface(Typeface.DEFAULT, Typeface.BOLD)
        label.typeface = Typeface.create(label.typeface, 500, false)
        label.setTextColor(getPrimaryTextColor(source.context))
        label.importantForAccessibility = View.IMPORTANT_FOR_ACCESSIBILITY_NO
        return label
    }

    private fun normalRadius(capsule: FrameLayout): Float {
        val height = capsule.height
        val resolved = if (height > 0) height else capsule.measuredHeight
        if (resolved > 0) return resolved / 2f
        return dp(capsule.context, 26f).toFloat()
    }

    private fun pressedRadius(context: Context): Float = dp(context, 14f).toFloat()

    // ------------------------------------------------------------ 颜色

    private fun getDisabledContainerColor(context: Context): Int {
        val name = if (isNightMode(context)) "car_green_900" else "car_body2_dark"
        val fallback = if (isNightMode(context)) -13815757 else -460036
        return systemColor(context, name, fallback)
    }

    private fun getDisabledContentColor(context: Context): Int {
        val name = if (isNightMode(context)) "Pink_800" else "Purple_800"
        val fallback = if (isNightMode(context)) -6907490 else -9539210
        return systemColor(context, name, fallback)
    }


    /**
     * 取主题属性里的颜色。
     * `resolveAttribute` 的 `typed.data` 只有在属性直接是颜色字面量时才是色值，
     * 指向颜色资源时它是 0（透明），必须走 `typed.resourceId` 再 getColor。
     */
    private fun resolveThemeColor(context: Context, attr: Int, fallback: Int): Int = try {
        val typed = TypedValue()
        if (!context.theme.resolveAttribute(attr, typed, true)) {
            fallback
        } else if (typed.type >= TypedValue.TYPE_FIRST_COLOR_INT &&
            typed.type <= TypedValue.TYPE_LAST_COLOR_INT
        ) {
            typed.data
        } else if (typed.resourceId != 0) {
            runCatching { context.getColor(typed.resourceId) }.getOrDefault(fallback)
        } else {
            fallback
        }
    } catch (_: Throwable) {
        fallback
    }

    private fun usableColor(color: Int): Boolean = android.graphics.Color.alpha(color) > 0

    private fun getDynamicContainerColor(context: Context): Int {
        val name = if (isNightMode(context)) "car_cyan_300" else "car_accent_light"
        val id = CoeRefl.androidColorRes(name, 0)
        if (id != 0) {
            val color = runCatching { context.getColor(id) }.getOrNull()
            if (color != null && usableColor(color)) return color
        }
        return resolveThemeColor(context, android.R.attr.colorAccent, 0xFFFFFFFF.toInt())
    }

    private fun getDynamicContentColor(context: Context): Int {
        val name = if (isNightMode(context)) "car_cyan_400" else "car_action1"
        val id = CoeRefl.androidColorRes(name, 0)
        if (id != 0) {
            val color = runCatching { context.getColor(id) }.getOrNull()
            if (color != null && usableColor(color)) return color
        }
        return resolveThemeColor(context, android.R.attr.textColorPrimary, 0)
    }

    /** 图标 / 文字用的前景色：必须不透明，且和胶囊底色有足够对比。 */
    private fun contentColor(context: Context): Int {
        val container = getDynamicContainerColor(context)
        val dynamic = getDynamicContentColor(context)
        if (usableColor(dynamic) && colorDistance(dynamic, container) >= 40) return dynamic
        val primary = getPrimaryTextColor(context)
        if (usableColor(primary) && colorDistance(primary, container) >= 40) return primary
        return if (isNightMode(context)) 0xFFFFFFFF.toInt() else 0xFF1B1B1F.toInt()
    }

    private fun getPrimaryTextColor(context: Context): Int = try {
        val attrs = context.obtainStyledAttributes(intArrayOf(android.R.attr.textColorPrimary))
        val color = attrs.getColor(0, -1)
        attrs.recycle()
        color
    } catch (_: Throwable) {
        -1
    }

    internal fun systemColor(context: Context, resName: String, fallback: Int): Int {
        val id = CoeRefl.androidColorRes(resName, 0)
        return runCatching { context.getColor(id) }.getOrDefault(fallback)
    }
}
