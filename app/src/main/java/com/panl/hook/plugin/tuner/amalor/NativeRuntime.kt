package com.panl.hook.plugin.tuner.amalor

import de.robv.android.xposed.XC_MethodHook
import de.robv.android.xposed.XposedBridge
import java.lang.reflect.Executable
import java.lang.reflect.Field
import java.lang.reflect.Member

/**
 * Amalor 的 NativeFeatures 在 libxposed API 上的等价物（老式 Xposed API 版）。
 *
 * libxposed 的 `module.hook(target).intercept { chain -> ... }` 是「环绕」语义，
 * 老 API 只有 before / after 两段，所以这里拆成四种显式形态：
 *   hookBefore  —— 只在原方法前跑；调 setResult 即短路（等价 intercept 里不走 proceed）
 *   hookAfter   —— 只在原方法后跑
 *   hookGuarded —— 需要「进入 / 退出」成对的线程作用域（before 返回是否进入，after 只在进入时跑）
 *   hookResult  —— 改写返回值（返回 KEEP 表示保留原值）
 * 所有回调都包了 try/catch：出错只记日志、让原方法照常执行（对应 PROTECTIVE）。
 */
internal class Chain(val param: XC_MethodHook.MethodHookParam) {

    val thisObject: Any? get() = param.thisObject

    val args: List<Any?> get() = param.args?.toList() ?: EMPTY

    fun getArg(index: Int): Any? = param.args?.getOrNull(index)

    val result: Any? get() = param.result

    val throwable: Throwable? get() = param.throwable

    /** before 里调用 = 跳过原方法并返回 value；after 里调用 = 替换返回值 */
    fun setResult(value: Any?) {
        param.result = value
    }

    private companion object {
        val EMPTY: List<Any?> = emptyList()
    }
}

/** 线程内的作用域栈：before 压栈、after 弹栈，替代 libxposed 里「包住 proceed()」的写法。 */
internal class Scope<T> {

    private val tl = ThreadLocal<ArrayDeque<Any?>>()

    fun push(value: T?) {
        val stack = tl.get() ?: ArrayDeque<Any?>().also { tl.set(it) }
        stack.addLast(value)
    }

    @Suppress("UNCHECKED_CAST")
    fun pop(): T? {
        val stack = tl.get() ?: return null
        if (stack.isEmpty()) return null
        val value = stack.removeLast() as T?
        if (stack.isEmpty()) tl.remove()
        return value
    }

    @Suppress("UNCHECKED_CAST")
    fun peek(): T? = tl.get()?.lastOrNull() as T?
}

internal class NativeRuntime(val loader: ClassLoader) {

    private val installed = mutableSetOf<String>()

    fun enabled(key: String): Boolean = NativeFlags.get(key)

    fun install(key: String, action: () -> Unit) = install(key, enabled(key), action)

    /** 不看开关、装上再说；用于安装时机读不到开关的钩子，生效与否交给钩子内部判断。 */
    fun installAlways(key: String, action: () -> Unit) {
        if (key in installed) return
        runCatching(action)
            .onSuccess {
                installed += key
                info("Installed $key")
            }
            .onFailure { error("Native feature unavailable: $key", it) }
    }

    fun install(key: String, active: Boolean, action: () -> Unit) {
        if (!active || key in installed) return
        runCatching(action)
            .onSuccess {
                installed += key
                info("Installed $key")
            }
            .onFailure { error("Native feature unavailable: $key", it) }
    }

    fun hookBefore(key: String, target: Executable, before: (Chain) -> Unit) {
        register(key, target, object : XC_MethodHook() {
            override fun beforeHookedMethod(param: MethodHookParam) {
                try {
                    before(Chain(param))
                } catch (t: Throwable) {
                    error("hook failed: $key", t)
                }
            }
        })
    }

    fun hookAfter(key: String, target: Executable, after: (Chain) -> Unit) {
        register(key, target, object : XC_MethodHook() {
            override fun afterHookedMethod(param: MethodHookParam) {
                try {
                    after(Chain(param))
                } catch (t: Throwable) {
                    error("hook failed: $key", t)
                }
            }
        })
    }

    /** before 返回 true 表示进入了作用域，after 只在进入过时执行（用来成对弹栈）。 */
    fun hookGuarded(
        key: String,
        target: Executable,
        before: (Chain) -> Boolean,
        after: (Chain) -> Unit
    ) {
        val guard = Scope<Boolean>()
        register(key, target, object : XC_MethodHook() {
            override fun beforeHookedMethod(param: MethodHookParam) {
                var engaged = false
                try {
                    engaged = before(Chain(param))
                } catch (t: Throwable) {
                    error("hook failed: $key", t)
                }
                guard.push(engaged)
            }

            override fun afterHookedMethod(param: MethodHookParam) {
                try {
                    if (guard.pop() == true) after(Chain(param))
                } catch (t: Throwable) {
                    error("hook failed: $key", t)
                }
            }
        })
    }

    /** after 阶段改写返回值；返回 KEEP 表示保留原值。 */
    fun hookResult(key: String, target: Executable, filter: (Chain, Any?) -> Any?) {
        register(key, target, object : XC_MethodHook() {
            override fun afterHookedMethod(param: MethodHookParam) {
                try {
                    val replaced = filter(Chain(param), param.result)
                    if (replaced !== KEEP) param.result = replaced
                } catch (t: Throwable) {
                    error("hook failed: $key", t)
                }
            }
        })
    }

    private fun register(key: String, target: Executable, hook: XC_MethodHook) {
        // 兼容探测失败后重试安装时，保留已经成功的注册
        if (key in installed) return
        target.isAccessible = true
        XposedBridge.hookMethod(target, hook)
        installed += key
    }

    /** LSPosed 在 XposedBridge 上提供了 deoptimizeMethod；拿不到就静默跳过。 */
    fun deoptimize(target: Member) {
        val method = deoptimizeMethod ?: return
        runCatching { method.invoke(null, target) }
    }

    fun info(message: String) = XposedBridge.log("[FCT-Native] $message")

    fun debug(message: String) = XposedBridge.log("[FCT-Native] $message")

    fun error(message: String, error: Throwable) {
        XposedBridge.log("[FCT-Native] $message: $error")
    }

    fun type(name: String): Class<*> = loader.loadClass(name)

    fun field(type: Class<*>, name: String): Field {
        var current: Class<*>? = type
        while (current != null) {
            try {
                return current.getDeclaredField(name).apply { isAccessible = true }
            } catch (_: NoSuchFieldException) {
                current = current.superclass
            }
        }
        throw NoSuchFieldException("${type.name}.$name")
    }

    companion object {
        val KEEP = Any()

        private val deoptimizeMethod by lazy {
            runCatching {
                XposedBridge::class.java.getMethod("deoptimizeMethod", Member::class.java)
            }.getOrNull()
        }
    }
}
