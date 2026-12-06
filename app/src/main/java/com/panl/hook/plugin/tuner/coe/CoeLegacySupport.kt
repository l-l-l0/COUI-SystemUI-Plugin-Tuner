package com.panl.hook.plugin.tuner.coe

import android.content.Context
import java.lang.reflect.Constructor
import java.lang.reflect.Field
import java.lang.reflect.InvocationTargetException
import java.lang.reflect.Method
import java.util.WeakHashMap

/**
 * 兼容层：SettingsThemeUtils / AppInfoButton / WifiButton 这三个 hook 用的辅助 API。
 *
 * 它们移植时用的是最早一版 CoeSupport 里的 `CoeStore` / `CoeRefl` / `coeBool`，
 * 后来 CoeSupport 被 switch/toolbar 那一路重写成了 `CoeReflect` / `CoeKeys` / `CoeHooks`，
 * 这里把旧名字桥接到现有实现上，避免改动 hook 本身。
 *
 * - [CoeStore]      ← j92.i / j92.q / j92.p：对象级弱引用 KV
 * - [CoeRefl]       ← j92 的 declared-only 方法查找 + 按实参类型调用 + android.R.color 隐藏常量
 * - [coeBool]       ← COE 的键名带 `widget.` 前缀并注册无前缀别名，主键缺失时回落别名
 */

internal object CoeStore {

    private val tags: MutableMap<Any, MutableMap<String, Any?>> = WeakHashMap()

    fun get(target: Any, key: String): Any? = synchronized(tags) { tags[target]?.get(key) }

    fun put(target: Any, key: String, value: Any?) {
        synchronized(tags) { tags.getOrPut(target) { HashMap() }[key] = value }
    }

    fun remove(target: Any, key: String): Any? = synchronized(tags) { tags[target]?.remove(key) }

    fun isTrue(target: Any, key: String): Boolean = get(target, key) == true
}

internal object CoeRefl {

    /** 找不到返回 null，不抛。 */
    fun findClass(loader: ClassLoader, name: String): Class<*>? =
        try {
            Class.forName(name, false, loader)
        } catch (_: Throwable) {
            null
        }

    /** declared-only（与 COE 的 j92.c 一致），找不到抛 NoSuchMethodException。 */
    fun declaredMethod(type: Class<*>, name: String, vararg params: Class<*>): Method =
        type.getDeclaredMethod(name, *params).apply { isAccessible = true }

    fun declaredConstructors(type: Class<*>): Array<out Constructor<*>> =
        type.declaredConstructors.onEach { it.isAccessible = true }

    /** 沿继承链找字段。 */
    fun field(type: Class<*>, name: String): Field {
        var current: Class<*>? = type
        while (current != null) {
            try {
                return current.getDeclaredField(name).apply { isAccessible = true }
            } catch (_: NoSuchFieldException) {
                current = current.superclass
            }
        }
        throw NoSuchFieldException("${type.name}#$name")
    }

    fun get(target: Any, name: String): Any? = field(target.javaClass, name).get(target)

    fun set(target: Any, name: String, value: Any?) {
        field(target.javaClass, name).set(target, value)
    }

    fun setBoolean(target: Any, name: String, value: Boolean) {
        field(target.javaClass, name).setBoolean(target, value)
    }

    fun setInt(target: Any, name: String, value: Int) {
        field(target.javaClass, name).setInt(target, value)
    }

    /** 按实参类型匹配 declared 方法后调用（原始类型 / 包装类型互相兼容）。 */
    fun invoke(target: Any, name: String, vararg args: Any?): Any? {
        val method = method(target.javaClass, name, args)
        return try {
            method.invoke(target, *args)
        } catch (e: InvocationTargetException) {
            throw e.cause ?: e
        }
    }

    private fun method(type: Class<*>, name: String, args: Array<out Any?>): Method {
        val box: Map<Class<*>, Class<*>> = mapOf(
            java.lang.Integer.TYPE to Int::class.javaObjectType,
            java.lang.Boolean.TYPE to Boolean::class.javaObjectType,
            java.lang.Float.TYPE to Float::class.javaObjectType,
            java.lang.Long.TYPE to Long::class.javaObjectType,
            java.lang.Double.TYPE to Double::class.javaObjectType,
            java.lang.Short.TYPE to Short::class.javaObjectType,
            java.lang.Byte.TYPE to Byte::class.javaObjectType,
            Character.TYPE to Char::class.javaObjectType
        )
        for (pass in 0..1) {
            var current: Class<*>? = type
            while (current != null) {
                for (candidate in current.declaredMethods) {
                    if (candidate.name != name) continue
                    if (candidate.parameterTypes.size != args.size) continue
                    var ok = true
                    for (i in candidate.parameterTypes.indices) {
                        val param = candidate.parameterTypes[i]
                        val arg = args[i]
                        if (arg == null) {
                            if (param.isPrimitive) {
                                ok = false
                                break
                            }
                            continue
                        }
                        val argType = arg.javaClass
                        if (param == argType || box[param] == argType) continue
                        if (pass == 0) {
                            ok = false
                            break
                        }
                        val boxed = box[param] ?: param
                        if (!boxed.isAssignableFrom(argType)) {
                            ok = false
                            break
                        }
                    }
                    if (ok) {
                        candidate.isAccessible = true
                        return candidate
                    }
                }
                current = current.superclass
            }
        }
        throw NoSuchMethodException(
            type.name + "#" + name + "(" + args.joinToString { it?.javaClass?.name ?: "null" } + ")"
        )
    }

    /**
     * android.R.color 里的隐藏常量（car_cyan_300 / Pink_800 之类）公开 SDK 拿不到，
     * 运行时反射取值；取不到返回 def。
     */
    fun androidColorRes(name: String, def: Int): Int = try {
        Class.forName("android.R\$color").getField(name).getInt(null)
    } catch (_: Throwable) {
        def
    }
}

/**
 * COE 的配置键：主键带 `widget.` 前缀，同时注册无前缀别名。
 * 主键没写过就回落别名，两个都没写过用 COE 的默认值。
 */
internal fun coeBool(primary: String, alias: String, def: Boolean): Boolean {
    val main = CoeConfig.raw(primary)
    if (!main.isNullOrEmpty()) return CoeConfig.bool(primary, def)
    val alt = CoeConfig.raw(alias)
    if (!alt.isNullOrEmpty()) return CoeConfig.bool(alias, def)
    return def
}

/** 旧版 CoeLog 的两参 / 三参签名，桥接到现在的 CoeLog(tag, key, message, error)。 */
internal fun CoeLog.info(tag: String, message: String) = info(tag, "hook", message)

internal fun CoeLog.warn(tag: String, message: String, error: Throwable? = null) =
    warn(tag, "hook", message, error)

internal fun CoeLog.error(tag: String, message: String, error: Throwable? = null) =
    error(tag, "hook", message, error)

internal fun CoeLog.debug(tag: String, message: String) = debug(tag, "hook", message)

/** 夜间模式判断（旧辅助里被三个 hook 共用）。 */
internal fun isNightMode(context: Context): Boolean =
    (context.resources.configuration.uiMode and
        android.content.res.Configuration.UI_MODE_NIGHT_MASK) ==
        android.content.res.Configuration.UI_MODE_NIGHT_YES

/** dp → px（旧辅助里的 dp(context, value)）。 */
internal fun dp(context: Context, value: Float): Int =
    (value * context.resources.displayMetrics.density + 0.5f).toInt()
