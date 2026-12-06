package com.panl.hook.plugin.tuner.coe

import android.view.MotionEvent
import android.view.View
import android.widget.EdgeEffect
import com.panl.hook.plugin.tuner.AppCtx
import com.panl.hook.plugin.tuner.amalor.NativeRuntime
import java.util.WeakHashMap

/**
 * one.dot.couiexpressive.hooks.widget.OverscrollHook 的移植版（老式 Xposed API）。
 *
 * 对下面 5 个类（存在才挂）各挂 6 个方法，方法一律用 getDeclaredMethod（与 COE 的 j92.c 一致，
 * 找不到就整组跳过）：
 *   androidx.recyclerview.widget.RecyclerView
 *   androidx.recyclerview.widget.COUIRecyclerView
 *   com.coui.appcompat.recyclerview.COUIRecyclerView
 *   com.coui.appcompat.grid.COUIPercentWidthRecyclerView
 *   com.oplus.widget.OplusRecyclerView
 *
 *   #onAttachedToWindow()                                   after
 *   #setOverScrollEnable(boolean)                           before（强制 false）
 *   #performFeedback()                                      before（短路返回 null）
 *   #scrollByInternal(int, int, MotionEvent)                after
 *   #onTouchEvent(MotionEvent)                              after
 *   #fling(int, int)                                        after
 */
internal object CoeOverscrollHook {

    private const val TAG = "OverscrollHook"

    private const val SCROLL_STATE_SETTLING = 2

    private val TARGET_CLASSES = arrayOf(
        "androidx.recyclerview.widget.RecyclerView",
        "androidx.recyclerview.widget.COUIRecyclerView",
        "com.coui.appcompat.recyclerview.COUIRecyclerView",
        "com.coui.appcompat.grid.COUIPercentWidthRecyclerView",
        "com.oplus.widget.OplusRecyclerView",
    )

    private val GLOW_FIELDS = arrayOf("mTopGlow", "mBottomGlow", "mLeftGlow", "mRightGlow")

    private val activeFlingers = WeakHashMap<View, Boolean>()

    @JvmStatic
    fun install(loader: ClassLoader) = install(loader, null)

    @JvmStatic
    fun install(loader: ClassLoader, packageName: String?) {
        val pkg = packageName ?: AppCtx.current()?.packageName
        if (pkg == "android" || pkg == "com.android.systemui") return

        val rt = NativeRuntime(loader)
        CoeCardLog.bind(rt)

        var matched = 0
        for (className in TARGET_CLASSES) {
            val cls = runCatching { rt.type(className) }.getOrNull() ?: continue
            matched++
            val tag = className.substringAfterLast('.')
            safeHook { hookAttachedToWindow(rt, cls, tag) }
            safeHook { hookSetOverScrollEnable(rt, cls, tag) }
            safeHook { hookPerformFeedback(rt, cls, tag) }
            safeHook { hookScrollByInternal(rt, cls, tag) }
            safeHook { hookOnTouchEvent(rt, cls, tag) }
            safeHook { hookFling(rt, cls, tag) }
        }
        CoeCardLog.info(TAG, "install-summary", "package=$pkg matchedClasses=$matched/${TARGET_CLASSES.size}")
    }

    private fun safeHook(action: () -> Unit) {
        try {
            action()
        } catch (_: Throwable) {
            // COE 的 handleLoadPackage$safeHook：单个钩子失败不影响其它
        }
    }

    // ---------------------------------------------------------------- 各钩子

    private fun hookAttachedToWindow(rt: NativeRuntime, cls: Class<*>, tag: String) {
        val method = cls.getDeclaredMethod("onAttachedToWindow")
        rt.hookAfter("coe.overscroll.$tag.onAttachedToWindow", method) { chain ->
            if (!CoeGates.overscroll()) return@hookAfter
            val target = chain.thisObject ?: return@hookAfter
            runCatching { CoeCardReflect.setFieldValue(target, "mOverScrollEnable", false) }
            runCatching { CoeCardReflect.setFieldValue(target, "mEnableVibrator", false) }
            runCatching { CoeCardReflect.invoke(target, "setOverScrollMode", 1) }
            val factory = runCatching {
                rt.type("androidx.recyclerview.widget.RecyclerView\$EdgeEffectFactory")
            }.getOrNull()
            if (factory != null) {
                runCatching { CoeCardReflect.invoke(target, "setEdgeEffectFactory", factory.newInstance()) }
            }
        }
    }

