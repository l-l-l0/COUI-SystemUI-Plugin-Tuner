package com.panl.hook.plugin.tuner.coe

import com.panl.hook.plugin.tuner.amalor.Chain
import com.panl.hook.plugin.tuner.amalor.NativeRuntime
import de.robv.android.xposed.XposedBridge
import java.lang.reflect.Executable
import java.lang.reflect.Field
import java.lang.reflect.InvocationTargetException
import java.lang.reflect.Method
import java.util.WeakHashMap

/**
 * COE（one.dot.couiexpressive）混淆基础设施的等价重写。
 *
 * - [CoeLog]      ← jc0（分级日志，原实现走 libxposed log）
 * - [CoeReflect]  ← j92（反射调用 / 字段读写 / 对象级弱引用标签）
 * - [CoeKeys]     ← cr + ConfigStore（配置键，注意 COE 实际键名带 `widget.` 前缀并带无前缀别名）
 * - [CoeHooks]    ← e92 / a92（老式 Xposed API 上的 before+after 成对钩子）
 *
 * 全部只用老式 Xposed API（XposedBridge / XC_MethodHook），不引用 libxposed。
 */

/** jc0：COE 的分级日志，统一打到 XposedBridge.log。 */
internal object CoeLog {

    fun debug(tag: String, key: String, message: String) = write("D", tag, key, message, null)

    fun info(tag: String, key: String, message: String) = write("I", tag, key, message, null)

    fun warn(tag: String, key: String, message: String, error: Throwable? = null) =
        write("W", tag, key, message, error)

    fun error(tag: String, key: String, message: String, error: Throwable? = null) =
        write("E", tag, key, message, error)

    private fun write(level: String, tag: String, key: String, message: String, error: Throwable?) {
        runCatching {
            val text = StringBuilder("[FCT-COE][").append(level).append("][").append(tag)
                .append("][").append(key).append("] ").append(message)
            if (error != null) text.append(": ").append(error)
            XposedBridge.log(text.toString())
        }
    }
}

/**
 * j92 的等价实现。
 *
 * - 字段查找沿继承链向上（f92 的行为）
 * - 方法查找按「名字 + 参数个数 + 参数类型（原始类型/包装类型互相兼容）」沿继承链向上，
 *   先要求精确匹配，再退化到可赋值匹配（g92 的行为）
 * - `tag/putTag/removeTag` 对应 j92.i / j92.q / j92.p：对象级弱引用 KV
 */
internal object CoeReflect {

    private val tags: MutableMap<Any, MutableMap<String, Any?>> = WeakHashMap()

    private val BOX: Map<Class<*>, Class<*>> = mapOf(
        Integer.TYPE to Int::class.javaObjectType,
        java.lang.Boolean.TYPE to Boolean::class.javaObjectType,
        java.lang.Float.TYPE to Float::class.javaObjectType,
        java.lang.Long.TYPE to Long::class.javaObjectType,
        java.lang.Double.TYPE to Double::class.javaObjectType,
        java.lang.Short.TYPE to Short::class.javaObjectType,
        java.lang.Byte.TYPE to Byte::class.javaObjectType,
        Character.TYPE to Char::class.javaObjectType
    )

    // ---------- 对象级弱引用标签（j92.i / q / p） ----------

    fun tag(target: Any, key: String): Any? = synchronized(tags) { tags[target]?.get(key) }

    fun putTag(target: Any, value: Any?, key: String) {
        synchronized(tags) { tags.getOrPut(target) { HashMap() }[key] = value }
    }

    fun removeTag(target: Any, key: String): Any? = synchronized(tags) { tags[target]?.remove(key) }

    // ---------- 类 / 字段 ----------

    /** j92.f：找不到返回 null，不抛。 */
    fun findClass(loader: ClassLoader, name: String): Class<*>? =
        try {
            Class.forName(name, false, loader)
        } catch (_: Throwable) {
            null
        }

    /** j92.g：沿继承链找字段，找不到抛 NoSuchFieldException。 */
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

    fun getStatic(type: Class<*>, name: String): Any? = field(type, name).get(null)

