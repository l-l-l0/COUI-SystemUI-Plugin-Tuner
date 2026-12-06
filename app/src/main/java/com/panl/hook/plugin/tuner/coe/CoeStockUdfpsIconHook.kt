package com.panl.hook.plugin.tuner.coe

import android.animation.Animator
import android.animation.AnimatorListenerAdapter
import android.animation.ValueAnimator
import android.content.Context
import android.os.Handler
import android.os.Looper
import android.os.PowerManager
import android.view.SurfaceControl
import android.view.View
import android.view.WindowManager
import android.view.animation.LinearInterpolator
import android.widget.ImageView
import com.panl.hook.plugin.tuner.amalor.NativeRuntime
import java.lang.reflect.Executable

/**
 * COE「屏幕指纹样式」hook 的移植入口。
 *
 * 源实现：one.dot.couiexpressive.hooks.systemui.StockUdfpsIconHook（libxposed + R8 混淆）。
 * 这里改成老式 Xposed API：安装时机不看开关，钩子无条件挂上，是否生效由运行时
 * `CoeConfig` 里的 `enable_stock_udfps_icon` 判断（等价 COE 里 `if (!enabled) return`）。
 *
 * 开关键（COE 的 xq 键名带 `systemui.` 前缀，别名是不带前缀的原始名，两个都读）：
 *   systemui.enable_stock_udfps_icon / enable_stock_udfps_icon        bool  false
 *   systemui.enable_udfps_success_ripple / enable_udfps_success_ripple bool  true
 *   systemui.use_hdr_udfps_press_effect / use_hdr_udfps_press_effect   bool  false
 */
internal object CoeStockUdfpsIconHook {

    @JvmStatic
    fun install(loader: ClassLoader) {
        val runtime = NativeRuntime(loader)
        runCatching { CoeUdfpsIconHook(runtime).install() }
            .onFailure { runtime.error("install stock udfps icon hooks", it) }
    }
}

internal class CoeUdfpsIconHook(private val rt: NativeRuntime) {

    private val mainHandler = Handler(Looper.getMainLooper())
    private val glowLocation = IntArray(2)

    @Volatile private var aodDisplayUtilClass: Class<*>? = null
    @Volatile private var glowOverlay: CoeUdfpsGlowOverlay? = null
    @Volatile private var lastGlowContext: Context? = null
    @Volatile private var lastGlowGeometry: CoeGlowGeometry? = null
    @Volatile private var lastUiMech: Any? = null

    // ------------------------------------------------------------ 配置

    private fun enabled(): Boolean = configBool("enable_stock_udfps_icon", false)

    private fun useHdrPressEffect(): Boolean = configBool("use_hdr_udfps_press_effect", false)

    private fun successRippleEnabled(): Boolean = configBool("enable_udfps_success_ripple", true)

    /** COE 的主键是 `systemui.<name>`，别名是 `<name>`；先读主键，没有再读别名。 */
    private fun configBool(name: String, def: Boolean): Boolean {
        val primary = CoeConfig.raw("systemui.$name")
        return if (primary != null) {
            CoeConfig.bool("systemui.$name", def)
        } else {
            CoeConfig.bool(name, def)
        }
    }

    private fun log(message: String, error: Throwable? = null) = CoeUdfpsLog.log(message, error)

    // ------------------------------------------------------------ 安装

    fun install() {
        val loader = rt.loader
        val pressedIconClass = CoeUdfpsReflect.classOrNull(loader, CoeUdfpsConst.PRESSED_ICON_CLASS)
        val uiMechClass = CoeUdfpsReflect.classOrNull(loader, CoeUdfpsConst.UI_MECH_CLASS)
        aodDisplayUtilClass = CoeUdfpsReflect.classOrNull(loader, CoeUdfpsConst.AOD_DISPLAY_UTIL_CLASS)
        val authRippleController = CoeUdfpsReflect.classOrNull(loader, CoeUdfpsConst.AUTH_RIPPLE_CONTROLLER_CLASS)
        val authRippleView = CoeUdfpsReflect.classOrNull(loader, CoeUdfpsConst.AUTH_RIPPLE_VIEW_CLASS)
        val updateMonitorCallback = CoeUdfpsReflect.classOrNull(loader, CoeUdfpsConst.UPDATE_MONITOR_CALLBACK_CLASS)
        val oplusBiometricUnlock = CoeUdfpsReflect.classOrNull(loader, CoeUdfpsConst.OPLUS_BIOMETRIC_UNLOCK_CLASS)

        if (pressedIconClass == null || uiMechClass == null) {
            log(
                "unsupported SystemUI: pressedIcon=${pressedIconClass != null}, " +
                    "uiMech=${uiMechClass != null}",
            )
            return
        }

        if (authRippleController == null || authRippleView == null) {
            log(
                "stock auth ripple unavailable: controller=${authRippleController != null}, " +
                    "view=${authRippleView != null}",
            )
        } else {
            installAuthRippleHooks(authRippleController, authRippleView)
        }

        if (updateMonitorCallback != null) {
            installAuthenticationCallbacks(updateMonitorCallback)
        } else {
            log("authentication callback unavailable; success ripple disabled")
        }

        if (oplusBiometricUnlock != null) {
            installBiometricUnlockFallback(oplusBiometricUnlock)
        }

        installPart("suppress vendor fingerprint alpha spring") { hookUpdateFpIconAlpha(uiMechClass) }
        installPart("system palette configuration refresh") { hookConfigurationChanged() }
        installPart("pressed icon constructors") { hookPressedIconConstructors(pressedIconClass) }
        installPart("static press animation decision") {
            hookReturn(uiMechClass, "checkHasPressedAnimation", false)
        }
        installPart("pressed scale") { hookReturn(uiMechClass, "getScalePressedAnim", 1.0f) }
        installPart("direct fingerprint press state") { hookOnFpTouch(uiMechClass) }
        for (name in CoeUdfpsConst.STATE_REFRESH_METHODS) {
            installPart(name) { hookStateRefresh(uiMechClass, name) }
        }
        for (className in CoeUdfpsConst.ASYNC_VISUAL_RUNNABLE_CLASSES) {
            val cls = CoeUdfpsReflect.classOrNull(loader, className) ?: continue
            installPart("$className.run") { hookAsyncVisualRunnable(cls, className) }
        }

        log(
            "installed; press=${if (useHdrPressEffect()) "hdr" else "white dwell ripple"}, " +
                "vendor HBM/highlight control remains active",
        )
    }

