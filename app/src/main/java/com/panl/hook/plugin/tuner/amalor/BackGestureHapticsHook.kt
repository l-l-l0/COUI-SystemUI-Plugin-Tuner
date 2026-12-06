package com.panl.hook.plugin.tuner.amalor

import android.content.Context
import android.provider.Settings
import android.view.HapticFeedbackConstants
import android.view.InputDevice
import android.view.MotionEvent
import android.view.View
import java.util.WeakHashMap

/**
 * 移植自 Amalor 的 BackGestureHapticsHook（ONextBox，GPL-3.0）。
 *
 * 返回手势的触感方案跟随「原生返回面板」开关：
 * 开了走 AOSP 的 GESTURE_THRESHOLD_* 脉冲，关了走 ColorOS 的 VibrationHelper。
 */
internal class BackGestureHapticsHook(private val r: NativeRuntime) {

    private class Session(val haptics: Int)
    private data class Feedback(val view: View, val scheme: Int, val nativeAosp: Boolean)

    private val gestures = WeakHashMap<Any, Session>()
    private val frame = Scope<Session>()
    private val feedback = Scope<Feedback>()
    private val emitting = ThreadLocal<Boolean?>()
    private val helper = r.type("com.oplus.systemui.navigationbar.gesture.VibrationHelper")
    private val getHelper = helper.getDeclaredMethod("getInstance", Context::class.java).apply { isAccessible = true }
    private val nativeFeedback = helper.getDeclaredMethod("onPerformHapticFeedback").apply { isAccessible = true }

    fun install() {
        val detector = r.type("com.oplus.systemui.navigationbar.gesture.sidegesture.SideGestureDetector")
        val input = detector.getDeclaredMethod("onMotionEventImpl", MotionEvent::class.java, Map::class.java)
        val side = r.type("com.oplus.systemui.navigationbar.gesture.sidegesture.view.SideGestureNavView")
        val update = side.getDeclaredMethod("onUpdateGestureView", r.type("com.android.systemui.navigationbar.GesturePointContainerEx"))
        val panel = r.type("com.android.systemui.navigationbar.gestural.BackPanelController")
        val panelView = panel.declaredMethods.single {
            it.name.startsWith("getBackPanelView\$") && it.parameterCount == 0 &&
                View::class.java.isAssignableFrom(it.returnType)
        }.apply { isAccessible = true }
        val state = r.field(panel, "currentState")
        val updatePanel = panel.getDeclaredMethod("updateArrowState", state.type, Boolean::class.javaPrimitiveType)
        val perform = View::class.java.getDeclaredMethod("performHapticFeedback", Int::class.javaPrimitiveType)
        val methods = listOf(
            helper.getDeclaredMethod(
                "doVibrateCustomized", Context::class.java,
                Int::class.javaPrimitiveType, Boolean::class.javaPrimitiveType
            ),
            helper.getDeclaredMethod("performKeyboardTouchFeedback")
        )

        r.hookGuarded("back:haptic-input", input,
            before = { chain ->
                val owner = chain.thisObject ?: return@hookGuarded false
                val event = chain.getArg(0) as? MotionEvent ?: return@hookGuarded false
                if (event.actionMasked == MotionEvent.ACTION_DOWN) synchronized(gestures) {
                    gestures.remove(owner)
                    if (event.pointerCount == 1 && event.isFromSource(InputDevice.SOURCE_TOUCHSCREEN) &&
                        event.getToolType(0) == MotionEvent.TOOL_TYPE_FINGER
                    ) {
                        gestures[owner] = Session(if (r.enabled(NativeOptions.K_BACK_PANEL)) 0 else 1)
                    }
                }
                // 与上游一致：未跟踪 / 合成事件不能把选中的方案强行关掉
                val session = synchronized(gestures) { gestures[owner] } ?: return@hookGuarded false
                frame.push(session)
                true
            },
            after = { chain ->
                frame.pop()
                val owner = chain.thisObject ?: return@hookGuarded
                val event = chain.getArg(0) as? MotionEvent ?: return@hookGuarded
                if (event.actionMasked == MotionEvent.ACTION_UP || event.actionMasked == MotionEvent.ACTION_CANCEL ||
                    event.pointerCount != 1
                ) {
                    synchronized(gestures) { gestures.remove(owner) }
                }
            })
        r.hookGuarded("back:haptic-scope", update,
            before = { chain ->
                feedback.push(Feedback(chain.thisObject as View, scheme(false), false))
                true
            },
            after = { feedback.pop() })
        r.hookGuarded("back:haptic-panel", updatePanel,
            before = { chain ->
                feedback.push(Feedback(panelView.invoke(chain.thisObject) as View, scheme(true), true))
                true
            },
            after = { feedback.pop() })
        r.hookBefore("back:haptic-view", perform) { chain ->
            val current = feedback.peek() ?: return@hookBefore
            val effect = chain.getArg(0) as Int
            if (emitting.get() == true || current.view !== chain.thisObject || !current.nativeAosp ||
                current.scheme != 1 || effect !in 23..24
            ) return@hookBefore
            // ColorOS 只有一次激活脉冲，这里不额外补 AOSP 的取消脉冲
            if (effect == HapticFeedbackConstants.GESTURE_THRESHOLD_DEACTIVATE || emit(current.view, false)) {
                chain.setResult(true)
            }
        }
        methods.forEach { method ->
            r.hookBefore("back:haptic:$method", method) { chain ->
                val current = feedback.peek() ?: return@hookBefore
                if (emitting.get() == true || current.nativeAosp || current.scheme != 0) return@hookBefore
                if (emit(current.view, true)) chain.setResult(null)
            }
        }
        (methods + listOf(input, update, updatePanel, perform)).forEach { r.deoptimize(it) }
        r.info("Native back haptic scheme follows ${NativeOptions.K_BACK_PANEL}")
    }

    private fun scheme(nativeAosp: Boolean): Int {
        val configured = frame.peek()?.haptics ?: if (r.enabled(NativeOptions.K_BACK_PANEL)) 0 else 1
        return BackGestureRules.haptics(configured, nativeAosp)
    }

    private fun emit(view: View, aosp: Boolean): Boolean {
        if (!view.isAttachedToWindow || !view.isHapticFeedbackEnabled ||
            Settings.System.getInt(view.context.contentResolver, Settings.System.HAPTIC_FEEDBACK_ENABLED, 1) == 0
        ) return false
        val previous = emitting.get()
        emitting.set(true)
        return try {
            if (aosp) view.performHapticFeedback(HapticFeedbackConstants.GESTURE_THRESHOLD_ACTIVATE)
            else {
                nativeFeedback.invoke(getHelper.invoke(null, view.context))
                true
            }
        } catch (error: Exception) {
            r.error("Native back haptic feedback unavailable", error)
            false
        } finally {
            if (previous == null) emitting.remove() else emitting.set(previous)
        }
    }
}