    fun getInt(target: Any, name: String): Int = (get(target, name) as Number).toInt()

    fun getFloat(target: Any, name: String): Float = (get(target, name) as Number).toFloat()

    fun getBoolean(target: Any, name: String): Boolean = get(target, name) as Boolean

    fun set(target: Any, value: Any?, name: String) {
        field(target.javaClass, name).set(target, value)
    }

    fun setInt(target: Any, name: String, value: Int) {
        field(target.javaClass, name).setInt(target, value)
    }

    fun setFloat(target: Any, name: String, value: Float) {
        field(target.javaClass, name).setFloat(target, value)
    }

    fun setBoolean(target: Any, name: String, value: Boolean) {
        field(target.javaClass, name).setBoolean(target, value)
    }

    // ---------- 方法 ----------

    /** j92.h：沿继承链找方法，先精确后宽松。 */
    fun method(type: Class<*>, name: String, args: Array<out Any?>): Method {
        for (pass in 0..1) {
            var current: Class<*>? = type
            while (current != null) {
                for (candidate in current.declaredMethods) {
                    if (candidate.name != name) continue
                    if (candidate.parameterTypes.size != args.size) continue
                    if (!accepts(candidate.parameterTypes, args, pass)) continue
                    candidate.isAccessible = true
                    return candidate
                }
                current = current.superclass
            }
        }
        throw NoSuchMethodException(
            type.name + "#" + name + "(" + args.joinToString { it?.javaClass?.name ?: "null" } + ")"
        )
    }

    private fun accepts(params: Array<Class<*>>, args: Array<out Any?>, pass: Int): Boolean {
        for (i in params.indices) {
            val param = params[i]
            val arg = args[i]
            if (arg == null) {
                if (param.isPrimitive) return false
                continue
            }
            val argType = arg.javaClass
            if (param == argType || BOX[param] == argType) continue
            if (pass == 0) return false
            val boxedParam = BOX[param] ?: param
            if (!boxedParam.isAssignableFrom(argType)) return false
        }
        return true
    }

    /** j92.a：按参数实际类型反射调用实例方法。 */
    fun invoke(target: Any, name: String, vararg args: Any?): Any? {
        val method = method(target.javaClass, name, args)
        try {
            return method.invoke(target, *args)
        } catch (e: InvocationTargetException) {
            throw e.cause ?: e
        } catch (e: ReflectiveOperationException) {
            throw IllegalStateException(method.toString(), e)
        }
    }

    /** j92.b：静态方法。 */
    fun invokeStatic(type: Class<*>, name: String, vararg args: Any?): Any? {
        val method = method(type, name, args)
        try {
            return method.invoke(null, *args)
        } catch (e: InvocationTargetException) {
            throw e.cause ?: e
        } catch (e: ReflectiveOperationException) {
            throw IllegalStateException(method.toString(), e)
        }
    }

    /** j92.c：只在指定类自身上找 declared 方法（不沿继承链）。 */
    fun declaredMethod(type: Class<*>, name: String, vararg params: Class<*>): Method =
        type.getDeclaredMethod(name, *params).apply { isAccessible = true }

    fun declaredMethods(type: Class<*>, name: String): List<Method> =
        type.declaredMethods.filter { it.name == name }.onEach { it.isAccessible = true }
}

/**
 * cr + ConfigStore 的配置键。
 *
 * COE 里 `ho.o0("enable_toolbar_hook", true)` / `ho.p0(...)` 会给键名加 `widget.` 前缀，
 * 同时把无前缀名字注册成别名（ho.V），`ConfigStore.load` 在主键不存在时读别名。
 * 这里照抄这个语义：主键 = `widget.<name>`，主键没写时回落到 `<name>`。
 */
internal object CoeKeys {

