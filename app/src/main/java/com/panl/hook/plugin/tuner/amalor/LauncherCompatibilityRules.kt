package com.panl.hook.plugin.tuner.amalor

import java.lang.ref.WeakReference
import java.lang.reflect.Method
import java.lang.reflect.Modifier

/**
 * 移植自 Amalor 的 LauncherCompatibilityRules 里与返回动画相关的部分
 * （上游注明在 Launcher 17.3.12 / 17.5.4 上验证过，GPL-3.0）。
 */
internal object LauncherCompatibilityRules {

    @Throws(NoSuchFieldException::class)
    fun backController(manager: Class<*>): Class<*> = manager.getDeclaredField("mBackAnimationController").type

    fun backBegin(controller: Class<*>, motion: Class<*>): Method = controller.declaredFields.asSequence()
        .map { it.type }.distinct().flatMap { it.declaredMethods.asSequence() }.single { method ->
            val params = method.parameterTypes
            method.returnType == Void.TYPE && !Modifier.isAbstract(method.modifiers) &&
                !Modifier.isStatic(method.modifiers) &&
                params.size == 2 && params[0] == motion && params[1].declaredFields.any {
                    it.type == controller && !Modifier.isStatic(it.modifiers)
                }
        }.apply { isAccessible = true }

    fun backUpdate(callback: Class<*>, event: Class<*>): Method? = callback.declaredMethods.singleOrNull {
        it.returnType == Void.TYPE && !Modifier.isAbstract(it.modifiers) && !Modifier.isStatic(it.modifiers) &&
            it.parameterTypes.contentEquals(arrayOf(event))
    }?.apply { isAccessible = true }

    fun backDispatch(animator: Class<*>): Method = animator.declaredMethods.single {
        it.returnType == Void.TYPE && !Modifier.isAbstract(it.modifiers) && !Modifier.isStatic(it.modifiers) &&
            it.parameterTypes.contentEquals(arrayOf(Float::class.javaPrimitiveType))
    }.apply { isAccessible = true }

    fun backProgress(animatedValue: Float): Float = animatedValue / 100f

    data class BackLayout(
        val bounds: String, val touch: String, val current: String, val crop: String,
        val session: String, val initialRadius: String, val currentRadius: String,
        val launcher: String, val endRadius: String, val finish: String
    )

    private val backLayouts = listOf(
        BackLayout("c", "z", "s", "o", "q", "y", "d0", "w", "v", "s"),
        BackLayout("r", "F", "y", "u", "w", "E", "j0", "C", "k", "h"),
    )

    @Throws(NoSuchFieldException::class)
    fun backLayout(type: Class<*>, rect: Class<*>, rectF: Class<*>, point: Class<*>): BackLayout =
        backLayouts.singleOrNull { layout ->
            runCatching {
                fun field(name: String) = type.getDeclaredField(name).type
                field(layout.bounds) == rect && field(layout.crop) == rect && field(layout.current) == rectF &&
                    field(layout.touch) == point && WeakReference::class.java.isAssignableFrom(field(layout.launcher)) &&
                    field(layout.initialRadius) == Float::class.javaPrimitiveType &&
                    field(layout.currentRadius) == Float::class.javaPrimitiveType &&
                    field(layout.session).getDeclaredField("d").type == Float::class.javaPrimitiveType &&
                    type.getDeclaredMethod(layout.endRadius).returnType == Float::class.javaPrimitiveType &&
                    type.getDeclaredMethod(layout.finish).returnType == Void.TYPE
            }.getOrDefault(false)
        } ?: throw NoSuchFieldException("Unsupported launcher back-controller layout: ${type.name}")
}
