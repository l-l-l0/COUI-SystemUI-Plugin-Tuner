package com.panl.hook.plugin.tuner.coe

import android.content.Context
import android.content.res.ColorStateList
import android.graphics.Color
import android.util.TypedValue
import com.panl.hook.plugin.tuner.amalor.NativeRuntime
import java.lang.reflect.Field
import java.lang.reflect.InvocationTargetException
import java.lang.reflect.Method
import java.util.Collections
import java.util.WeakHashMap

/*
 * COE 混淆辅助类的内联重写：
 *   defpackage.j92.i / q / p   -> CoeTagStore（挂在对象上的弱引用标签表）
 *   defpackage.j92.g / m / u   -> CoeCardReflect.field / fieldValue / setFieldValue（f92 会向上遍历父类）
 *   defpackage.j92.a / b / h   -> CoeCardReflect.invoke / invokeStatic / method（g92 + ml.b/ml.c 模糊匹配）
 *   defpackage.jc0            -> CoeCardLog
 *   defpackage.zt / cr        -> CoeWidgetConfig（配置快照）
 */

/** j92.c 里的弱引用 Map：key 是任意对象，value 是 String -> Any? 的小表。 */
internal object CoeTagStore {

    private val lock = Any()
    private val map = WeakHashMap<Any, MutableMap<String, Any?>>()

    /** j92.i */
    fun get(obj: Any, key: String): Any? = synchronized(lock) { map[obj]?.get(key) }

    /** j92.q */
    fun put(obj: Any, key: String, value: Any?) {
        synchronized(lock) { map.getOrPut(obj) { HashMap() }[key] = value }
    }

    /** j92.p */
    fun remove(obj: Any, key: String): Any? = synchronized(lock) { map[obj]?.remove(key) }
}

/** jc0 的等价物：统一走 NativeRuntime 的日志。 */
internal object CoeCardLog {

    @Volatile
    private var runtime: NativeRuntime? = null

    fun bind(rt: NativeRuntime) {
        runtime = rt
    }

    fun info(tag: String, action: String, message: String) {
        runtime?.info("[$tag] $action: $message")
    }

    fun error(tag: String, action: String, message: String, t: Throwable) {
        runtime?.error("[$tag] $action: $message", t)
    }
}

/** 反射封装：等价于 j92 的字段 / 方法解析语义。 */
internal object CoeCardReflect {

    private val PRIMITIVE_TO_WRAPPER: Map<Class<*>, Class<*>> = mapOf(
        java.lang.Boolean.TYPE to java.lang.Boolean::class.java,
        java.lang.Byte.TYPE to java.lang.Byte::class.java,
        Character.TYPE to Character::class.java,
        java.lang.Double.TYPE to java.lang.Double::class.java,
        java.lang.Float.TYPE to java.lang.Float::class.java,
        Integer.TYPE to Integer::class.java,
        java.lang.Long.TYPE to java.lang.Long::class.java,
        java.lang.Short.TYPE to java.lang.Short::class.java,
        java.lang.Void.TYPE to java.lang.Void::class.java,
    )

    private val WRAPPER_TO_PRIMITIVE: Map<Class<*>, Class<*>> =
        PRIMITIVE_TO_WRAPPER.entries.associate { it.value to it.key }

    /** 基本类型加宽顺序（ml.b 的数值加宽分支）。 */
    private val WIDENING: Map<Class<*>, Set<Class<*>>> = mapOf(
        java.lang.Byte.TYPE to setOf(
            java.lang.Short.TYPE, Integer.TYPE, java.lang.Long.TYPE,
            java.lang.Float.TYPE, java.lang.Double.TYPE,
        ),
        java.lang.Short.TYPE to setOf(
            Integer.TYPE, java.lang.Long.TYPE, java.lang.Float.TYPE, java.lang.Double.TYPE,
        ),
        Character.TYPE to setOf(
            Integer.TYPE, java.lang.Long.TYPE, java.lang.Float.TYPE, java.lang.Double.TYPE,
        ),
        Integer.TYPE to setOf(java.lang.Long.TYPE, java.lang.Float.TYPE, java.lang.Double.TYPE),
        java.lang.Long.TYPE to setOf(java.lang.Float.TYPE, java.lang.Double.TYPE),
        java.lang.Float.TYPE to setOf(java.lang.Double.TYPE),
    )

