package com.panl.hook.plugin.tuner.amalor

import android.content.Context
import android.graphics.PointF
import android.graphics.Rect
import android.graphics.RectF
import java.lang.ref.WeakReference
import java.lang.reflect.Method
import java.lang.reflect.Modifier
import java.util.WeakHashMap

/**
 * 移植自 Amalor 的 LauncherHomePredictionHook（ONextBox，GPL-3.0）。
 *
 * 应用内那一层返回由 SystemUI 侧的 BackGesturePredictionHook 负责；
 * 「返回桌面」这一层由桌面自己的 QuickstepTransitionManager 画，这里替换它的预览几何。
 * 原生的进度 / 取消 / 图标交接保持不动。
 *
 * 上游只在 Launcher 17.3.12 / 17.5.4 上验证过，那两版的手势入口是
 * `controller.xxx(BackMotionEvent, callback)`，进度走 callback 的 BackEvent 方法或动画 float 分发器。
 * 17.6.3 起入口变成 `controller.q(Launcher, BackMotionEvent)`，进度走
 * `controller.p(BackMotionEvent) -> holder.a(motion) -> 动画帧 -> holder.d(float) -> transform`，
 * transform 跑在异步动画帧上，所以这里按结构分两条路径：
 *   legacy —— 上游原样（begin + callback/dispatcher）
 *   modern —— 钩 float 分发器，从 holder 的字段里反查 controller 与当前 BackMotionEvent
 *
 * 钩子无条件安装，是否生效由运行时开关决定（需要「原生返回面板」+「原生预测性返回动画」同时打开）。
 */
object LauncherHomePredictionHook {

    private data class Frame(val owner: Any, val progress: Float, val edge: Int, val touchY: Float)

    @JvmStatic
    fun install(loader: ClassLoader) {
        val r = NativeRuntime(loader)
        val frame = Scope<Frame>()
        val corners = StandardSurfaceCorners(r)

        // 控制器的字段即使类被 R8 改名也还在，按字段类型反查。
        val type = LauncherCompatibilityRules.backController(
            r.type("com.android.launcher3.QuickstepTransitionManager")
        )
        val motion = r.type("android.window.BackMotionEvent")
        val event = r.type("android.window.BackEvent")
        val layout = LauncherCompatibilityRules.backLayout(type, Rect::class.java, RectF::class.java, PointF::class.java)
        val bounds = r.field(type, layout.bounds)
        val initialTouch = r.field(type, layout.touch)
        val current = r.field(type, layout.current)
        val crop = r.field(type, layout.crop)
        val session = r.field(type, layout.session)
        val sessionProgress = r.field(session.type, "d")
        val currentRadius = r.field(type, layout.currentRadius)
        val launcherReference = r.field(type, layout.launcher)
        val transform = type.declaredMethods.single {
            it.returnType == Void.TYPE && it.parameterTypes.contentEquals(
                arrayOf(
                    RectF::class.java, Float::class.javaPrimitiveType, Rect::class.java,
                    Float::class.javaPrimitiveType, Float::class.javaPrimitiveType, Boolean::class.javaPrimitiveType
                )
            )
        }
        val finish = type.getDeclaredMethod(layout.finish)
        val edgeOfEvent = event.getDeclaredMethod("getSwipeEdge")
        val edgeOfMotion = motion.getDeclaredMethod("getSwipeEdge")
        val touchYOfMotion = motion.getDeclaredMethod("getTouchY")
        val progressOfEvent = event.getDeclaredMethod("getProgress")
        val touchYOfEvent = event.getDeclaredMethod("getTouchY")
        require(bounds.type == Rect::class.java && initialTouch.type == PointF::class.java &&
            current.type == RectF::class.java && crop.type == Rect::class.java
        )
        require(listOf(sessionProgress, currentRadius).all { it.type == Float::class.javaPrimitiveType })
        require(WeakReference::class.java.isAssignableFrom(launcherReference.type))
        corners.install()
        var logged = false

        // 预览几何：缩小 + 贴边 + 圆角；取消与图标交接仍然用原生控制器自己的几何与裁剪
        r.hookGuarded("back:home-transform", transform,
            before = { chain ->
                val active = frame.peek()
                if (active == null || active.owner !== chain.thisObject) return@hookGuarded false
                val owner = active.owner
                val screen = bounds.get(owner) as Rect
                val initial = initialTouch.get(owner) as PointF
                val context = (launcherReference.get(owner) as? WeakReference<*>)?.get() as? Context
                    ?: return@hookGuarded false
                val resources = context.resources
                val id = resources.getIdentifier("swipe_back_window_scale_x_margin", "dimen", context.packageName)
                val margin = if (id != 0) resources.getDimension(id) else 8f * resources.displayMetrics.density
                val projected = BackGestureRules.homePreview(
                    screen.width().toFloat(), screen.height().toFloat(),
                    active.progress, active.edge, active.touchY - initial.y, margin
                ) ?: return@hookGuarded false
                val rect = RectF(
                    screen.left + projected.left, screen.top + projected.top,
                    screen.left + projected.left + projected.width,
                    screen.top + projected.top + projected.height
                )
                val radius = corners.windowRadius(context) ?: return@hookGuarded false
                (current.get(owner) as RectF).set(rect)
                (chain.getArg(0) as RectF).set(rect)
                sessionProgress.setFloat(session.get(owner), projected.progress)
                currentRadius.setFloat(owner, radius)
                val args = chain.param.args
                if (args != null && args.size >= 5) {
                    args[1] = radius
                    args[2] = crop.get(owner)
                    args[3] = 1f
                    args[4] = projected.progress
                }
                corners.pushPreviewRadius(radius)
                true
            },
            after = {
                corners.popPreviewRadius()
                if (!logged) {
                    logged = true
                    r.info("AOSP launcher predictive frame applied")
                }
            })

        val legacyBegin = runCatching { LauncherCompatibilityRules.backBegin(type, motion) }.getOrNull()
        if (legacyBegin != null) {
            installLegacy(r, frame, type, motion, event, legacyBegin, finish, edgeOfEvent, edgeOfMotion,
                touchYOfMotion, progressOfEvent, touchYOfEvent)
            r.info("Native launcher predictive preview adapter installed (legacy): ${type.name}")
        } else {
            installModern(r, frame, type, motion, edgeOfMotion, touchYOfMotion)
        }
        listOf(type.declaredMethods.toList(), finish.declaringClass.declaredMethods.toList())
            .flatten().forEach { r.deoptimize(it) }
    }