    private fun hookSetOverScrollEnable(rt: NativeRuntime, cls: Class<*>, tag: String) {
        val method = cls.getDeclaredMethod("setOverScrollEnable", java.lang.Boolean.TYPE)
        rt.hookBefore("coe.overscroll.$tag.setOverScrollEnable", method) { chain ->
            if (!CoeGates.overscroll()) return@hookBefore
            chain.param.args?.set(0, java.lang.Boolean.FALSE)
        }
    }

    private fun hookPerformFeedback(rt: NativeRuntime, cls: Class<*>, tag: String) {
        val method = cls.getDeclaredMethod("performFeedback")
        rt.hookBefore("coe.overscroll.$tag.performFeedback", method) { chain ->
            if (!CoeGates.overscroll()) return@hookBefore
            chain.setResult(null)
        }
    }

    private fun hookScrollByInternal(rt: NativeRuntime, cls: Class<*>, tag: String) {
        val method = cls.getDeclaredMethod(
            "scrollByInternal",
            Integer.TYPE,
            Integer.TYPE,
            MotionEvent::class.java,
        )
        rt.hookAfter("coe.overscroll.$tag.scrollByInternal", method) { chain ->
            if (!CoeGates.overscroll()) return@hookAfter
            val event = chain.getArg(2) as? MotionEvent ?: return@hookAfter
            val view = chain.thisObject as? View ?: return@hookAfter
            var dx = (chain.getArg(0) as Number).toInt()
            var dy = (chain.getArg(1) as Number).toInt()
            val pair = CoeCardReflect.fieldValue(view, "mReusableIntPair") as IntArray
            dx -= pair[0]
            dy -= pair[1]
            if (dx == 0 && dy == 0) return@hookAfter

            val y = event.y
            val x = event.x
            var pulled = false

            if (dy < 0 && !view.canScrollVertically(-1)) {
                CoeCardReflect.invoke(view, "ensureTopGlow")
                val topGlow = CoeCardReflect.fieldValue(view, "mTopGlow") as? EdgeEffect
                if (topGlow != null) {
                    topGlow.onPull(-dy.toFloat() / view.height, 1f - x / view.width)
                    pulled = true
                }
            } else if (dy > 0 && !view.canScrollVertically(1)) {
                CoeCardReflect.invoke(view, "ensureBottomGlow")
                val bottomGlow = CoeCardReflect.fieldValue(view, "mBottomGlow") as? EdgeEffect
                if (bottomGlow != null) {
                    bottomGlow.onPull(dy.toFloat() / view.height, x / view.width)
                    pulled = true
                }
            }

            if (dx < 0 && !view.canScrollHorizontally(-1)) {
                CoeCardReflect.invoke(view, "ensureLeftGlow")
                val leftGlow = CoeCardReflect.fieldValue(view, "mLeftGlow") as? EdgeEffect
                if (leftGlow != null) {
                    leftGlow.onPull(-dx.toFloat() / view.width, y / view.height)
                    pulled = true
                }
            } else if (dx > 0 && !view.canScrollHorizontally(1)) {
                CoeCardReflect.invoke(view, "ensureRightGlow")
                val rightGlow = CoeCardReflect.fieldValue(view, "mRightGlow") as? EdgeEffect
                if (rightGlow != null) {
                    rightGlow.onPull(dx.toFloat() / view.width, 1f - y / view.height)
                    pulled = true
                }
            }

            if (pulled) view.postInvalidateOnAnimation()
        }
    }

    private fun hookOnTouchEvent(rt: NativeRuntime, cls: Class<*>, tag: String) {
        val method = cls.getDeclaredMethod("onTouchEvent", MotionEvent::class.java)
        rt.hookAfter("coe.overscroll.$tag.onTouchEvent", method) { chain ->
            if (!CoeGates.overscroll()) return@hookAfter
            val event = chain.getArg(0) as? MotionEvent ?: return@hookAfter
            val action = event.actionMasked
            if (action != MotionEvent.ACTION_UP && action != MotionEvent.ACTION_CANCEL) return@hookAfter
            val view = chain.thisObject as? View ?: return@hookAfter
            var released = false
            for (field in GLOW_FIELDS) {
                val glow = runCatching { CoeCardReflect.fieldValue(view, field) }.getOrNull() as? EdgeEffect
                if (glow != null) {
                    glow.onRelease()
                    released = true
                }
            }
            if (released) view.postInvalidateOnAnimation()
        }
    }