    private fun installPart(name: String, action: () -> Unit) {
        runCatching { action() }.onFailure { log("$name install failed", it) }
    }

    private fun key(cls: Class<*>, member: Executable, kind: String): String {
        val signature = member.parameterTypes.joinToString(",") { it.name }
        return "coe-udfps:${cls.name}#${member.name}($signature):$kind"
    }

    // ------------------------------------------------------------ 各处钩子

    /** UiMech#updateFpIconAlpha：短路掉厂商自己的透明度动画，改为把图标 alpha 归一。 */
    private fun hookUpdateFpIconAlpha(cls: Class<*>) {
        for (method in cls.declaredMethods) {
            if (method.name != "updateFpIconAlpha") continue
            rt.hookBefore(key(cls, method, "alpha"), method) { chain ->
                if (!enabled()) return@hookBefore
                chain.setResult(0)
                val uiMech = chain.thisObject ?: return@hookBefore
                if (isScreenOffOrAod(uiMech)) return@hookBefore
                val icon = fingerprintIcon(uiMech) ?: return@hookBefore
                if (icon.alpha == 1f &&
                    icon.imageAlpha == 255 &&
                    CoeUdfpsTags.get(icon, CoeUdfpsConst.ALPHA_NORMALIZED_FIELD) == true
                ) {
                    return@hookBefore
                }
                runOnViewThread(icon) {
                    runCatching { normalizeLockscreenIconAlpha(icon) }
                        .onFailure { log("fingerprint alpha normalization failed", it) }
                }
            }
        }
    }

    /** Application#onConfigurationChanged：主题色 / 深浅色变了就强制刷新一次。 */
    private fun hookConfigurationChanged() {
        val application = CoeUdfpsReflect.classOrNull(rt.loader, "android.app.Application") ?: return
        for (method in application.declaredMethods) {
            if (method.name != "onConfigurationChanged") continue
            rt.hookAfter(key(application, method, "config"), method) { chain ->
                if (!enabled()) return@hookAfter
                val uiMech = lastUiMech ?: return@hookAfter
                runCatching { requestVisualState(uiMech, true) }
                    .onFailure { log("configuration changed callback failed", it) }
            }
        }
    }

    /** OnScreenFingerprintPressedIcon 的所有构造器：一建出来就把原生按下动画清掉。 */
    private fun hookPressedIconConstructors(cls: Class<*>) {
        for (constructor in cls.declaredConstructors) {
            rt.hookAfter(key(cls, constructor, "ctor"), constructor) { chain ->
                if (!enabled()) return@hookAfter
                val view = chain.thisObject as? ImageView ?: return@hookAfter
                runCatching { configurePressedIcon(view) }
                    .onFailure { log("pressed constructor callback failed", it) }
            }
        }
    }

    /** 让厂商方法直接返回固定值（checkHasPressedAnimation=false / getScalePressedAnim=1f）。 */
    private fun hookReturn(cls: Class<*>, name: String, value: Any) {
        for (method in cls.declaredMethods) {
            if (method.name != name) continue
            rt.hookBefore(key(cls, method, "ret"), method) { chain ->
                if (!enabled()) return@hookBefore
                chain.setResult(value)
            }
        }
    }

    /** UiMech#onFpTouch(boolean)：AOD 下按下的直通信号。 */
    private fun hookOnFpTouch(cls: Class<*>) {
        for (method in cls.declaredMethods) {
            if (method.name != "onFpTouch") continue
            rt.hookBefore(key(cls, method, "touch"), method) { chain ->
                if (!enabled()) return@hookBefore
                val pressed = chain.getArg(0) as? Boolean ?: return@hookBefore
                val uiMech = chain.thisObject ?: return@hookBefore
                runCatching { handleDirectPressState(uiMech, pressed) }
                    .onFailure { log("direct fingerprint press callback failed", it) }
            }
        }
    }

    /** UiMech 上一批状态方法跑完后合并刷新一次图标。 */
    private fun hookStateRefresh(cls: Class<*>, name: String) {
        for (method in cls.declaredMethods) {
            if (method.name != name) continue
            rt.hookAfter(key(cls, method, "refresh"), method) { chain ->
                if (!enabled()) return@hookAfter
                val uiMech = chain.thisObject ?: return@hookAfter
                runCatching { requestVisualState(uiMech, CoeUdfpsConst.FORCE_REFRESH_METHODS.contains(name)) }
                    .onFailure { log("$name callback failed", it) }
            }
        }
    }