    /** ml.b(expected, actual)：expected 来自实参运行时类型，actual 是形参类型。 */
    fun compatible(expected: Class<*>?, actual: Class<*>?): Boolean {
        if (actual == null) return expected == null || !expected.isPrimitive
        if (expected == null) return !actual.isPrimitive
        var e: Class<*> = expected
        var a: Class<*> = actual
        if (e.isPrimitive && !a.isPrimitive) e = PRIMITIVE_TO_WRAPPER[e] ?: return false
        if (a.isPrimitive && !e.isPrimitive) a = WRAPPER_TO_PRIMITIVE[e] ?: return false
        if (e == a) return true
        if (e.isPrimitive) {
            if (!a.isPrimitive) return false
            return WIDENING[e]?.contains(a) == true
        }
        return a.isAssignableFrom(e)
    }

    /** gt0.a 的近似打分：完全相等最高，兼容次之。 */
    private fun paramScore(expected: Class<*>?, actual: Class<*>): Float = when {
        expected == null -> 0.5f
        expected == actual -> 1.0f
        compatible(expected, actual) -> 0.6f
        else -> -1f
    }

    /** g92：从 owner 起向上遍历父类，名字 + 形参兼容即可，分数 >= 已有候选时覆盖（后者胜）。 */
    fun method(owner: Class<*>, name: String, params: Array<Class<*>?>): Method {
        var best: Method? = null
        var bestScore = -1f
        var cls: Class<*>? = owner
        while (cls != null) {
            for (m in cls.declaredMethods) {
                if (m.name != name) continue
                val pt = m.parameterTypes
                if (pt.size != params.size) continue
                var score = 0f
                var ok = true
                for (i in pt.indices) {
                    val s = paramScore(params[i], pt[i])
                    if (s < 0f) {
                        ok = false
                        break
                    }
                    score += s
                }
                if (!ok) continue
                if (best == null || score >= bestScore) {
                    best = m
                    bestScore = score
                }
            }
            cls = cls.superclass
        }
        if (best == null) throw IllegalArgumentException("Method not found: ${owner.name}#$name")
        runCatching { best.isAccessible = true }
        return best
    }

    private fun argTypes(args: Array<out Any?>): Array<Class<*>?> =
        Array(args.size) { args[it]?.javaClass }

    /** j92.a */
    fun invoke(target: Any?, name: String, vararg args: Any?): Any? {
        val t = target ?: throw IllegalStateException("null target for $name")
        val m = method(t.javaClass, name, argTypes(args))
        return try {
            m.invoke(t, *args)
        } catch (e: InvocationTargetException) {
            throw IllegalStateException(m.toString(), e.cause ?: e)
        } catch (e: ReflectiveOperationException) {
            throw IllegalStateException(m.toString(), e)
        }
    }

    /** j92.b */
    fun invokeStatic(owner: Class<*>, name: String, vararg args: Any?): Any? {
        val m = method(owner, name, argTypes(args))
        return try {
            m.invoke(null, *args)
        } catch (e: InvocationTargetException) {
            throw IllegalStateException(m.toString(), e.cause ?: e)
        } catch (e: ReflectiveOperationException) {
            throw IllegalStateException(m.toString(), e)
        }
    }

    /** j92.g / f92：向上遍历父类找 declaredField。 */
    fun field(owner: Class<*>, name: String): Field {
        var cls: Class<*>? = owner
        while (cls != null) {
            try {
                return cls.getDeclaredField(name).apply { runCatching { isAccessible = true } }
            } catch (_: NoSuchFieldException) {
                cls = cls.superclass
            }
        }
        throw IllegalArgumentException("Field not found: ${owner.name}#$name")
    }

    /** j92.m */
    fun fieldValue(obj: Any?, name: String): Any? {
        val o = obj ?: throw IllegalStateException("null target for field $name")
        return try {
            field(o.javaClass, name).get(o)
        } catch (e: IllegalAccessException) {
            throw IllegalStateException(e)
        }
    }

    /** j92.u */
    fun setFieldValue(obj: Any?, name: String, value: Any?) {
        val o = obj ?: throw IllegalStateException("null target for field $name")
        try {
            field(o.javaClass, name).set(o, value)
        } catch (e: IllegalAccessException) {
            throw IllegalStateException(e)
        }
    }

