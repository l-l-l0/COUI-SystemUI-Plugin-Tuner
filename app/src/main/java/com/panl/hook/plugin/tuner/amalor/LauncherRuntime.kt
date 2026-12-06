package com.panl.hook.plugin.tuner.amalor

import java.lang.reflect.Field
import java.lang.reflect.InvocationTargetException
import java.lang.reflect.Member
import java.lang.reflect.Method
import java.util.concurrent.ConcurrentHashMap

/**
 * Amalor 的 LauncherIconRuntime 在老式 Xposed API 上的等价物。
 *
 * 在 NativeRuntime 之上补齐桌面侧要用的反射工具（带缓存的字段 / 按参数匹配的方法调用）
 * 和去重的日志上报；钩子形态仍然只有 before / after / guarded 三种。
 */
internal class LauncherRuntime(private val r: NativeRuntime) {

    private val fields = ConcurrentHashMap<Pair<Class<*>, String>, Field>()
    private val methods = ConcurrentHashMap<Pair<Class<*>, String>, List<Method>>()
    private val reports = ConcurrentHashMap.newKeySet<String>()

    fun enabled(key: String): Boolean = r.enabled(key)

    fun type(name: String): Class<*> = r.type(name)

    fun field(type: Class<*>, name: String): Field = fields.getOrPut(type to name) {
        generateSequence(type) { it.superclass }.mapNotNull { owner ->
            runCatching { owner.getDeclaredField(name).apply { isAccessible = true } }.getOrNull()
        }.firstOrNull() ?: throw NoSuchFieldException("${type.name}.$name")
    }

    fun get(owner: Any, name: String): Any? = field(owner.javaClass, name).get(owner)

    fun set(owner: Any, name: String, value: Any?) = field(owner.javaClass, name).set(owner, value)

    fun call(owner: Any, name: String, vararg args: Any?): Any? = invoke(owner.javaClass, owner, name, args)

    private fun invoke(type: Class<*>, owner: Any?, name: String, args: Array<out Any?>): Any? {
        val candidates = methods.getOrPut(type to name) {
            generateSequence(type) { it.superclass }.flatMap { it.declaredMethods.asSequence() }
                .filter { it.name == name && !it.isBridge }.onEach { it.isAccessible = true }.toList()
        }
        val method = candidates.firstOrNull { matches(it.parameterTypes, args) }
            ?: throw NoSuchMethodException("${type.name}.$name/${args.size}")
        return try {
            method.invoke(owner, *args)
        } catch (error: InvocationTargetException) {
            throw error.targetException
        }
    }

    private fun matches(types: Array<Class<*>>, args: Array<out Any?>): Boolean =
        types.size == args.size && types.indices.all { i ->
            val value = args[i]
            if (value == null) {
                !types[i].isPrimitive
            } else {
                when (types[i]) {
                    java.lang.Integer.TYPE -> value is Int
                    java.lang.Boolean.TYPE -> value is Boolean
                    java.lang.Float.TYPE -> value is Float
                    java.lang.Long.TYPE -> value is Long
                    java.lang.Double.TYPE -> value is Double
                    else -> types[i].isInstance(value)
                }
            }
        }

    fun info(message: String) {
        if (reports.add(message)) r.info(message)
    }

    fun failure(stage: String, error: Throwable) {
        if (reports.add(stage)) r.error("Launcher icons: $stage", error)
    }

    fun hookAfter(key: String, target: Method, after: (Chain) -> Unit) = r.hookAfter(key, target, after)

    fun hookBefore(key: String, target: Method, before: (Chain) -> Unit) = r.hookBefore(key, target, before)

    fun hookGuarded(
        key: String,
        target: Method,
        before: (Chain) -> Boolean,
        after: (Chain) -> Unit
    ) = r.hookGuarded(key, target, before, after)

    fun deoptimize(target: Member) = r.deoptimize(target)
}