    /** 异步刷图标的 Runnable：run() 之后补一次状态同步；AOD 退出那一帧换成自绘淡出。 */
    private fun hookAsyncVisualRunnable(cls: Class<*>, className: String) {
        for (method in cls.declaredMethods) {
            if (method.name != "run") continue
            rt.hookBefore(key(cls, method, "run-before"), method) { chain ->
                if (!enabled()) return@hookBefore
                if (className != CoeUdfpsConst.UI_MECH_GENERIC_RUNNABLE_CLASS) return@hookBefore
                val self = chain.thisObject ?: return@hookBefore
                val classId = runCatching { CoeUdfpsReflect.intField(self, "\$r8\$classId") }.getOrNull()
                    ?: return@hookBefore
                if (classId != CoeUdfpsConst.AOD_FADE_OUT_RUNNABLE_ID) return@hookBefore
                val uiMech = callbackUiMech(self) ?: return@hookBefore
                if (!isAodExitPending(uiMech)) return@hookBefore
                if (startCustomAodExit(uiMech)) chain.setResult(null)
            }
            rt.hookAfter(key(cls, method, "run-after"), method) { chain ->
                if (!enabled()) return@hookAfter
                val self = chain.thisObject ?: return@hookAfter
                val uiMech = callbackUiMech(self) ?: return@hookAfter
                runCatching { requestVisualState(uiMech, false) }
                    .onFailure { log("$className.run callback failed", it) }
            }
        }
    }

    /** 屏蔽原生解锁水波纹。 */
    private fun installAuthRippleHooks(controller: Class<*>, view: Class<*>) {
        installPart("suppress stock unlock ripple") { hookVoid(controller, "showUnlockedRipple") }
        installPart("suppress stock dynamic dwell ripple") { hookVoid(view, "startDwellRipple") }
    }

    private fun hookVoid(cls: Class<*>, name: String) {
        for (method in cls.declaredMethods) {
            if (method.name != name) continue
            rt.hookBefore(key(cls, method, "void"), method) { chain ->
                if (!enabled()) return@hookBefore
                chain.setResult(null)
            }
        }
    }

    /** 指纹认证回调：认证成功放成功光晕，失败 / 出错收掉按下光晕。 */
    private fun installAuthenticationCallbacks(cls: Class<*>) {
        installPart("fingerprint authenticated callback") {
            for (method in cls.declaredMethods) {
                if (method.name != "onBiometricAuthenticated") continue
                rt.hookBefore(key(cls, method, "auth"), method) { chain ->
                    if (!enabled()) return@hookBefore
                    if (!isFingerprintSource(chain.getArg(1))) return@hookBefore
                    if (!successRippleEnabled()) return@hookBefore
                    val self = chain.thisObject ?: return@hookBefore
                    val uiMech = callbackUiMech(self) ?: return@hookBefore
                    runCatching { showSuccessRipple(uiMech) }
                        .onFailure { log("fingerprint success ripple failed", it) }
                }
            }
        }
        for ((name, index) in listOf("onBiometricAuthFailed" to 0, "onBiometricError" to 2)) {
            installPart("$name dwell cleanup") {
                for (method in cls.declaredMethods) {
                    if (method.name != name) continue
                    rt.hookAfter(key(cls, method, "cleanup$index"), method) { chain ->
                        if (!enabled()) return@hookAfter
                        if (!isFingerprintSource(chain.getArg(index))) return@hookAfter
                        val self = chain.thisObject ?: return@hookAfter
                        val uiMech = callbackUiMech(self) ?: return@hookAfter
                        runCatching { stopPressGlow(uiMech) }
                            .onFailure { log("$name dwell cleanup failed", it) }
                    }
                }
            }
        }
    }

    /** OplusBiometricUnlockControllerExImpl：拿不到 UiMech 回调时的成功光晕兜底。 */
    private fun installBiometricUnlockFallback(cls: Class<*>) {
        installPart("OPlus biometric unlock success fallback") {
            for (method in cls.declaredMethods) {
                if (method.name != "onBiometricAuthenticated") continue
                rt.hookBefore(key(cls, method, "fallback"), method) { chain ->
                    if (!enabled()) return@hookBefore
                    if (!isFingerprintSource(chain.getArg(1))) return@hookBefore
                    if (!successRippleEnabled()) return@hookBefore
                    val uiMech = lastUiMech ?: return@hookBefore
                    runCatching { showSuccessRipple(uiMech) }
                        .onFailure { log("biometric unlock success fallback failed", it) }
                }
            }
        }
    }

    // ------------------------------------------------------------ 状态查询

    private fun booleanField(owner: Any, name: String): Boolean =
        runCatching { CoeUdfpsReflect.booleanField(owner, name) }.getOrDefault(false)

    private fun isScreenOffOrAod(uiMech: Any): Boolean =
        booleanField(uiMech, "onDozeState") ||
            booleanField(uiMech, "onDreamingStart") ||
            booleanField(uiMech, "screenTurnedOff")

    private fun isAodExitPending(uiMech: Any): Boolean {
        if (!isScreenOffOrAod(uiMech)) return false
        return runCatching { CoeUdfpsReflect.fieldValue(uiMech, "realHideRunnable") != null }.getOrDefault(false)
    }

    private fun isAodPressContext(uiMech: Any): Boolean {
        val context = fingerprintIcon(uiMech)?.context ?: pressedIcon(uiMech)?.context
        val interactive = context?.let {
            runCatching { it.getSystemService(PowerManager::class.java)?.isInteractive }.getOrNull()
        }
        return interactive?.not() ?: isScreenOffOrAod(uiMech)
    }

    private fun isDark(context: Context): Boolean =
        (context.resources.configuration.uiMode and 48) == 32

    private fun isFingerprintSource(value: Any?): Boolean =
        value?.toString()?.equals("FINGERPRINT", ignoreCase = true) == true

    private fun fingerprintIcon(uiMech: Any): ImageView? {
        (CoeUdfpsReflect.fieldValue(uiMech, "fpIcon") as? ImageView)?.let { return it }
        return runCatching { CoeUdfpsReflect.invoke(uiMech, "getFingerprintIcon") as? ImageView }.getOrNull()
    }

