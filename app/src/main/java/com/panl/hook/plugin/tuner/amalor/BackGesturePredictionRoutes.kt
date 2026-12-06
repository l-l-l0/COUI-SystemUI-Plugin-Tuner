package com.panl.hook.plugin.tuner.amalor

import android.util.SparseArray
import java.lang.reflect.Method
import java.util.WeakHashMap

/**
 * 移植自 Amalor 的 BackGesturePredictionRoutes（ONextBox，GPL-3.0）。
 *
 * 预测性返回的 runner 路由：每次导航结束后把被替换的 runner 还原。
 * 原模块的 intercept 里「先做还原、再 proceed、再按结果选 runner」，
 * 这里拆成 before（还原）+ after（按原返回值选原生 runner）。
 */
internal class BackGesturePredictionRoutes(private val r: NativeRuntime) {

    private data class Retained(
        var activity: Any? = null,
        var task: Any? = null,
        val activitySlot: BackGestureRouteSlot<Any> = BackGestureRouteSlot(),
        val taskSlot: BackGestureRouteSlot<Any> = BackGestureRouteSlot()
    )

    private val registries = WeakHashMap<Any, Retained>()
    private val request = Scope<Triple<Boolean, Boolean, Int>>()
    private val logged = hashSetOf<Int>()

    private fun hook(key: String, target: Method, before: (Chain) -> Unit) {
        r.hookBefore(key, target, before)
        r.deoptimize(target)
    }