    /** 上游结构：begin(motion, callback) + callback 的 BackEvent 方法或动画 float 分发器。 */
    private fun installLegacy(
        r: NativeRuntime,
        frame: Scope<Frame>,
        type: Class<*>,
        motion: Class<*>,
        event: Class<*>,
        begin: Method,
        finish: Method,
        edgeOfEvent: Method,
        edgeOfMotion: Method,
        touchYOfMotion: Method,
        progressOfEvent: Method,
        touchYOfEvent: Method
    ) {
        val gestures = WeakHashMap<Any, Boolean>()
        val animator = begin.declaringClass
        val callback = begin.parameterTypes[1]
        val callbackOwner = callback.declaredFields.single { it.type == type }.apply { isAccessible = true }
        val callbackUpdate = LauncherCompatibilityRules.backUpdate(callback, event)
        val update = callbackUpdate ?: LauncherCompatibilityRules.backDispatch(animator)
        val animatorCallback = if (callbackUpdate == null) {
            animator.declaredFields.single { it.type == callback }.apply { isAccessible = true }
        } else {
            null
        }
        val animatorMotion = if (callbackUpdate == null) {
            animator.declaredFields.single { it.type == motion }.apply { isAccessible = true }
        } else {
            null
        }
        r.hookAfter("back:home-finish", finish) { chain ->
            val owner = chain.thisObject
            if (owner != null) synchronized(gestures) { gestures.remove(owner) }
        }
        r.hookGuarded("back:home-update", update,
            before = { chain ->
                val listener = if (callbackUpdate != null) chain.thisObject else animatorCallback!!.get(chain.thisObject)
                val owner = listener?.let { callbackOwner.get(it) } ?: return@hookGuarded false
                if (synchronized(gestures) { gestures[owner] } != true) return@hookGuarded false
                val value = if (callbackUpdate != null) {
                    val input = chain.getArg(0) ?: return@hookGuarded false
                    Frame(
                        owner, progressOfEvent.invoke(input) as Float,
                        edgeOfEvent.invoke(input) as Int, touchYOfEvent.invoke(input) as Float
                    )
                } else {
                    // 17.5.4 把 BackEvent 回调内联进了动画的 float 分发器，
                    // 那个分发器用 animatedValue / 100 构造 BackEvent，早于厂商缓动。
                    val input = animatorMotion!!.get(chain.thisObject) ?: return@hookGuarded false
                    Frame(
                        owner,
                        LauncherCompatibilityRules.backProgress(chain.getArg(0) as Float),
                        edgeOfMotion.invoke(input) as Int,
                        touchYOfMotion.invoke(input) as Float
                    )
                }
                frame.push(value)
                true
            },
            after = { frame.pop() })
        r.hookBefore("back:home-begin", begin) { chain ->
            val listener = chain.getArg(1) ?: return@hookBefore
            val owner = callbackOwner.get(listener) ?: return@hookBefore
            val edge = runCatching { edgeOfMotion.invoke(chain.getArg(0)) as Int }.getOrNull()
            synchronized(gestures) {
                gestures[owner] = r.enabled(NativeOptions.K_BACK_PANEL) &&
                    r.enabled(NativeOptions.K_BACK_PREDICTIVE) && edge in listOf(0, 1)
            }
        }
    }