    private fun pressedIcon(uiMech: Any): ImageView? {
        (CoeUdfpsReflect.fieldValue(uiMech, "pressedIcon") as? ImageView)?.let { return it }
        return runCatching { CoeUdfpsReflect.invoke(uiMech, "getFingerprintPressedIcon") as? ImageView }.getOrNull()
    }

    private fun callbackUiMech(self: Any): Any? = CoeUdfpsReflect.fieldValue(self, "this\$0")

    private fun maxHdrHeadroom(view: View): Float {
        val ratio = runCatching { view.display?.highestHdrSdrRatio ?: 1f }.getOrDefault(1f)
        if (!ratio.isFinite() || ratio <= 1f) return CoeUdfpsConst.HDR_BUFFER_RATIO
        return if (ratio <= CoeUdfpsConst.HDR_BUFFER_RATIO) ratio else CoeUdfpsConst.HDR_BUFFER_RATIO
    }

    private fun resolveAodExitDuration(uiMech: Any): Long {
        val duration = runCatching {
            val utilsClass = CoeUdfpsReflect.classOrNull(
                uiMech.javaClass.classLoader,
                CoeUdfpsConst.FINGERPRINT_UTILS_CLASS,
            ) ?: throw IllegalStateException("KeyguardFingerprintUtils not found")
            val instance = CoeUdfpsReflect.staticFieldValue(utilsClass, "INSTANCE")
                ?: throw IllegalStateException("KeyguardFingerprintUtils.INSTANCE missing")
            (CoeUdfpsReflect.invoke(instance, "getFadeOutAnimTime") as Number).toLong()
        }.getOrDefault(CoeUdfpsConst.AOD_EXIT_FALLBACK_DURATION_MS)
        return coeUdfpsClampLong(
            duration,
            CoeUdfpsConst.AOD_EXIT_MIN_DURATION_MS,
            CoeUdfpsConst.AOD_EXIT_MAX_DURATION_MS,
        )
    }

    private fun runOnViewThread(view: View, block: () -> Unit) {
        val handler = view.handler
        if (handler == null || Looper.myLooper() != handler.looper) {
            view.post { block() }
        } else {
            block()
        }
    }

    // ------------------------------------------------------------ AOD 屏幕状态

    fun requestAodScreenState(view: View, state: Int) {
        val cls = aodDisplayUtilClass ?: return
        val instance = runCatching { CoeUdfpsReflect.invokeStatic(cls, "getInstance", view.context) }.getOrNull()
            ?: return
        runCatching { CoeUdfpsReflect.invoke(instance, "requestScreenState", view, state, true) }
            .onFailure { log("AOD screen state request failed", it) }
    }

    // ------------------------------------------------------------ 图标 / 按下图标

    private fun normalizeLockscreenIconAlpha(icon: ImageView) {
        val alreadyNormalized = icon.alpha == 1f
        if (!alreadyNormalized) icon.alpha = 1f
        if (icon.imageAlpha != 255) icon.imageAlpha = 255
        if (alreadyNormalized && CoeUdfpsTags.get(icon, CoeUdfpsConst.ALPHA_NORMALIZED_FIELD) == true) return
        runCatching { CoeUdfpsReflect.invoke(icon, "setBrightnessAlpha", 1f) }
        CoeUdfpsTags.put(icon, CoeUdfpsConst.ALPHA_NORMALIZED_FIELD, true)
    }

    private fun configureHdrLayout(icon: ImageView) {
        icon.post {
            runCatching {
                val params = icon.layoutParams as? WindowManager.LayoutParams ?: return@runCatching
                params.setColorMode(CoeUdfpsConst.MODE_SUCCESS)
                params.setDesiredHdrHeadroom(maxHdrHeadroom(icon))
                icon.context.getSystemService(WindowManager::class.java).updateViewLayout(icon, params)
            }.onFailure { log("HDR window configuration failed", it) }
        }
    }

    private fun prepareHdrWindow(icon: ImageView) {
        if (CoeUdfpsTags.get(icon, CoeUdfpsConst.HDR_ATTACH_FIELD) == true) return
        CoeUdfpsTags.put(icon, CoeUdfpsConst.HDR_ATTACH_FIELD, true)
        icon.addOnAttachStateChangeListener(object : View.OnAttachStateChangeListener {
            override fun onViewAttachedToWindow(view: View) {
                (view as? ImageView)?.let { configureHdrLayout(it) }
            }

            override fun onViewDetachedFromWindow(view: View) = Unit
        })
        if (icon.isAttachedToWindow) configureHdrLayout(icon)
    }

    private fun configurePressedIcon(icon: ImageView) {
        if (icon.animation != null) icon.clearAnimation()
        icon.animate().cancel()
        if (icon.scaleX != 1f) icon.scaleX = 1f
        if (icon.scaleY != 1f) icon.scaleY = 1f
        if (icon.imageTintList != null) icon.imageTintList = null
        if (icon.colorFilter != null) icon.clearColorFilter()
        if (icon.drawable != null) icon.setImageDrawable(null)
        if (!useHdrPressEffect()) {
            if (CoeUdfpsTags.get(icon, CoeUdfpsConst.AOD_PRESS_GLOW_STATE_FIELD) != null ||
                icon.background == null
            ) {
                return
            }
            icon.background = null
            return
        }
        if (icon.background !is CoePressedIlluminationDrawable) {
            icon.background = CoePressedIlluminationDrawable(icon.context)
        }
        prepareHdrWindow(icon)
    }