    fun install(activitySupported: Boolean, taskSupported: Boolean) {
        val prefix = "com.android.wm.shell.back."
        val registry = r.type(prefix + "ShellBackAnimationRegistry")
        val controller = r.type(prefix + "BackAnimationController")
        val runner = r.type(prefix + "BackAnimationRunner")
        val animation = r.type(prefix + "ShellBackAnimation")
        val info = r.type("android.window.BackNavigationInfo")
        val defaultActivity = r.field(registry, "mDefaultCrossActivityAnimation")
        val defaultTask = r.field(registry, "mCrossTaskAnimation")
        val definitions = r.field(registry, "mAnimationDefinition")
        val tracker = r.field(controller, "mCurrentTracker")
        val controllerRegistry = r.field(controller, "mShellBackAnimationRegistry")
        val edge = r.field(tracker.type, "mSwipeEdge")
        val prepare = animation.getDeclaredMethod(
            "prepareNextAnimation",
            r.type("android.window.BackNavigationInfo\$CustomAnimationInfo"),
            Int::class.javaPrimitiveType
        )
        val getRunner = animation.getDeclaredMethod("getRunner")
        val getType = info.getDeclaredMethod("getType")
        val getColor = info.getDeclaredMethod("getLetterboxColor")
        val resetWaiting = runner.getDeclaredMethod("resetWaitingAnimation")
        val startGesture = runner.getDeclaredMethod("startGesture")
        val isCancelled = runner.getDeclaredMethod("isAnimationCancelled")
        val select = registry.getDeclaredMethod("getAnimationRunnerAndInit", info)
        val register = registry.getDeclaredMethod("registerAnimation", Int::class.javaPrimitiveType, runner)
        val start = controller.getDeclaredMethod("startSystemAnimation").apply { isAccessible = true }
        val finish = controller.getDeclaredMethod("finishBackNavigation", Boolean::class.javaPrimitiveType)

        fun retain(owner: Any): Retained = synchronized(registries) {
            registries.getOrPut(owner) { Retained() }.also {
                defaultActivity.get(owner)?.let { native -> it.activity = native }
                defaultTask.get(owner)?.let { native -> it.task = native }
            }
        }

        // 厂商注册会清掉原生 activity 字段，所以要在构造时就把默认值留档；
        // 构造也覆盖被 ART 内联进调用方的注册路径。
        registry.declaredConstructors.forEach { constructor ->
            r.hookAfter("back:prediction-registry:$constructor", constructor) { chain ->
                chain.thisObject?.let(::retain)
            }
            r.deoptimize(constructor)
        }
        hook("back:prediction-route:register", register) { chain ->
            chain.thisObject?.let(::retain)
        }
        hook("back:prediction-route:finish", finish) { chain ->
            val owner = chain.thisObject?.let { controllerRegistry.get(it) }
            val retained = synchronized(registries) { registries[owner] }
            if (owner != null && retained != null) {
                @Suppress("UNCHECKED_CAST")
                val map = definitions.get(owner) as SparseArray<Any>
                for ((type, slot) in listOf(2 to retained.activitySlot, 3 to retained.taskSlot)) {
                    val current = map[type]
                    val restored = slot.restore(current)
                    if (restored !== current) {
                        current?.let { resetWaiting.invoke(it) }
                        if (restored == null) map.remove(type) else map.put(type, restored)
                    }
                }
            }
        }
        r.hookGuarded("back:prediction-route:start", start,
            before = { chain ->
                val owner = chain.thisObject
                if (owner == null) {
                    false
                } else {
                    request.push(
                        Triple(
                            r.enabled(NativeOptions.K_BACK_PANEL),
                            r.enabled(NativeOptions.K_BACK_PREDICTIVE),
                            edge.getInt(tracker.get(owner))
                        )
                    )
                    true
                }
            },
            after = { request.pop() })

        r.hookGuarded("back:prediction-route:select", select,
            before = { chain ->
                val owner = chain.thisObject
                val navigation = chain.getArg(0)
                val type = if (owner != null && navigation != null) {
                    runCatching { getType.invoke(navigation) as Int }.getOrNull()
                } else {
                    null
                }
                if (owner == null || navigation == null || type == null || type !in 2..3) {
                    return@hookGuarded false
                }
                val retained = retain(owner)
                val slot = if (type == 2) retained.activitySlot else retained.taskSlot
                @Suppress("UNCHECKED_CAST")
                val map = definitions.get(owner) as SparseArray<Any>
                val current = map[type]
                val restored = slot.restore(current)
                if (restored !== current) {
                    current?.let { resetWaiting.invoke(it) }
                    if (restored == null) map.remove(type) else map.put(type, restored)
                    restored?.let { startGesture.invoke(it) }
                }
                true
            },
            after = { chain ->
                val owner = chain.thisObject ?: return@hookGuarded
                val navigation = chain.getArg(0) ?: return@hookGuarded
                val type = runCatching { getType.invoke(navigation) as Int }.getOrNull() ?: return@hookGuarded
                val original = chain.result ?: return@hookGuarded
                val choice = request.peek()
                if (!BackGestureRules.predictiveRoute(
                        choice?.first == true, choice?.second == true, choice?.third ?: -1, type,
                        isCancelled.invoke(original) == true
                    )
                ) return@hookGuarded
                val retained = retain(owner)
                val slot = if (type == 2) retained.activitySlot else retained.taskSlot
                @Suppress("UNCHECKED_CAST")
                val map = definitions.get(owner) as SparseArray<Any>
                val candidate = if (type == 2 && activitySupported) retained.activity
                else if (type == 3 && taskSupported) retained.task else null
                if (candidate == null) {
                    if (logged.add(-type)) r.info("Native predictive runner unavailable for type=$type; stock route retained")
                    return@hookGuarded
                }
                val selected = runCatching {
                    // C17 的默认值对「没有自定义动画」返回 false，而不是准备失败。
                    prepare.invoke(candidate, null, getColor.invoke(navigation))
                    getRunner.invoke(candidate)
                }.onFailure { r.error("Native predictive runner preparation unavailable", it) }
                    .getOrNull() ?: return@hookGuarded
                if (selected !== original) {
                    resetWaiting.invoke(original)
                    startGesture.invoke(selected)
                    map.put(type, slot.replace(original, selected))
                }
                if (logged.add(type)) r.info("AOSP predictive runner selected type=$type")
                chain.setResult(selected)
            })

        (registry.declaredMethods.toList() + controller.declaredMethods).forEach {
            r.deoptimize(it)
        }
    }
}