    const val ENABLE_SWITCH_HOOK = "widget.enable_switch_hook"
    const val ENABLE_TOOLBAR_HOOK = "widget.enable_toolbar_hook"
    const val TOOLBAR_USE_SCALE_ANIM = "widget.toolbar_use_scale_anim"
    const val TOOLBAR_EXPANDED_HEIGHT = "widget.toolbar_expanded_height"
    const val TOOLBAR_EXPANDED_FONT_SCALE = "widget.toolbar_expanded_font_scale"
    const val TOOLBAR_COLLAPSED_FONT_SCALE = "widget.toolbar_collapsed_font_scale"
    const val TOOLBAR_EXPANDED_WEIGHT = "widget.toolbar_expanded_weight"
    const val TOOLBAR_COLLAPSED_WEIGHT = "widget.toolbar_collapsed_weight"
    const val TOOLBAR_TITLE_OFFSET_Y = "widget.toolbar_title_offset_y"
    const val TOOLBAR_TITLE_OFFSET_X = "widget.toolbar_title_offset_x"
    const val TOOLBAR_FADE_TITLE_OFFSET_X = "widget.toolbar_fade_title_offset_x"
    const val ENABLE_HOME_HEADER_HOOK = "widget.enable_home_header_hook"
    const val HOME_HEADER_HEIGHT = "widget.home_header_height"
    const val HOME_SEARCH_HEIGHT = "widget.home_search_height"
    const val HOME_SEARCH_DARK_BG = "widget.home_search_dark_bg"

    private const val PREFIX = "widget."

    private fun present(key: String): Boolean = !CoeConfig.raw(key).isNullOrEmpty()

    private fun alias(primary: String): String? =
        if (primary.startsWith(PREFIX)) primary.substring(PREFIX.length) else null

    fun bool(primary: String, def: Boolean): Boolean {
        if (present(primary)) return CoeConfig.bool(primary, def)
        val alias = alias(primary) ?: return def
        if (present(alias)) return CoeConfig.bool(alias, def)
        return def
    }

    fun int(primary: String, def: Int): Int {
        if (present(primary)) return CoeConfig.int(primary, def)
        val alias = alias(primary) ?: return def
        if (present(alias)) return CoeConfig.int(alias, def)
        return def
    }

    fun float(primary: String, def: Float): Float {
        if (present(primary)) return CoeConfig.float(primary, def)
        val alias = alias(primary) ?: return def
        if (present(alias)) return CoeConfig.float(alias, def)
        return def
    }
}

/**
 * e92 / a92 在老式 Xposed API 上的等价物。
 *
 * libxposed 的 `intercept { chain -> ... }` 是环绕语义；COE 里的 a92 把 before / after 拆开，
 * 并且用 `y82.c(value, key)` / `y82.a(key)` 在「这一次调用」上打标记。
 * 老 API 没有 per-call 的 param map，所以这里用线程内栈把 before 的结果带到 after。
 */
internal object CoeHooks {

    private class Entered(val payload: Any?)

    private val scopes = ThreadLocal<ArrayDeque<Any?>>()

    /**
     * before 返回非 null 表示「进入」，after 只在进入时执行并拿到 before 的返回值。
     * 注意 NativeRuntime.register 对同一个 key 只注册一次，所以 before / after 必须用不同 key。
     */
    fun guarded(
        runtime: NativeRuntime,
        key: String,
        target: Executable,
        before: (Chain) -> Any?,
        after: (Chain, Any?) -> Unit
    ) {
        runtime.hookBefore("$key#before", target) { chain ->
            val payload = try {
                before(chain)
            } catch (t: Throwable) {
                CoeLog.error("CoeHooks", key, "before failed", t)
                null
            }
            push(if (payload == null) null else Entered(payload))
        }
        runtime.hookAfter("$key#after", target) { chain ->
            val entered = pop() ?: return@hookAfter
            try {
                after(chain, entered.payload)
            } catch (t: Throwable) {
                CoeLog.error("CoeHooks", key, "after failed", t)
            }
        }
    }

    private fun push(value: Any?) {
        val stack = scopes.get() ?: ArrayDeque<Any?>().also { scopes.set(it) }
        stack.addLast(value)
    }

    private fun pop(): Entered? {
        val stack = scopes.get() ?: return null
        if (stack.isEmpty()) return null
        val value = stack.removeLast()
        if (stack.isEmpty()) scopes.remove()
        return value as? Entered
    }
}