    private fun cancelCustomAodExit(icon: ImageView) {
        val animator = CoeUdfpsTags.get(icon, CoeUdfpsConst.AOD_EXIT_ANIMATOR_FIELD) as? ValueAnimator ?: return
        CoeUdfpsTags.put(icon, CoeUdfpsConst.AOD_EXIT_ANIMATOR_FIELD, null)
        animator.cancel()
    }

    /** AOD 退出时把厂商的整帧隐藏换成图标自绘淡出。 */
    private fun startCustomAodExit(uiMech: Any): Boolean {
        val icon = fingerprintIcon(uiMech) ?: return false
        val drawable = CoeUdfpsTags.get(icon, CoeUdfpsConst.FP_DRAWABLE_FIELD) as? CoeStockFingerprintDrawable
            ?: return false
        runOnViewThread(icon) {
            runCatching {
                cancelCustomAodExit(icon)
                if (icon.drawable !== drawable) icon.setImageDrawable(drawable)
                val animator = ValueAnimator.ofInt(drawable.getAlpha(), 0).apply {
                    duration = resolveAodExitDuration(uiMech)
                    interpolator = LinearInterpolator()
                    addUpdateListener { source -> drawable.setAlpha(source.animatedValue as Int) }
                    addListener(object : AnimatorListenerAdapter() {
                        override fun onAnimationEnd(animation: Animator) {
                            if (CoeUdfpsTags.get(icon, CoeUdfpsConst.AOD_EXIT_ANIMATOR_FIELD) === animation) {
                                CoeUdfpsTags.put(icon, CoeUdfpsConst.AOD_EXIT_ANIMATOR_FIELD, null)
                            }
                        }
                    })
                }
                CoeUdfpsTags.put(icon, CoeUdfpsConst.AOD_EXIT_ANIMATOR_FIELD, animator)
                animator.start()
            }.onFailure { log("custom AOD fingerprint exit failed", it) }
        }
        return true
    }

    // ------------------------------------------------------------ 状态同步

    /** 合并同一帧内的多次刷新请求；force 时顺带重新取主题色。 */
    private fun requestVisualState(uiMech: Any, force: Boolean) {
        val scheduled = synchronized(uiMech) {
            if (force) CoeUdfpsTags.put(uiMech, CoeUdfpsConst.VISUAL_REFRESH_FORCE_FIELD, true)
            if (CoeUdfpsTags.get(uiMech, CoeUdfpsConst.VISUAL_REFRESH_PENDING_FIELD) == true) {
                false
            } else {
                CoeUdfpsTags.put(uiMech, CoeUdfpsConst.VISUAL_REFRESH_PENDING_FIELD, true)
                true
            }
        }
        if (!scheduled) return
        val apply = Runnable {
            val forced = synchronized(uiMech) {
                val value = CoeUdfpsTags.get(uiMech, CoeUdfpsConst.VISUAL_REFRESH_FORCE_FIELD) == true
                CoeUdfpsTags.put(uiMech, CoeUdfpsConst.VISUAL_REFRESH_PENDING_FIELD, false)
                CoeUdfpsTags.put(uiMech, CoeUdfpsConst.VISUAL_REFRESH_FORCE_FIELD, false)
                value
            }
            runCatching { applyVisualState(uiMech, forced) }
                .onFailure { log("coalesced visual refresh failed", it) }
        }
        val icon = fingerprintIcon(uiMech)
        if (icon == null || !icon.isAttachedToWindow) {
            mainHandler.post(apply)
        } else {
            icon.postOnAnimation(apply)
        }
    }

    private fun applyVisualState(uiMech: Any, force: Boolean) {
        lastUiMech = uiMech
        var direct = CoeUdfpsTags.get(uiMech, CoeUdfpsConst.DIRECT_PRESS_FIELD) as? Boolean
        if (direct == true && !isAodPressContext(uiMech)) {
            CoeUdfpsTags.remove(uiMech, CoeUdfpsConst.DIRECT_PRESS_FIELD)
            updatePressGlow(uiMech, false)
            if (useHdrPressEffect()) updateHdrPressEffect(uiMech, false)
            direct = null
        }
        val pressed = direct ?: booleanField(uiMech, "isTouchDownNow")
        val screenOffOrAod = isScreenOffOrAod(uiMech)

        if (!isAodExitPending(uiMech)) {
            val icon = fingerprintIcon(uiMech)
            if (icon != null) {
                runOnViewThread(icon) {
                    runCatching { applyIconState(icon, screenOffOrAod, pressed, force) }
                        .onFailure { log("fingerprint icon view update failed", it) }
                }
            }
        }

        updatePressGlow(uiMech, pressed)

        val pressedIconView = pressedIcon(uiMech)
        if (pressedIconView != null) {
            runOnViewThread(pressedIconView) {
                runCatching {
                    configurePressedIcon(pressedIconView)
                    if (useHdrPressEffect()) updateHdrPressEffect(uiMech, pressed)
                }.onFailure { log("pressed icon view update failed", it) }
            }
        }
    }