    /** j92.l */
    fun intField(obj: Any?, name: String): Int = (fieldValue(obj, name) as Number).toInt()

    /** j92.j */
    fun boolField(obj: Any?, name: String): Boolean = fieldValue(obj, name) as Boolean

    /** j92.k */
    fun floatField(obj: Any?, name: String): Float = (fieldValue(obj, name) as Number).toFloat()
}

/**
 * defpackage.zt（WidgetConfigSnapshot.current()）的等价物：一次性读出全部 widget 配置键。
 * 键名与默认值与 COE 的 defpackage.cr 完全一致。
 */
internal class CoeWidgetConfig(
    val enableCardHook: Boolean,
    val largeRadius: Int,
    val smallRadius: Int,
    val extraPadding: Int,
    val minHeight: Int,
    val cardGap: Int,
    val enableRippleHook: Boolean,
    val enableTargetHook: Boolean,
    val targetTitles: String,
    val targetRadius: Int,
    val targetMinHeight: Int,
    val accountRadius: Int,
    val accountExtraPadH: Int,
    val accountExtraPadV: Int,
    val targetExtraPadH: Int,
    val targetExtraPadV2: Int,
    val secondaryTopMargin: Int,
    val enableHomeHeaderHook: Boolean,
    val enableSummaryHook: Boolean,
    val enableListTitleColor: Boolean,
    val enableOverscrollHook: Boolean,
) {
    companion object {
        const val DEFAULT_TARGET_TITLES: String =
            "WLAN,Wi-Fi,蓝牙,藍牙,Bluetooth,个人热点,個人熱點,Personal hotspot,パーソナルホットスポット," +
                "开发者选项,開發人員選項,Developer Options,開発者オプション,定时切换,Scheduled,予定時刻," +
                "护眼与舒眠,Eye comfort & sleep,アイコンフォート & 睡眠,画质超清增强,超高畫質增強," +
                "Image sharpener,画像シャープナー,视频色彩增强,影片色彩增強,Video Color Boost," +
                "動画のカラーブースト,视频动态插帧,Video motion enhancement,ビデオモーションエンハンスメント," +
                "免打扰,勿擾模式,Do not disturb,サイレントモード,全息音频,全息音訊,Holo Audio," +
                "系统触感,系統觸感,System haptics,システムの触覚,使用位置信息,使用位置資訊,Use location," +
                "位置情報を使用,晕动舒缓显示,動暈舒緩顯示,Motion cues,モーションキュー,单手模式,單手模式," +
                "One-handed mode,片手モード,多用户,多使用者,Multiple users,マルチユーザー,开启,開啟,On,オン," +
                "图标下沉,圖示繞邊,Icon pull-down gesture,アイコンプルダウンジェスチャー,允许通知,允許通知," +
                "Allow notifications,通知を許可,开启通知历史,開啟通知記錄,Notification history,通知履歴," +
                "授予管理所有文件的权限,授予管理所有檔案的權限,Allow access to manage all files," +
                "全ファイルの管理権を付与"

        fun current(): CoeWidgetConfig = CoeWidgetConfig(
            enableCardHook = CoeConfig.bool("enable_card_hook", true),
            largeRadius = CoeConfig.int("large_radius", 20),
            smallRadius = CoeConfig.int("small_radius", 4),
            extraPadding = CoeConfig.int("extra_padding", 4),
            minHeight = CoeConfig.int("min_height", 62),
            cardGap = CoeConfig.int("card_gap", 2),
            enableRippleHook = CoeConfig.bool("enable_ripple_hook", true),
            enableTargetHook = CoeConfig.bool("enable_target_hook", true),
            targetTitles = CoeConfig.string("widget.target_titles", DEFAULT_TARGET_TITLES),
            targetRadius = CoeConfig.int("target_radius", 42),
            targetMinHeight = CoeConfig.int("target_min_height", 66),
            accountRadius = CoeConfig.int("account_radius", 20),
            accountExtraPadH = CoeConfig.int("account_extra_pad_h", 6),
            accountExtraPadV = CoeConfig.int("account_extra_pad_v", 0),
            targetExtraPadH = CoeConfig.int("target_extra_pad_h", 10),
            targetExtraPadV2 = CoeConfig.int("target_extra_pad_v2", 4),
            secondaryTopMargin = CoeConfig.int("secondary_top_margin", 16),
            enableHomeHeaderHook = CoeConfig.bool("enable_home_header_hook", true),
            enableSummaryHook = CoeConfig.bool("enable_summary_hook", true),
            enableListTitleColor = CoeConfig.bool("enable_list_title_color", true),
            enableOverscrollHook = CoeConfig.bool("enable_overscroll_hook", true),
        )
    }
}

