package com.panl.hook.plugin.tuner.amalor

import android.content.Context
import android.view.SurfaceControl

/**
 * 移植自 Amalor 的 StandardSurfaceCorners（ONextBox，GPL-3.0）。
 *
 * 让预览用的圆角写入走框架真正的圆形圆角分支，并把厂商的平滑曲线关掉。
 * previewRadius / preserveRadius 在原模块里是包住 proceed() 的 ThreadLocal，
 * 这里换成 Scope 栈，由 hookGuarded 的 before/after 成对压弹。
 */
internal class StandardSurfaceCorners(private val r: NativeRuntime) {

    private val transaction = SurfaceControl.Transaction::class.java

    private val setRadius = transaction.getDeclaredMethod(
        "setCornerRadius", SurfaceControl::class.java, Float::class.javaPrimitiveType
    ).apply { isAccessible = true }

    private val extension = runCatching { r.field(transaction, "mTransactionExt") }.getOrNull()

    private val resetCurve = runCatching {
        transaction.getDeclaredMethod(
            "setCornerRadiusExt", SurfaceControl::class.java,
            Float::class.javaPrimitiveType, Float::class.javaPrimitiveType, Int::class.javaPrimitiveType
        ).apply { isAccessible = true }
    }.getOrNull()

    private val windowRadius = r.type("com.android.internal.policy.ScreenDecorationsUtils")
        .getDeclaredMethod("getWindowCornerRadius", Context::class.java)
        .apply { isAccessible = true }

    private val writes = BackCornerScope()
    private val curveResets = BackCornerScope()
    private val previewRadius = Scope<Float>()
    private val preserveRadius = Scope<Boolean>()

    fun install() {
        if (extension != null) {
            val smooth = r.type("android.view.TransactionExtImpl").getDeclaredMethod("isSmoothRadiusOn")
            r.hookResult("back:standard-corner-policy", smooth) { chain, original ->
                BackGestureRules.cornerPolicy(curveResets.matches(chain.thisObject), writes.matches(chain.thisObject))
                    ?: NativeRuntime.KEEP
            }
        }
        // 桌面 SurfaceProperties 即使给的是固定半径也会走 Ext 重载，
        // 预览作用域里的这些调用统一改走标准 setter。
        val setters = listOf(setRadius) + transaction.declaredMethods.filter { it.name == "setCornerRadiusExt" }
        setters.forEach { setter ->
            r.hookBefore("back:standard-corner-write:$setter", setter) { chain ->
                val radius = previewRadius.peek()
                if (writes.active || (radius == null && preserveRadius.peek() != true)) return@hookBefore
                val target = chain.thisObject as SurfaceControl.Transaction
                val surface = chain.getArg(0) as SurfaceControl
                chain.setResult(set(target, surface, radius ?: chain.getArg(1) as Float))
            }
            r.deoptimize(setter)
        }
    }

    fun windowRadius(context: Context): Float? =
        (windowRadius.invoke(null, context) as Float).takeIf { it.isFinite() && it >= 0f }

    fun set(target: SurfaceControl.Transaction, surface: SurfaceControl, radius: Float): Any? {
        if (!surface.isValid) return target
        val owner = extension?.get(target) ?: target
        return writes.withTarget(owner) {
            // 普通 setter 不会清掉已有的厂商图层权重 / 类型，
            // 所以在同一个 transaction 里把它们复位成合成器的圆形默认值。
            if (extension != null && resetCurve != null) curveResets.withTarget(owner) {
                resetCurve.invoke(target, surface, radius, 2f, 0)
            }
            setRadius.invoke(target, surface, radius)
        }
    }

    fun pushPreviewRadius(radius: Float) = previewRadius.push(radius)

    fun popPreviewRadius() = previewRadius.pop()

    /** 交接 / 清理保留自己的半径（包括 0），但不允许重新打开平滑曲线。 */
    fun pushStandardCorners() = preserveRadius.push(true)

    fun popStandardCorners() = preserveRadius.pop()
}