    private fun applyIconState(icon: ImageView, screenOffOrAod: Boolean, pressed: Boolean, force: Boolean) {
        val dark = isDark(icon.context)
        if (icon.animation != null) icon.clearAnimation()
        icon.animate().cancel()
        if (icon.scaleX != 1f) icon.scaleX = 1f
        if (icon.scaleY != 1f) icon.scaleY = 1f
        if (icon.background != null) icon.background = null
        if (icon.imageTintList != null) icon.imageTintList = null
        if (icon.colorFilter != null) icon.clearColorFilter()
        if (icon.scaleType != ImageView.ScaleType.CENTER) icon.scaleType = ImageView.ScaleType.CENTER

        val drawable = CoeUdfpsTags.get(icon, CoeUdfpsConst.FP_DRAWABLE_FIELD) as? CoeStockFingerprintDrawable
            ?: CoeStockFingerprintDrawable(icon.context, screenOffOrAod, dark).also { created ->
                CoeUdfpsTags.put(icon, CoeUdfpsConst.FP_DRAWABLE_FIELD, created)
            }
        if (icon.drawable !== drawable) icon.setImageDrawable(drawable)

        cancelCustomAodExit(icon)
        if (drawable.getAlpha() != 255) drawable.setAlpha(255)

        if (screenOffOrAod) {
            if (CoeUdfpsTags.get(icon, CoeUdfpsConst.ALPHA_NORMALIZED_FIELD) != false) {
                CoeUdfpsTags.put(icon, CoeUdfpsConst.ALPHA_NORMALIZED_FIELD, false)
            }
        } else {
            normalizeLockscreenIconAlpha(icon)
        }

        drawable.transitionTo(
            outlineOnly = screenOffOrAod,
            dark = dark,
            animate = !(force && drawable.outlineOnly == screenOffOrAod),
            refresh = force,
        )
        drawable.setPressed(pressed && useHdrPressEffect())
    }

    // ------------------------------------------------------------ 按下 / 成功光晕

    private fun handleDirectPressState(uiMech: Any, pressed: Boolean) {
        val direct = CoeUdfpsTags.get(uiMech, CoeUdfpsConst.DIRECT_PRESS_FIELD) == true
        if (pressed) {
            if (!isAodPressContext(uiMech)) return
            CoeUdfpsTags.put(uiMech, CoeUdfpsConst.DIRECT_PRESS_FIELD, true)
        } else {
            if (!direct) return
            CoeUdfpsTags.remove(uiMech, CoeUdfpsConst.DIRECT_PRESS_FIELD)
        }
        lastUiMech = uiMech
        log("aod-press-state pressed=$pressed, nonInteractive=true")
        updatePressGlow(uiMech, pressed)
        if (useHdrPressEffect()) updateHdrPressEffect(uiMech, pressed)
    }

    private fun updatePressGlow(uiMech: Any, pressed: Boolean) {
        val current = CoeUdfpsTags.get(uiMech, CoeUdfpsConst.RIPPLE_PRESSED_FIELD) as? Boolean
        if (current == pressed) return
        CoeUdfpsTags.put(uiMech, CoeUdfpsConst.RIPPLE_PRESSED_FIELD, pressed)
        if (useHdrPressEffect()) return
        if (!pressed) {
            glowOverlay?.hidePress()
            updateAodPressGlow(uiMech, false, null)
            return
        }
        if (CoeUdfpsTags.get(uiMech, CoeUdfpsConst.DIRECT_PRESS_FIELD) != true) {
            withGlowOverlay(uiMech, false) { overlay, spec -> overlay.showPress(spec) }
            return
        }
        withGlowSpec(uiMech, false) { _, spec -> updateAodPressGlow(uiMech, true, spec) }
    }

    private fun showSuccessRipple(uiMech: Any) {
        withGlowOverlay(uiMech, true) { overlay, spec -> overlay.showSuccess(spec) }
    }

    private fun stopPressGlow(uiMech: Any) {
        CoeUdfpsTags.remove(uiMech, CoeUdfpsConst.DIRECT_PRESS_FIELD)
        CoeUdfpsTags.put(uiMech, CoeUdfpsConst.RIPPLE_PRESSED_FIELD, false)
        glowOverlay?.hidePress()
        if (useHdrPressEffect()) {
            updateHdrPressEffect(uiMech, false)
        } else {
            updateAodPressGlow(uiMech, false, null)
        }
    }

    private fun withGlowOverlay(
        uiMech: Any,
        success: Boolean,
        block: (CoeUdfpsGlowOverlay, CoeGlowSpec) -> Unit,
    ) {
        withGlowSpec(uiMech, success) { context, spec ->
            val overlay = glowOverlay ?: CoeUdfpsGlowOverlay(this, context).also { glowOverlay = it }
            block(overlay, spec)
        }
    }

    /** 在图标所在线程量出屏幕坐标，再回主线程派发。 */
    private fun withGlowSpec(uiMech: Any, success: Boolean, block: (Context, CoeGlowSpec) -> Unit) {
        val icon = fingerprintIcon(uiMech)
        val resolve = {
            runCatching { resolveGlowSpec(icon, success, block) }
                .onFailure { log("glow overlay update failed", it) }
            Unit
        }
        if (icon == null) {
            resolve()
        } else {
            icon.post { resolve() }
        }
    }

