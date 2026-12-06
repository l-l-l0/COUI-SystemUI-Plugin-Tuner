package com.panl.hook.plugin.tuner.coe

import android.content.Context
import android.graphics.Color
import android.view.animation.LinearInterpolator
import android.view.animation.PathInterpolator
import de.robv.android.xposed.XposedBridge
import java.lang.reflect.Field
import java.lang.reflect.Method
import java.util.WeakHashMap

/**
 * COE「屏幕指纹样式」（one.dot.couiexpressive.hooks.systemui.StockUdfpsIconHook）移植用到的公共设施。
 *
 * 这里把反编译结果里被 R8 混淆的辅助类逐个内联重写：
 *   - j92 的 tag 读写（WeakHashMap<object, map<string, object>>）→ [CoeUdfpsTags]
 *   - j92 的字段 / 方法反射 → [CoeUdfpsReflect]
 *   - ku0.d / ku0.a 的系统 Monet 取色 → [CoeUdfpsSystemColors]
 *   - c51.a 的 SVG path 解析 → 复用本包 CoeSvgPath.kt 里的 CoeSvgPath.parse
 *   - zn.p / zn.q / zn.r 的 coerce、Companion.lerp / blendArgb → 顶层函数
 *
 * 不引用 COE 自己 APK 里的任何资源：指纹图标是 Canvas 画的，颜色全部取 android 包的
 * system_*_NNN 主题色，路径数据是源码里的字符串常量。
 */
internal object CoeUdfpsConst {

    const val TAG = "COE-StockUdfpsIcon"

    // ---- 目标类 ----
    const val SYSTEM_UI_PACKAGE = "com.android.systemui"
    const val PRESSED_ICON_CLASS = "com.oplus.systemui.biometrics.finger.udfps.OnScreenFingerprintPressedIcon"
    const val UI_MECH_CLASS = "com.oplus.systemui.biometrics.finger.udfps.OnScreenFingerprintUiMech"
    const val UI_MECH_GENERIC_RUNNABLE_CLASS = "com.oplus.systemui.biometrics.finger.udfps.OnScreenFingerprintUiMech\$1"
    const val UPDATE_MONITOR_CALLBACK_CLASS =
        "com.oplus.systemui.biometrics.finger.udfps.OnScreenFingerprintUiMech\$updateMonitorCallback\$1"
    const val AOD_DISPLAY_UTIL_CLASS = "com.oplus.systemui.aod.display.AODDisplayUtil"
    const val AUTH_RIPPLE_CONTROLLER_CLASS = "com.android.systemui.biometrics.AuthRippleController"
    const val AUTH_RIPPLE_VIEW_CLASS = "com.android.systemui.biometrics.AuthRippleView"
    const val OPLUS_BIOMETRIC_UNLOCK_CLASS =
        "com.oplus.systemui.statusbar.phone.OplusBiometricUnlockControllerExImpl"
    const val FINGERPRINT_UTILS_CLASS = "com.oplus.systemui.biometrics.finger.KeyguardFingerprintUtils"

    // ---- UiMech 上触发图标状态刷新的方法名（e92.b 按名字挂所有重载）----
    val STATE_REFRESH_METHODS: List<String> = listOf(
        "loadAnimDrawables", "restoreIconDrawable", "restoreIconDrawableDark", "updateFpIconColor",
        "updateFpColor", "updateFpIconState", "fpIconShow", "setVisibilityInAOD", "notifyShowAodIcon",
        "notifyHideAodIcon", "setOnDozeState", "setOnDreamingStart", "onDreamingStart",
        "onDreamingStopped", "onScreenTurnedOff", "onScreenTurnedOn", "startToAnimInDream",
        "onFpTouch", "setTouchDownNow", "stopOpticalAnimation", "stopPressedAnimation",
    )

    /** 这些方法被调用后要强制刷新调色板（force = true）。 */
    val FORCE_REFRESH_METHODS: Set<String> = setOf("loadAnimDrawables", "updateFpIconColor", "updateFpColor")

    /** 异步刷图标的 Runnable 类：run() 之后要补一次状态同步。 */
    val ASYNC_VISUAL_RUNNABLE_CLASSES: List<String> = listOf(
        UI_MECH_GENERIC_RUNNABLE_CLASS,
        "com.oplus.systemui.biometrics.finger.udfps.OnScreenFingerprintUiMech\$fpIconShow\$2",
        "com.oplus.systemui.biometrics.finger.udfps.OnScreenFingerprintUiMech\$restoreIconDrawable\$1",
        "com.oplus.systemui.biometrics.finger.udfps.OnScreenFingerprintUiMech\$touchEvent\$2",
        "com.oplus.systemui.biometrics.finger.udfps.OnScreenFingerprintUiMech\$updateFpColor\$1",
    )