    /**
     * 17.6.3 结构：transform 跑在异步动画帧上，帧入口是 holder 的 float 分发器。
     * 这里钩分发器，从 holder 字段里反查 controller 与当前 BackMotionEvent，
     * 开关与边缘判断也放在这一帧里做（不再需要 begin 钩子）。
     */
    private fun installModern(
        r: NativeRuntime,
        frame: Scope<Frame>,
        controller: Class<*>,
        motion: Class<*>,
        edgeOfMotion: Method,
        touchYOfMotion: Method
    ) {
        val floatOnly = { m: Method ->
            m.returnType == Void.TYPE && !Modifier.isStatic(m.modifiers) && !Modifier.isAbstract(m.modifiers) &&
                m.parameterTypes.contentEquals(arrayOf(Float::class.javaPrimitiveType))
        }
        val holder = controller.declaredFields.map { it.type }.distinct().firstOrNull { candidate ->
            candidate.declaredFields.any { it.type == motion } && candidate.declaredMethods.any(floatOnly)
        } ?: throw NoSuchFieldException("No launcher progress holder on ${controller.name}")
        val dispatch = holder.declaredMethods.single(floatOnly).apply { isAccessible = true }
        val motionField = holder.declaredFields.single { it.type == motion }.apply { isAccessible = true }
        val holderFields = holder.declaredFields.filter { !it.type.isPrimitive }.onEach { it.isAccessible = true }

        fun owner(instance: Any): Any? {
            for (field in holderFields) {
                val value = runCatching { field.get(instance) }.getOrNull() ?: continue
                if (controller.isInstance(value)) return value
                for (inner in value.javaClass.declaredFields) {
                    inner.isAccessible = true
                    val nested = runCatching { inner.get(value) }.getOrNull() ?: continue
                    if (controller.isInstance(nested)) return nested
                }
            }
            return null
        }

        r.hookGuarded("back:home-dispatch", dispatch,
            before = { chain ->
                val instance = chain.thisObject ?: return@hookGuarded false
                val owner = owner(instance) ?: return@hookGuarded false
                val event = motionField.get(instance) ?: return@hookGuarded false
                val edge = runCatching { edgeOfMotion.invoke(event) as Int }.getOrNull()
                if (!r.enabled(NativeOptions.K_BACK_PANEL) || !r.enabled(NativeOptions.K_BACK_PREDICTIVE) ||
                    edge == null || edge !in 0..1
                ) return@hookGuarded false
                frame.push(
                    Frame(
                        owner,
                        LauncherCompatibilityRules.backProgress(chain.getArg(0) as Float),
                        edge,
                        touchYOfMotion.invoke(event) as Float
                    )
                )
                true
            },
            after = { frame.pop() })
        r.info(
            "Native launcher predictive preview adapter installed (modern): ${controller.name}, " +
                "holder=${holder.name}, dispatch=${dispatch.name}"
        )
    }

}