    private fun resolveGlowSpec(icon: ImageView?, success: Boolean, block: (Context, CoeGlowSpec) -> Unit) {
        var geometry: CoeGlowGeometry? = null
        if (icon != null) {
            runCatching {
                if (icon.width > 0 && icon.height > 0) {
                    icon.getLocationOnScreen(glowLocation)
                    lastGlowContext = icon.context
                    geometry = CoeGlowGeometry(
                        icon.width / CoeUdfpsConst.AOD_STROKE_WIDTH + glowLocation[0],
                        icon.height / CoeUdfpsConst.AOD_STROKE_WIDTH + glowLocation[1],
                        icon.resources.displayMetrics.density * CoeUdfpsConst.BACKGROUND_DIAMETER_DP /
                            CoeUdfpsConst.AOD_STROKE_WIDTH,
                    )
                    lastGlowGeometry = geometry
                }
            }
        }
        val resolved = geometry ?: lastGlowGeometry ?: return
        val context = icon?.context ?: lastGlowContext ?: return

        val spec = if (success) {
            val dark = isDark(context)
            val introColor = if (dark) {
                -1
            } else {
                CoeUdfpsSystemColors.color(
                    context,
                    CoeUdfpsConst.SUCCESS_RIPPLE_LIGHT_INTRO_TONE,
                    CoeUdfpsConst.SUCCESS_RIPPLE_LIGHT_INTRO_TONE,
                )
            }
            val tone = if (dark) {
                CoeUdfpsConst.SUCCESS_RIPPLE_DARK_TONE
            } else {
                CoeUdfpsConst.SUCCESS_RIPPLE_LIGHT_TONE
            }
            CoeGlowSpec(
                resolved.centerX,
                resolved.centerY,
                resolved.baseRadius,
                introColor,
                CoeUdfpsSystemColors.color(context, tone, tone),
                if (dark) 1f else CoeUdfpsConst.SUCCESS_RIPPLE_LIGHT_ALPHA_SCALE,
            )
        } else {
            CoeGlowSpec(resolved.centerX, resolved.centerY, resolved.baseRadius, 0, 0, 1f)
        }

        val dispatch = {
            runCatching { block(context, spec) }
                .onFailure { log("glow overlay dispatch failed", it) }
            Unit
        }
        if (Looper.myLooper() == Looper.getMainLooper()) {
            dispatch()
        } else {
            mainHandler.post { dispatch() }
        }
    }

    // ------------------------------------------------------------ AOD 按下光晕（改 pressedIcon 窗口）

    private fun updateAodPressGlow(uiMech: Any, pressed: Boolean, spec: CoeGlowSpec?) {
        val icon = pressedIcon(uiMech) ?: return
        runOnViewThread(icon) {
            runCatching {
                if (!pressed) {
                    val state = CoeUdfpsTags.get(icon, CoeUdfpsConst.AOD_PRESS_GLOW_STATE_FIELD)
                        as? CoeAodPressGlowState
                    if (state != null) animateAodPressGlow(icon, state, 0f)
                } else if (spec != null &&
                    CoeUdfpsTags.get(uiMech, CoeUdfpsConst.DIRECT_PRESS_FIELD) == true &&
                    isAodPressContext(uiMech)
                ) {
                    val state = CoeUdfpsTags.get(icon, CoeUdfpsConst.AOD_PRESS_GLOW_STATE_FIELD)
                        as? CoeAodPressGlowState
                    if (state != null) {
                        state.drawable.updateSpec(spec)
                        animateAodPressGlow(icon, state, 1f)
                    } else {
                        startAodPressGlow(icon, spec)
                    }
                }
            }.onFailure { error ->
                log("AOD press glow update failed", error)
                val state = CoeUdfpsTags.get(icon, CoeUdfpsConst.AOD_PRESS_GLOW_STATE_FIELD)
                    as? CoeAodPressGlowState
                if (state != null) {
                    runCatching { finishAodPressGlow(icon, state) }
                        .onFailure { log("AOD press glow restore failed", it) }
                }
            }
        }
    }

    private fun startAodPressGlow(icon: ImageView, spec: CoeGlowSpec) {
        configurePressedIcon(icon)
        val params = icon.layoutParams as? WindowManager.LayoutParams ?: return
        val drawable = CoeAodPressGlowDrawable(spec)
        val visibility = icon.visibility
        val state = CoeAodPressGlowState(
            params.width,
            params.height,
            params.x,
            params.y,
            params.gravity,
            params.horizontalMargin,
            params.verticalMargin,
            params.layoutInDisplayCutoutMode,
            icon.alpha,
            if (visibility == View.VISIBLE) null else visibility,
            icon.background,
            drawable,
        )
        CoeUdfpsTags.put(icon, CoeUdfpsConst.AOD_PRESS_GLOW_STATE_FIELD, state)
        icon.alpha = 0f
        icon.background = drawable
        params.width = -1
        params.height = -1
        params.x = 0
        params.y = 0
        params.gravity = CoeUdfpsConst.OVERLAY_WINDOW_GRAVITY
        params.horizontalMargin = 0f
        params.verticalMargin = 0f
        params.layoutInDisplayCutoutMode = CoeUdfpsConst.AOD_SCREEN_STATE_DOZE
        icon.context.getSystemService(WindowManager::class.java).updateViewLayout(icon, params)
        if (state.hiddenVisibility != null) icon.visibility = View.VISIBLE
        icon.alpha = 1f
        requestAodScreenState(icon, CoeUdfpsConst.AOD_SCREEN_STATE_DOZE)
        icon.invalidate()
        animateAodPressGlow(icon, state, 1f)
    }

    private fun animateAodPressGlow(icon: ImageView, state: CoeAodPressGlowState, target: Float) {
        val previous = state.animator
        state.animator = null
        previous?.cancel()
        val from = state.drawable.progress
        val expanding = target > from
        val animator = ValueAnimator.ofFloat(from, target).apply {
            duration = if (expanding) {
                CoeUdfpsConst.PRESS_GLOW_EXPAND_DURATION_MS
            } else {
                CoeUdfpsConst.PRESS_GLOW_RETRACT_DURATION_MS
            }
            interpolator = if (expanding) {
                CoeUdfpsConst.PRESS_GLOW_EXPAND_INTERPOLATOR
            } else {
                CoeUdfpsConst.PRESS_GLOW_RETRACT_INTERPOLATOR
            }
            addUpdateListener { source -> state.drawable.setProgress(source.animatedValue as Float) }
            addListener(object : AnimatorListenerAdapter() {
                override fun onAnimationEnd(animation: Animator) {
                    if (state.animator !== animation) return
                    state.animator = null
                    if (target <= 0f) {
                        runCatching { finishAodPressGlow(icon, state) }
                            .onFailure { log("AOD press glow restore failed", it) }
                    }
                }
            })
        }
        state.animator = animator
        animator.start()
    }