    // ---- 挂在宿主对象上的 tag 键（原来的 j92.q / j92.i / j92.p）----
    const val FP_DRAWABLE_FIELD = "coe_stock_udfps_drawable"
    const val ALPHA_NORMALIZED_FIELD = "coe_stock_udfps_alpha_normalized"
    const val AOD_EXIT_ANIMATOR_FIELD = "coe_stock_udfps_aod_exit_animator"
    const val AOD_PRESS_GLOW_STATE_FIELD = "coe_stock_udfps_aod_press_glow_state"
    const val DIRECT_PRESS_FIELD = "coe_stock_udfps_direct_pressed"
    const val RIPPLE_PRESSED_FIELD = "coe_stock_udfps_ripple_pressed"
    const val VISUAL_REFRESH_FORCE_FIELD = "coe_stock_udfps_refresh_force"
    const val VISUAL_REFRESH_PENDING_FIELD = "coe_stock_udfps_refresh_pending"
    const val HDR_ATTACH_FIELD = "coe_stock_udfps_hdr_attach"
    const val HDR_PRESSED_FIELD = "coe_stock_udfps_hdr_pressed"
    const val HDR_FORCED_VISIBLE_FIELD = "coe_stock_udfps_hdr_forced_visible"
    const val HDR_DOZE_REQUESTED_FIELD = "coe_stock_udfps_hdr_doze_requested"

    // ---- 图标几何 ----
    const val ICON_SIZE_DP = 80.0f
    const val BACKGROUND_DIAMETER_DP = 64.0f
    const val VIEWPORT_SIZE = 72.0f
    const val FOREGROUND_SCALE = 0.5f
    const val NORMAL_STROKE_WIDTH = 3.0f
    const val AOD_STROKE_WIDTH = 2.0f
    const val AOD_DASH_LENGTH = 4.0f
    const val AOD_DASH_GAP = 4.5f

    /** 指纹线条，72x72 视口，原样照抄源码常量。 */
    const val FINGERPRINT_PATH_DATA =
        "M25.5,16.3283C28.47,14.8433 31.9167,14 35.5834,14C39.2501,14 42.6968,14.8433 45.6668,16.3283 " +
            "M20,28.6669C22.7683,24.3402 28.7084,21.3335 35.5834,21.3335C42.4585,21.3335 48.3985,24.3402 " +
            "51.1669,28.6669 M22.8607,47.0002C21.834,44.3235 21.834,41.5002 21.834,41.5002C21.834,34.4051 " +
            "27.7374,28.6667 35.5841,28.6667C43.4308,28.6667 49.3341,34.4051 49.3341,41.5002 " +
            "M49.3344,41.5003V42.0319C49.3344,44.7636 47.1161,47.0003 44.3661,47.0003C41.9461,47.0003 " +
            "39.8744,45.2403 39.471,42.857L38.9577,39.7769C38.591,37.5953 36.7027,36.0002 34.5027,36.0002" +
            "C26.5826,36.0002 29.846,49.1087 35.291,50.6487 M44.9713,54.6267C42.5513,56.7167 39.2879,58.0001 " +
            "35.5846,58.0001C32.2296,58.0001 29.2229,56.9551 26.8945,55.195"

    // ---- 主题色 ----
    const val LIGHT_BACKGROUND = "system_neutral2_50"
    const val DARK_BACKGROUND = "system_neutral2_800"
    const val LIGHT_FOREGROUND = "system_neutral1_800"
    const val DARK_FOREGROUND = "system_neutral1_100"
    const val SUCCESS_RIPPLE_DARK_TONE = "system_accent1_200"
    const val SUCCESS_RIPPLE_LIGHT_TONE = "system_accent1_500"
    const val SUCCESS_RIPPLE_LIGHT_INTRO_TONE = "system_accent1_0"
    const val SUCCESS_RIPPLE_LIGHT_ALPHA_SCALE = 1.35f

    // ---- 动画 ----
    const val MODE_IDLE = 0
    const val MODE_PRESS = 1
    const val MODE_SUCCESS = 2

    const val PRESS_GLOW_RADIUS_MULTIPLIER = 2.4f
    const val PRESS_GLOW_EXPAND_DURATION_MS = 180L
    const val PRESS_GLOW_RETRACT_DURATION_MS = 160L
    const val STATE_TRANSITION_DURATION_MS = 420L
    const val SUCCESS_GLOW_DURATION_MS = 500L
    const val SUCCESS_RADIUS_OVERSHOOT = 1.06f
    const val SUCCESS_START_RADIUS_MULTIPLIER = 1.2f
    const val SUCCESS_COLOR_TRANSITION_END = 0.28f
    const val SUCCESS_SURFACE_INTRO_END = 0.12f
    const val SUCCESS_FADE_START = 0.3f