/** 运行时开关：保留 COE 里 `if (!enabled) return` 的语义，只是搬到每次回调里判断。 */
internal object CoeGates {
    fun card(): Boolean = CoeConfig.bool("enable_card_hook", true)
    fun summary(): Boolean = CoeConfig.bool("enable_summary_hook", true)
    fun overscroll(): Boolean = CoeConfig.bool("enable_overscroll_hook", true)
}

/**
 * CardHook 里的动态取色（getPrimaryContainerColor / getOnPrimaryContainerColor / getRippleColor）。
 * COE 用 android.R.color.car_* 这些 @hide 常量，这里按名字在运行时解析。
 */
internal object CoeCardColors {

    private const val UI_MODE_NIGHT_MASK = 0x30
    private const val UI_MODE_NIGHT_YES = 0x20

    private var cachedUiMode = -1
    private var cachedPrimaryContainerColor: Int? = null
    private var cachedOnPrimaryContainerUiMode = -1
    private var cachedOnPrimaryContainerColor: Int? = null

    fun clearCache() {
        cachedUiMode = -1
        cachedPrimaryContainerColor = null
        cachedOnPrimaryContainerUiMode = -1
        cachedOnPrimaryContainerColor = null
    }

    private fun androidColor(context: Context, name: String): Int? {
        val id = context.resources.getIdentifier(name, "color", "android")
        if (id == 0) return null
        return runCatching { context.getColor(id) }.getOrNull()
    }

    fun primaryContainer(context: Context): Int {
        val uiMode = context.resources.configuration.uiMode and UI_MODE_NIGHT_MASK
        cachedPrimaryContainerColor?.let {
            if (cachedUiMode == uiMode) return it
        }
        var color = androidColor(
            context,
            if (uiMode == UI_MODE_NIGHT_YES) "car_cyan_300" else "car_accent_light",
        )
        if (color == null) {
            val tv = TypedValue()
            context.theme.resolveAttribute(android.R.attr.colorAccent, tv, true)
            color = tv.data
        }
        cachedPrimaryContainerColor = color
        cachedUiMode = uiMode
        return color
    }

    fun onPrimaryContainer(context: Context): Int {
        val uiMode = context.resources.configuration.uiMode and UI_MODE_NIGHT_MASK
        cachedOnPrimaryContainerColor?.let {
            if (cachedOnPrimaryContainerUiMode == uiMode) return it
        }
        var color = androidColor(
            context,
            if (uiMode == UI_MODE_NIGHT_YES) "car_cyan_400" else "car_action1",
        )
        if (color == null) {
            val tv = TypedValue()
            context.theme.resolveAttribute(android.R.attr.textColorPrimary, tv, true)
            color = tv.data
        }
        cachedOnPrimaryContainerColor = color
        cachedOnPrimaryContainerUiMode = uiMode
        return color
    }

    fun ripple(context: Context): ColorStateList = ColorStateList.valueOf(
        Color.parseColor(
            if ((context.resources.configuration.uiMode and UI_MODE_NIGHT_MASK) == UI_MODE_NIGHT_YES) {
                "#40FFFFFF"
            } else {
                "#33000000"
            },
        ),
    )

    /** ListHook 用到的标题色（resources.getColor(id, theme)）。 */
    fun listTitleColor(context: Context): Int? {
        val uiMode = context.resources.configuration.uiMode and UI_MODE_NIGHT_MASK
        val name = if (uiMode == UI_MODE_NIGHT_YES) "car_cyan_50" else "car_action1_dark"
        val id = context.resources.getIdentifier(name, "color", "android")
        if (id == 0) return null
        return runCatching { context.resources.getColor(id, context.theme) }.getOrNull()
    }
}

/** 高亮卡片表（CardHook.highlightedCards）。 */
internal object CoeHighlightedCards {

    val map: MutableMap<android.view.View, Boolean> =
        Collections.synchronizedMap(WeakHashMap<android.view.View, Boolean>())
}