    private fun finishAodPressGlow(icon: ImageView, state: CoeAodPressGlowState) {
        if (CoeUdfpsTags.get(icon, CoeUdfpsConst.AOD_PRESS_GLOW_STATE_FIELD) !== state) return
        val visibility = icon.visibility
        if (visibility == View.VISIBLE) {
            runCatching { state.hiddenVisibility?.let { icon.visibility = it } }
        }
        icon.background = state.originalBackground
        icon.alpha = state.originalAlpha
        val params = icon.layoutParams as? WindowManager.LayoutParams
            ?: throw IllegalStateException("pressed icon has no window layout params")
        params.width = state.originalWidth
        params.height = state.originalHeight
        params.x = state.originalX
        params.y = state.originalY
        params.gravity = state.originalGravity
        params.horizontalMargin = state.originalHorizontalMargin
        params.verticalMargin = state.originalVerticalMargin
        params.layoutInDisplayCutoutMode = state.originalCutoutMode
        icon.context.getSystemService(WindowManager::class.java).updateViewLayout(icon, params)
        runCatching {
            CoeUdfpsTags.remove(icon, CoeUdfpsConst.AOD_PRESS_GLOW_STATE_FIELD)
            log(
                "aod-press-glow-restored forcedVisible=${state.hiddenVisibility != null}, " +
                    "visibility=$visibility->${icon.visibility}",
            )
        }.onFailure { log("AOD press glow restore failed", it) }
        requestAodScreenState(icon, CoeUdfpsConst.AOD_SCREEN_STATE_OFF)
    }

    // ------------------------------------------------------------ HDR 按下提亮

    private fun updateHdrPressEffect(uiMech: Any, pressed: Boolean) {
        val icon = pressedIcon(uiMech) ?: return
        val hdrPressed = CoeUdfpsTags.get(uiMech, CoeUdfpsConst.HDR_PRESSED_FIELD) as? Boolean
        val forcedVisible = CoeUdfpsTags.get(icon, CoeUdfpsConst.HDR_FORCED_VISIBLE_FIELD) == true
        val dozeRequested = CoeUdfpsTags.get(icon, CoeUdfpsConst.HDR_DOZE_REQUESTED_FIELD) == true
        if (!pressed && hdrPressed != true && !forcedVisible && !dozeRequested) {
            CoeUdfpsTags.put(uiMech, CoeUdfpsConst.HDR_PRESSED_FIELD, false)
            return
        }
        if (hdrPressed == pressed) {
            if (pressed) return
            if (!forcedVisible && !dozeRequested) return
        }
        CoeUdfpsTags.put(uiMech, CoeUdfpsConst.HDR_PRESSED_FIELD, pressed)
        runOnViewThread(icon) {
            runCatching {
                configurePressedIcon(icon)
                if (pressed) {
                    val aodContext = isAodPressContext(uiMech)
                    if (aodContext && icon.visibility != View.VISIBLE) {
                        CoeUdfpsTags.put(icon, CoeUdfpsConst.HDR_FORCED_VISIBLE_FIELD, true)
                        icon.visibility = View.VISIBLE
                    }
                    if (aodContext) {
                        CoeUdfpsTags.put(icon, CoeUdfpsConst.HDR_DOZE_REQUESTED_FIELD, true)
                        requestAodScreenState(icon, CoeUdfpsConst.AOD_SCREEN_STATE_DOZE)
                    }
                    icon.postOnAnimation {
                        if (CoeUdfpsTags.get(uiMech, CoeUdfpsConst.HDR_PRESSED_FIELD) == true) {
                            runCatching { updatePressedHdr(icon, true) }
                                .onFailure { log("pressed HDR surface update failed", it) }
                        }
                    }
                } else {
                    updatePressedHdr(icon, false)
                    if (CoeUdfpsTags.get(icon, CoeUdfpsConst.HDR_FORCED_VISIBLE_FIELD) == true) {
                        CoeUdfpsTags.put(icon, CoeUdfpsConst.HDR_FORCED_VISIBLE_FIELD, false)
                        icon.visibility = View.GONE
                    }
                    if (CoeUdfpsTags.remove(icon, CoeUdfpsConst.HDR_DOZE_REQUESTED_FIELD) == true) {
                        requestAodScreenState(icon, CoeUdfpsConst.AOD_SCREEN_STATE_OFF)
                    }
                }
            }.onFailure { log("HDR press visibility update failed", it) }
        }
    }

    private fun updatePressedHdr(icon: ImageView, pressed: Boolean) {
        if (!icon.isAttachedToWindow) return
        val headroom = if (pressed) maxHdrHeadroom(icon) else 1f
        val viewRootImpl = runCatching { CoeUdfpsReflect.invoke(icon, "getViewRootImpl") }.getOrNull() ?: return
        val surfaceControl = runCatching { CoeUdfpsReflect.invoke(viewRootImpl, "getSurfaceControl") }.getOrNull()
            as? SurfaceControl ?: return
        if (!surfaceControl.isValid) return
        val transaction = SurfaceControl.Transaction()
        runCatching {
            try {
                transaction.setDesiredHdrHeadroom(surfaceControl, headroom)
                transaction.setExtendedRangeBrightness(
                    surfaceControl,
                    if (pressed) CoeUdfpsConst.HDR_WHITE_COMPONENT else 1f,
                    headroom,
                )
                transaction.apply()
            } finally {
                transaction.close()
            }
        }.onFailure { log("pressed HDR surface update failed", it) }
    }
}