    val STATE_TRANSITION_INTERPOLATOR = PathInterpolator(0.2f, 0.0f, 0.0f, 1.0f)
    val PRESS_GLOW_EXPAND_INTERPOLATOR = PathInterpolator(0.2f, 0.0f, 0.0f, 1.0f)
    val PRESS_GLOW_RETRACT_INTERPOLATOR = PathInterpolator(0.4f, 0.0f, 0.6f, 1.0f)
    val SUCCESS_GLOW_INTERPOLATOR = PathInterpolator(SUCCESS_FADE_START, 0.0f, 0.2f, 1.0f)
    val SUCCESS_INTRO_INTERPOLATOR = PathInterpolator(0.0f, 0.0f, 0.2f, 1.0f)
    val SUCCESS_FADE_INTERPOLATOR = PathInterpolator(SUCCESS_FADE_START, 0.0f, 0.7f, 1.0f)
    val SUCCESS_TIMELINE_INTERPOLATOR = LinearInterpolator()

    // ---- HDR ----
    const val HDR_BUFFER_RATIO = 7.0f
    const val HDR_WHITE_COMPONENT = 7.0f

    // ---- AOD ----
    const val AOD_SCREEN_STATE_OFF = 1
    const val AOD_SCREEN_STATE_DOZE = 3
    const val AOD_FADE_OUT_RUNNABLE_ID = 22
    const val AOD_EXIT_FALLBACK_DURATION_MS = 500L
    const val AOD_EXIT_MIN_DURATION_MS = 100L
    const val AOD_EXIT_MAX_DURATION_MS = 2000L

    // ---- 悬浮窗 ----
    const val OVERLAY_WINDOW_TITLE = "COUIExpressiveUdfpsGlow"
    const val WINDOW_TYPE_OPLUS_FINGERPRINT_OVERLAY = 2315
    const val WINDOW_TYPE_MAGNIFICATION_OVERLAY = 2027
    const val WINDOW_TYPE_DISPLAY_OVERLAY = 2026
    const val WINDOW_TYPE_STATUS_BAR_SUB_PANEL = 2017
    const val WINDOW_TYPE_TYPE_APPLICATION_OVERLAY = 2038
    const val OVERLAY_WINDOW_FLAGS = 16778008
    const val OVERLAY_WINDOW_FORMAT = -3
    const val OVERLAY_WINDOW_GRAVITY = 8388659
}

/** 统一日志：COE 的 jc0，最终走 XposedBridge.log。 */
internal object CoeUdfpsLog {

    fun log(message: String, error: Throwable? = null) {
        runCatching {
            if (error == null) {
                XposedBridge.log("[${CoeUdfpsConst.TAG}] $message")
            } else {
                XposedBridge.log("[${CoeUdfpsConst.TAG}] $message: $error")
            }
        }
    }
}

/**
 * j92.i / j92.q / j92.p：把状态挂在宿主对象（UiMech / ImageView）上，不新增字段。
 * 弱引用 map，宿主被回收时状态一起消失。
 */
internal object CoeUdfpsTags {

    private val store = WeakHashMap<Any, MutableMap<String, Any?>>()

    fun get(owner: Any, key: String): Any? = synchronized(store) { store[owner]?.get(key) }

    /** 返回旧值。 */
    fun put(owner: Any, key: String, value: Any?): Any? = synchronized(store) {
        store.getOrPut(owner) { HashMap() }.put(key, value)
    }

    /** 移除并返回旧值。 */
    fun remove(owner: Any, key: String): Any? = synchronized(store) { store[owner]?.remove(key) }
}

/** j92 的反射部分：字段沿父类查找，方法按「名字 + 参数类型（允许装箱）」匹配。 */
internal object CoeUdfpsReflect {

    fun classOrNull(loader: ClassLoader, name: String): Class<*>? =
        runCatching { loader.loadClass(name) }.getOrNull()

    fun field(type: Class<*>, name: String): Field? {
        var current: Class<*>? = type
        while (current != null) {
            try {
                return current.getDeclaredField(name).apply { isAccessible = true }
            } catch (_: NoSuchFieldException) {
                current = current.superclass
            }
        }
        return null
    }

    fun fieldValue(owner: Any, name: String): Any? = field(owner.javaClass, name)?.get(owner)

    fun booleanField(owner: Any, name: String): Boolean = fieldValue(owner, name) as? Boolean ?: false

    fun intField(owner: Any, name: String): Int? = fieldValue(owner, name) as? Int

    fun staticFieldValue(type: Class<*>, name: String): Any? = field(type, name)?.get(null)