    private fun hookFling(rt: NativeRuntime, cls: Class<*>, tag: String) {
        val method = cls.getDeclaredMethod("fling", Integer.TYPE, Integer.TYPE)
        rt.hookAfter("coe.overscroll.$tag.fling", method) { chain ->
            if (!CoeGates.overscroll()) return@hookAfter
            val view = chain.thisObject as? View ?: return@hookAfter
            val velX = (chain.getArg(0) as Number).toInt()
            val velY = (chain.getArg(1) as Number).toInt()
            synchronized(activeFlingers) {
                if (activeFlingers[view] == true) return@hookAfter
                activeFlingers[view] = true
            }
            view.postOnAnimation(FlingObserver(view, velX, velY))
        }
    }

    // ---------------------------------------------------------------- fling 观察者

    private class FlingObserver(
        private val rv: View,
        private val velX: Int,
        private val velY: Int,
    ) : Runnable {

        private var lastVelocityX: Float = Math.abs(velX).toFloat()
        private var lastVelocityY: Float = Math.abs(velY).toFloat()

        override fun run() {
            try {
                val canScrollUp = rv.canScrollVertically(-1)
                val canScrollDown = rv.canScrollVertically(1)
                val canScrollLeft = rv.canScrollHorizontally(-1)
                val canScrollRight = rv.canScrollHorizontally(1)

                try {
                    val flinger = CoeCardReflect.fieldValue(rv, "mViewFlinger")
                    val scroller = CoeCardReflect.fieldValue(flinger, "mOverScroller")
                    val velocity = CoeCardReflect.invoke(scroller, "getCurrVelocity") as Float
                    if (velocity > 0f) {
                        lastVelocityY = velocity
                        lastVelocityX = velocity
                    }
                } catch (_: Throwable) {
                    // COE 里这段是独立的空 catch
                }

                var pulled = false

                if (velY < 0 && !canScrollUp) {
                    CoeCardReflect.invoke(rv, "ensureTopGlow")
                    val topGlow = CoeCardReflect.fieldValue(rv, "mTopGlow") as? EdgeEffect
                    topGlow?.onAbsorb(lastVelocityY.toInt())
                    pulled = true
                } else if (velY > 0 && !canScrollDown) {
                    CoeCardReflect.invoke(rv, "ensureBottomGlow")
                    val bottomGlow = CoeCardReflect.fieldValue(rv, "mBottomGlow") as? EdgeEffect
                    bottomGlow?.onAbsorb(lastVelocityY.toInt())
                    pulled = true
                }

                if (velX < 0 && !canScrollLeft) {
                    CoeCardReflect.invoke(rv, "ensureLeftGlow")
                    val leftGlow = CoeCardReflect.fieldValue(rv, "mLeftGlow") as? EdgeEffect
                    leftGlow?.onAbsorb(lastVelocityX.toInt())
                    pulled = true
                } else if (velX > 0 && !canScrollRight) {
                    CoeCardReflect.invoke(rv, "ensureRightGlow")
                    val rightGlow = CoeCardReflect.fieldValue(rv, "mRightGlow") as? EdgeEffect
                    rightGlow?.onAbsorb(lastVelocityX.toInt())
                    pulled = true
                }

                if (pulled) {
                    rv.postInvalidateOnAnimation()
                    synchronized(activeFlingers) { activeFlingers.remove(rv) }
                } else {
                    val scrollState = (CoeCardReflect.invoke(rv, "getScrollState") as Number).toInt()
                    if (scrollState != SCROLL_STATE_SETTLING) {
                        synchronized(activeFlingers) { activeFlingers.remove(rv) }
                    } else {
                        rv.postOnAnimation(this)
                    }
                }
            } catch (_: Throwable) {
                synchronized(activeFlingers) { activeFlingers.remove(rv) }
            }
        }
    }
}
