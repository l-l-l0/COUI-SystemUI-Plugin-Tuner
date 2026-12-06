package com.panl.hook.plugin.tuner.amalor

/**
 * 移植自 Amalor 的 BackGestureRules / BackGestureRouteSlot（上游注明来自 ONextBox，GPL-3.0）。
 * 逻辑保持一致，只把 libxposed 的 chain 写法换成老式 API 的 before/after。
 */
internal object BackGestureRules {

    fun predictiveRoute(master: Boolean, predictive: Boolean, edge: Int, type: Int, cancelled: Boolean): Boolean =
        master && predictive && edge in 0..1 && type in 2..3 && !cancelled

    fun haptics(configured: Int, nativeAosp: Boolean): Int =
        if (configured in 0..1) configured else if (nativeAosp) 0 else 1

    fun cornerPolicy(resetCurve: Boolean, standardWrite: Boolean): Boolean? = when {
        resetCurve -> true
        standardWrite -> false
        else -> null
    }

    fun closingAlpha(progress: Float): Float =
        if (progress.isFinite()) (1f - 5f * progress.coerceIn(0f, 1f)).coerceIn(0f, 1f) else 1f
}

/** 按对象身份限定作用域的标准圆角写入，不能影响别的 transaction 的厂商行为。 */
internal class BackCornerScope {

    private val target = ThreadLocal<Any?>()

    val active: Boolean get() = target.get() != null

    fun matches(value: Any?): Boolean = value != null && target.get() === value

    fun <T> withTarget(value: Any, action: () -> T): T {
        val previous = target.get()
        target.set(value)
        return try {
            action()
        } finally {
            if (previous == null) target.remove() else target.set(previous)
        }
    }
}

internal class BackGestureRouteSlot<T : Any> {

    private var original: T? = null
    private var selected: T? = null

    fun replace(native: T, replacement: T): T {
        original = native
        selected = replacement
        return replacement
    }

    fun restore(current: T?): T? {
        val restored = if (selected != null && current === selected) original else current
        original = null
        selected = null
        return restored
    }
}