    fun method(type: Class<*>, name: String, parameterTypes: Array<Class<*>?>): Method? {
        var current: Class<*>? = type
        while (current != null) {
            for (candidate in current.declaredMethods) {
                if (candidate.name == name && matches(candidate, parameterTypes)) {
                    candidate.isAccessible = true
                    return candidate
                }
            }
            current = current.superclass
        }
        return null
    }

    /** j92.a：实例方法调用。 */
    fun invoke(target: Any, name: String, vararg args: Any?): Any? {
        val types = arrayOfNulls<Class<*>>(args.size)
        for (i in args.indices) types[i] = args[i]?.javaClass
        val resolved = method(target.javaClass, name, types)
            ?: throw NoSuchMethodException("${target.javaClass.name}#$name")
        return resolved.invoke(target, *args)
    }

    /** j92.b：静态方法调用。 */
    fun invokeStatic(type: Class<*>, name: String, vararg args: Any?): Any? {
        val types = arrayOfNulls<Class<*>>(args.size)
        for (i in args.indices) types[i] = args[i]?.javaClass
        val resolved = method(type, name, types) ?: throw NoSuchMethodException("${type.name}#$name")
        return resolved.invoke(null, *args)
    }

    private fun matches(candidate: Method, types: Array<Class<*>?>): Boolean {
        val parameters = candidate.parameterTypes
        if (parameters.size != types.size) return false
        for (i in parameters.indices) {
            val expected = types[i] ?: return false
            if (!box(parameters[i]).isAssignableFrom(expected)) return false
        }
        return true
    }

    private fun box(type: Class<*>): Class<*> = when (type) {
        java.lang.Boolean.TYPE -> java.lang.Boolean::class.java
        java.lang.Byte.TYPE -> java.lang.Byte::class.java
        java.lang.Character.TYPE -> java.lang.Character::class.java
        java.lang.Short.TYPE -> java.lang.Short::class.java
        java.lang.Integer.TYPE -> java.lang.Integer::class.java
        java.lang.Long.TYPE -> java.lang.Long::class.java
        java.lang.Float.TYPE -> java.lang.Float::class.java
        java.lang.Double.TYPE -> java.lang.Double::class.java
        else -> type
    }
}

/**
 * ku0.d(context, name, fallbackName) / ku0.a(context, name)：
 * 取 android 包里的 system_*_NNN 主题色，名字不在白名单里就退回 fallbackName，
 * 再取不到就是 0xFF888888。
 */
internal object CoeUdfpsSystemColors {

    private const val FALLBACK_COLOR = -7829368 // 0xFF888888

    private val TONES = listOf("accent1", "accent2", "accent3", "neutral1", "neutral2")
    private val SHADES = listOf(0, 10, 50, 100, 200, 300, 400, 500, 600, 700, 800, 900, 1000)

    private val KNOWN: Set<String> = buildSet {
        for (tone in TONES) for (shade in SHADES) add("system_${tone}_$shade")
    }

    fun color(context: Context, name: String, fallbackName: String): Int {
        val key = if (KNOWN.contains(name)) name else fallbackName
        val id = context.resources.getIdentifier(key, "color", "android")
        if (id == 0) return rawColor(context, fallbackName)
        return runCatching { context.getColor(id) }.getOrNull() ?: rawColor(context, fallbackName)
    }

    private fun rawColor(context: Context, name: String): Int {
        val id = context.resources.getIdentifier(name, "color", "android")
        if (id == 0) return FALLBACK_COLOR
        return runCatching { context.getColor(id) }.getOrNull() ?: FALLBACK_COLOR
    }
}

// ---- zn.p / zn.q / zn.r 与 StockUdfpsIconHook.Companion.lerp / blendArgb ----

internal fun coeUdfpsClampInt(value: Int, min: Int, max: Int): Int = value.coerceIn(min, max)

internal fun coeUdfpsClampFloat(value: Float, min: Float, max: Float): Float = value.coerceIn(min, max)

internal fun coeUdfpsClampLong(value: Long, min: Long, max: Long): Long = value.coerceIn(min, max)

internal fun coeUdfpsLerp(start: Float, end: Float, t: Float): Float = start + (end - start) * t

internal fun coeUdfpsBlendArgb(from: Int, to: Int, t: Float): Int {
    val p = coeUdfpsClampFloat(t, 0f, 1f)
    return Color.argb(
        coeUdfpsLerp(Color.alpha(from).toFloat(), Color.alpha(to).toFloat(), p).toInt(),
        coeUdfpsLerp(Color.red(from).toFloat(), Color.red(to).toFloat(), p).toInt(),
        coeUdfpsLerp(Color.green(from).toFloat(), Color.green(to).toFloat(), p).toInt(),
        coeUdfpsLerp(Color.blue(from).toFloat(), Color.blue(to).toFloat(), p).toInt(),
    )
}
