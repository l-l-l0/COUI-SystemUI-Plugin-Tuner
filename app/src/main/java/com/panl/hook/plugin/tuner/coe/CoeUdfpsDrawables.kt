package com.panl.hook.plugin.tuner.coe

import android.animation.Animator
import android.animation.AnimatorListenerAdapter
import android.animation.ValueAnimator
import android.content.Context
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.ColorFilter
import android.graphics.ColorSpace
import android.graphics.DashPathEffect
import android.graphics.Matrix
import android.graphics.Paint
import android.graphics.Path
import android.graphics.PixelFormat
import android.graphics.RadialGradient
import android.graphics.Rect
import android.graphics.Shader
import android.graphics.drawable.Drawable
import android.os.Handler
import android.os.Looper
import android.view.View
import android.view.WindowManager
import kotlin.math.hypot
import kotlin.math.min

/**
 * StockUdfpsIconHook 里的数据类与自定义绘制，全部按反编译代码内联重写：
 * GlowSpec / GlowGeometry / PressShaderKey / AodPressGlowState /
 * StockFingerprintDrawable / AodPressGlowDrawable / PressedIlluminationDrawable /
 * GlowOverlayView / UdfpsGlowOverlay。
 *
 * 没有任何一处依赖 COE 自己的 APK 资源：图标是 Canvas + Path 画的，颜色取 android 包主题色。
 */

// ---------------------------------------------------------------- 数据类

internal data class CoeGlowSpec(
    val centerX: Float,
    val centerY: Float,
    val baseRadius: Float,
    val successIntroColor: Int,
    val successColor: Int,
    val successAlphaScale: Float,
)

internal data class CoeGlowGeometry(
    val centerX: Float,
    val centerY: Float,
    val baseRadius: Float,
)

internal data class CoePressShaderKey(
    val centerX: Float,
    val centerY: Float,
    val baseRadius: Float,
)

/** AOD 下按下发光期间，被临时改成全屏窗口的 pressedIcon 的原始窗口参数。 */
internal class CoeAodPressGlowState(
    val originalWidth: Int,
    val originalHeight: Int,
    val originalX: Int,
    val originalY: Int,
    val originalGravity: Int,
    val originalHorizontalMargin: Float,
    val originalVerticalMargin: Float,
    val originalCutoutMode: Int,
    val originalAlpha: Float,
    val hiddenVisibility: Int?,
    val originalBackground: Drawable?,
    val drawable: CoeAodPressGlowDrawable,
) {
    var animator: ValueAnimator? = null
}

// ---------------------------------------------------------------- 指纹图标

/**
 * 替换 SystemUI 原生指纹图标的自绘 Drawable。
 *
 * 常态：直径 64dp 的圆底 + 3dp 圆头描边的指纹线条；
 * AOD / 息屏：底色淡出，线条变成 2dp 虚线并过渡到白色。
 */
internal class CoeStockFingerprintDrawable(
    private val context: Context,
    outlineOnly: Boolean,
    dark: Boolean,
) : Drawable() {

    private val density = context.resources.displayMetrics.density
    private val sourcePath: Path = CoeSvgPath.parse(CoeUdfpsConst.FINGERPRINT_PATH_DATA)
    private val drawPath = Path()
    private val matrix = Matrix()

    private val backgroundPaint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
        style = Paint.Style.FILL
    }
    private val solidPaint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
        style = Paint.Style.STROKE
        strokeCap = Paint.Cap.ROUND
        strokeJoin = Paint.Join.ROUND
    }
    private val dashedPaint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
        style = Paint.Style.STROKE
        strokeCap = Paint.Cap.ROUND
        strokeJoin = Paint.Join.ROUND
    }

    private val intrinsicSize = (density * CoeUdfpsConst.ICON_SIZE_DP).toInt().coerceAtLeast(1)

    private var lightBackgroundColor = CoeUdfpsSystemColors.color(
        context, CoeUdfpsConst.LIGHT_BACKGROUND, CoeUdfpsConst.LIGHT_BACKGROUND,
    )
    private var darkBackgroundColor = CoeUdfpsSystemColors.color(
        context, CoeUdfpsConst.DARK_BACKGROUND, CoeUdfpsConst.DARK_BACKGROUND,
    )
    private var lightForegroundColor = CoeUdfpsSystemColors.color(
        context, CoeUdfpsConst.LIGHT_FOREGROUND, CoeUdfpsConst.LIGHT_FOREGROUND,
    )
    private var darkForegroundColor = CoeUdfpsSystemColors.color(
        context, CoeUdfpsConst.DARK_FOREGROUND, CoeUdfpsConst.DARK_FOREGROUND,
    )

    var outlineOnly: Boolean = outlineOnly
        private set
    var dark: Boolean = dark
        private set

    private var outlineProgress = if (outlineOnly) 1f else 0f
    private var backgroundColor = backgroundColorFor(dark)
    private var normalForegroundColor = foregroundColorFor(dark)
    private var drawableAlpha = 255

    private var pressed = false
    private var squareSize = 0f
    private var centerX = 0f
    private var centerY = 0f
    private var backgroundRadius = 0f
    private var normalStrokeWidth = 0f
    private var aodStrokeWidth = 0f

    private var transitionAnimator: ValueAnimator? = null

    private fun backgroundColorFor(dark: Boolean): Int =
        if (dark) darkBackgroundColor else lightBackgroundColor

    private fun foregroundColorFor(dark: Boolean): Int =
        if (dark) darkForegroundColor else lightForegroundColor

    private fun modulatedAlpha(color: Int, factor: Float): Int = coeUdfpsClampInt(
        (coeUdfpsClampFloat(factor, 0f, 1f) * ((Color.alpha(color) * drawableAlpha) / 255)).toInt(),
        0,
        255,
    )

    /** 主题色变了（壁纸换色 / 深浅色切换）就返回 true。 */
    private fun refreshPalette(): Boolean {
        val lightBackground = CoeUdfpsSystemColors.color(
            context, CoeUdfpsConst.LIGHT_BACKGROUND, CoeUdfpsConst.LIGHT_BACKGROUND,
        )
        val darkBackground = CoeUdfpsSystemColors.color(
            context, CoeUdfpsConst.DARK_BACKGROUND, CoeUdfpsConst.DARK_BACKGROUND,
        )
        val lightForeground = CoeUdfpsSystemColors.color(
            context, CoeUdfpsConst.LIGHT_FOREGROUND, CoeUdfpsConst.LIGHT_FOREGROUND,
        )
        val darkForeground = CoeUdfpsSystemColors.color(
            context, CoeUdfpsConst.DARK_FOREGROUND, CoeUdfpsConst.DARK_FOREGROUND,
        )
        val changed = lightBackgroundColor != lightBackground ||
            darkBackgroundColor != darkBackground ||
            lightForegroundColor != lightForeground ||
            darkForegroundColor != darkForeground
        lightBackgroundColor = lightBackground
        darkBackgroundColor = darkBackground
        lightForegroundColor = lightForeground
        darkForegroundColor = darkForeground
        return changed
    }

    override fun draw(canvas: Canvas) {
        if (pressed || squareSize <= 0f) return
        val p = coeUdfpsClampFloat(outlineProgress, 0f, 1f)
        val surface = 1f - p
        if (surface > 0f) {
            backgroundPaint.color = backgroundColor
            backgroundPaint.alpha = modulatedAlpha(backgroundColor, surface)
            canvas.drawCircle(centerX, centerY, backgroundRadius, backgroundPaint)
        }
        val blended = coeUdfpsBlendArgb(normalForegroundColor, -1, p)
        val strokeWidth = coeUdfpsLerp(normalStrokeWidth, aodStrokeWidth, p)
        solidPaint.color = blended
        solidPaint.strokeWidth = strokeWidth
        solidPaint.alpha = modulatedAlpha(blended, surface)
        if (solidPaint.alpha > 0) {
            canvas.drawPath(drawPath, solidPaint)
        }
        dashedPaint.color = blended
        dashedPaint.strokeWidth = strokeWidth
        dashedPaint.alpha = modulatedAlpha(blended, p)
        if (dashedPaint.alpha > 0) {
            canvas.drawPath(drawPath, dashedPaint)
        }
    }

    override fun getAlpha(): Int = drawableAlpha

    override fun setAlpha(alpha: Int) {
        val clamped = coeUdfpsClampInt(alpha, 0, 255)
        if (drawableAlpha == clamped) return
        drawableAlpha = clamped
        invalidateSelf()
    }

    override fun setColorFilter(colorFilter: ColorFilter?) {
        backgroundPaint.colorFilter = colorFilter
        solidPaint.colorFilter = colorFilter
        dashedPaint.colorFilter = colorFilter
        invalidateSelf()
    }

    @Deprecated("Deprecated in Java")
    override fun getOpacity(): Int = PixelFormat.TRANSLUCENT

    override fun getIntrinsicWidth(): Int = intrinsicSize

    override fun getIntrinsicHeight(): Int = intrinsicSize

    override fun onBoundsChange(bounds: Rect) {
        super.onBoundsChange(bounds)
        squareSize = min(bounds.width(), bounds.height()).toFloat()
        centerX = bounds.exactCenterX()
        centerY = bounds.exactCenterY()
        backgroundRadius = min(squareSize, density * CoeUdfpsConst.BACKGROUND_DIAMETER_DP) /
            CoeUdfpsConst.AOD_STROKE_WIDTH
        val scale = (squareSize / CoeUdfpsConst.VIEWPORT_SIZE) * CoeUdfpsConst.FOREGROUND_SCALE
        matrix.reset()
        matrix.setScale(scale, scale)
        val half = 36f * scale
        matrix.postTranslate(centerX - half, centerY - half)
        drawPath.reset()
        sourcePath.transform(matrix, drawPath)
        normalStrokeWidth = CoeUdfpsConst.NORMAL_STROKE_WIDTH * scale
        aodStrokeWidth = CoeUdfpsConst.AOD_STROKE_WIDTH * scale
        dashedPaint.pathEffect = DashPathEffect(
            floatArrayOf(
                CoeUdfpsConst.AOD_DASH_LENGTH * scale,
                CoeUdfpsConst.AOD_DASH_GAP * scale,
            ),
            0f,
        )
    }

    fun setPressed(value: Boolean) {
        if (pressed == value) return
        pressed = value
        invalidateSelf()
    }

    /**
     * @param outlineOnly 目标状态是否 AOD 描边样式
     * @param dark 目标状态是否深色
     * @param animate 是否走 420ms 的过渡动画
     * @param refresh 是否重新取一次主题色
     */
    fun transitionTo(outlineOnly: Boolean, dark: Boolean, animate: Boolean, refresh: Boolean) {
        val paletteChanged = refresh && refreshPalette()
        if (this.outlineOnly == outlineOnly && this.dark == dark && !paletteChanged) return
        this.outlineOnly = outlineOnly
        this.dark = dark
        val targetProgress = if (outlineOnly) 1f else 0f
        val targetBackground = backgroundColorFor(dark)
        val targetForeground = foregroundColorFor(dark)
        transitionAnimator?.cancel()
        if (!animate || callback == null) {
            outlineProgress = targetProgress
            backgroundColor = targetBackground
            normalForegroundColor = targetForeground
            invalidateSelf()
            return
        }
        val fromProgress = outlineProgress
        val fromBackground = backgroundColor
        val fromForeground = normalForegroundColor
        val animator = ValueAnimator.ofFloat(0f, 1f).apply {
            duration = CoeUdfpsConst.STATE_TRANSITION_DURATION_MS
            interpolator = CoeUdfpsConst.STATE_TRANSITION_INTERPOLATOR
            addUpdateListener { source ->
                val value = source.animatedValue as Float
                outlineProgress = coeUdfpsLerp(fromProgress, targetProgress, value)
                backgroundColor = coeUdfpsBlendArgb(fromBackground, targetBackground, value)
                normalForegroundColor = coeUdfpsBlendArgb(fromForeground, targetForeground, value)
                invalidateSelf()
            }
            addListener(object : AnimatorListenerAdapter() {
                override fun onAnimationEnd(animation: Animator) {
                    if (transitionAnimator === animation) transitionAnimator = null
                }
            })
        }
        animator.start()
        transitionAnimator = animator
    }
}

// ---------------------------------------------------------------- AOD 按下发光

/** AOD 下把 pressedIcon 临时铺满全屏后画的白色径向光晕。 */
internal class CoeAodPressGlowDrawable(spec: CoeGlowSpec) : Drawable() {

    private val paint = Paint(Paint.ANTI_ALIAS_FLAG)
    private val shaderMatrix = Matrix()
    private var spec = spec
    private var shader: RadialGradient = createShader(spec)
    private var drawableAlpha = 255
    private var progressValue = 0f

    val progress: Float get() = progressValue

    private fun createShader(spec: CoeGlowSpec): RadialGradient = RadialGradient(
        spec.centerX,
        spec.centerY,
        spec.baseRadius * CoeUdfpsConst.PRESS_GLOW_RADIUS_MULTIPLIER,
        intArrayOf(
            Color.argb(50, 255, 255, 255),
            Color.argb(44, 255, 255, 255),
            Color.argb(32, 255, 255, 255),
            Color.argb(8, 255, 255, 255),
            0,
        ),
        floatArrayOf(0f, 0.42f, 0.68f, 0.86f, 1f),
        Shader.TileMode.CLAMP,
    )

    override fun draw(canvas: Canvas) {
        if (progressValue <= 0f) return
        shaderMatrix.reset()
        shaderMatrix.setScale(progressValue, progressValue, spec.centerX, spec.centerY)
        shader.setLocalMatrix(shaderMatrix)
        paint.shader = shader
        paint.alpha = drawableAlpha
        canvas.drawCircle(
            spec.centerX,
            spec.centerY,
            spec.baseRadius * CoeUdfpsConst.PRESS_GLOW_RADIUS_MULTIPLIER * progressValue,
            paint,
        )
    }

    override fun getAlpha(): Int = drawableAlpha

    override fun setAlpha(alpha: Int) {
        val clamped = coeUdfpsClampInt(alpha, 0, 255)
        if (drawableAlpha == clamped) return
        drawableAlpha = clamped
        invalidateSelf()
    }

    override fun setColorFilter(colorFilter: ColorFilter?) {
        paint.colorFilter = colorFilter
        invalidateSelf()
    }

    @Deprecated("Deprecated in Java")
    override fun getOpacity(): Int = PixelFormat.TRANSLUCENT

    fun setProgress(value: Float) {
        val clamped = coeUdfpsClampFloat(value, 0f, 1f)
        if (progressValue == clamped) return
        progressValue = clamped
        invalidateSelf()
    }

    fun updateSpec(newSpec: CoeGlowSpec) {
        if (spec == newSpec) return
        spec = newSpec
        shader = createShader(newSpec)
        invalidateSelf()
    }
}

/** HDR 模式下的按下提亮：扩展 sRGB 白色（7.0, 7.0, 7.0）实心圆。 */
internal class CoePressedIlluminationDrawable(context: Context) : Drawable() {

    private val diameter = context.resources.displayMetrics.density * CoeUdfpsConst.BACKGROUND_DIAMETER_DP
    private val paint = Paint(Paint.ANTI_ALIAS_FLAG).apply {
        style = Paint.Style.FILL
        setColor(
            Color.pack(
                CoeUdfpsConst.HDR_WHITE_COMPONENT,
                CoeUdfpsConst.HDR_WHITE_COMPONENT,
                CoeUdfpsConst.HDR_WHITE_COMPONENT,
                1.0f,
                ColorSpace.get(ColorSpace.Named.EXTENDED_SRGB),
            ),
        )
    }
    private var drawableAlpha = 255

    override fun draw(canvas: Canvas) {
        paint.alpha = drawableAlpha
        val currentBounds = bounds
        canvas.drawCircle(
            currentBounds.exactCenterX(),
            currentBounds.exactCenterY(),
            min(diameter, min(currentBounds.width(), currentBounds.height()).toFloat()) /
                CoeUdfpsConst.AOD_STROKE_WIDTH,
            paint,
        )
    }

    override fun getAlpha(): Int = drawableAlpha

    override fun setAlpha(alpha: Int) {
        val clamped = coeUdfpsClampInt(alpha, 0, 255)
        if (drawableAlpha == clamped) return
        drawableAlpha = clamped
        invalidateSelf()
    }

    override fun setColorFilter(colorFilter: ColorFilter?) {
        paint.colorFilter = colorFilter
        invalidateSelf()
    }

    @Deprecated("Deprecated in Java")
    override fun getOpacity(): Int = PixelFormat.TRANSLUCENT
}

// ---------------------------------------------------------------- 悬浮窗里的光晕 View

internal class CoeGlowOverlayView(
    context: Context,
    private val onEffectHidden: (View) -> Unit,
) : View(context) {

    private val pressPaint = Paint(Paint.ANTI_ALIAS_FLAG)
    private val successIntroPaint = Paint(Paint.ANTI_ALIAS_FLAG)
    private val successMonetPaint = Paint(Paint.ANTI_ALIAS_FLAG)
    private val shaderMatrix = Matrix()

    private var spec = CoeGlowSpec(0f, 0f, 1f, -1, -1, 1f)
    private var endRadius = 1f
    private var mode = CoeUdfpsConst.MODE_IDLE
    private var pressProgress = 0f
    private var successProgress = 0f

    private var pressAnimator: ValueAnimator? = null
    private var successAnimator: ValueAnimator? = null
    private var pressShader: RadialGradient? = null
    private var pressShaderKey: CoePressShaderKey? = null
    private var successIntroShader: RadialGradient? = null
    private var successMonetShader: RadialGradient? = null
    private var successShaderSpec: CoeGlowSpec? = null

    init {
        setBackgroundColor(0)
        visibility = View.GONE
    }

    private fun colorWithAlpha(color: Int, alpha: Int): Int = Color.argb(
        coeUdfpsClampInt(alpha, 0, 255),
        Color.red(color),
        Color.green(color),
        Color.blue(color),
    )

    private fun createSuccessSurfaceShader(color: Int, alphaScale: Float): RadialGradient {
        fun scaledAlpha(base: Int): Int {
            val scale = if (alphaScale < 0f) 0f else alphaScale
            return coeUdfpsClampInt((base * scale).toInt(), 0, 255)
        }
        return RadialGradient(
            spec.centerX,
            spec.centerY,
            endRadius,
            intArrayOf(
                colorWithAlpha(color, scaledAlpha(4)),
                colorWithAlpha(color, scaledAlpha(24)),
                colorWithAlpha(color, scaledAlpha(40)),
                colorWithAlpha(color, scaledAlpha(44)),
                colorWithAlpha(color, scaledAlpha(8)),
                0,
            ),
            floatArrayOf(0f, 0.42f, 0.58f, 0.72f, 0.86f, 1f),
            Shader.TileMode.CLAMP,
        )
    }

    private fun ensurePressShader() {
        if (width <= 0 || height <= 0 || spec.baseRadius <= 0f) return
        val key = CoePressShaderKey(spec.centerX, spec.centerY, spec.baseRadius)
        if (pressShader == null || pressShaderKey != key) {
            pressShader = RadialGradient(
                spec.centerX,
                spec.centerY,
                spec.baseRadius * CoeUdfpsConst.PRESS_GLOW_RADIUS_MULTIPLIER,
                intArrayOf(
                    colorWithAlpha(-1, 50),
                    colorWithAlpha(-1, 44),
                    colorWithAlpha(-1, 32),
                    colorWithAlpha(-1, 8),
                    0,
                ),
                floatArrayOf(0f, 0.42f, 0.68f, 0.86f, 1f),
                Shader.TileMode.CLAMP,
            )
            pressShaderKey = key
        }
    }

    private fun ensureSuccessShaders() {
        if (width <= 0 || height <= 0 || spec.baseRadius <= 0f) return
        if (successIntroShader == null || successMonetShader == null || successShaderSpec != spec) {
            endRadius = hypot(
                maxOf(spec.centerX, width - spec.centerX),
                maxOf(spec.centerY, height - spec.centerY),
            ) * CoeUdfpsConst.SUCCESS_RADIUS_OVERSHOOT
            successIntroShader = createSuccessSurfaceShader(spec.successIntroColor, spec.successAlphaScale)
            successMonetShader = createSuccessSurfaceShader(spec.successColor, spec.successAlphaScale)
            successShaderSpec = spec
        }
    }

    private fun invalidatePressRegion() {
        val reach = spec.baseRadius * CoeUdfpsConst.PRESS_GLOW_RADIUS_MULTIPLIER +
            CoeUdfpsConst.AOD_STROKE_WIDTH
        invalidate(
            (spec.centerX - reach).toInt(),
            (spec.centerY - reach).toInt(),
            (spec.centerX + reach).toInt() + 1,
            (spec.centerY + reach).toInt() + 1,
        )
    }

    private fun cancelPressAnimator() {
        val animator = pressAnimator
        pressAnimator = null
        animator?.cancel()
    }

    private fun cancelSuccessAnimator() {
        val animator = successAnimator
        successAnimator = null
        animator?.cancel()
    }

    private fun animatePressTo(target: Float) {
        cancelPressAnimator()
        val expanding = target > pressProgress
        val animator = ValueAnimator.ofFloat(pressProgress, target).apply {
            duration = if (expanding) {
                CoeUdfpsConst.PRESS_GLOW_EXPAND_DURATION_MS
            } else {
                CoeUdfpsConst.PRESS_GLOW_RETRACT_DURATION_MS
            }
            interpolator = if (expanding) {
                CoeUdfpsConst.PRESS_GLOW_EXPAND_INTERPOLATOR
            } else {
                CoeUdfpsConst.PRESS_GLOW_RETRACT_INTERPOLATOR
            }
            addUpdateListener { source ->
                pressProgress = source.animatedValue as Float
                invalidatePressRegion()
            }
            addListener(object : AnimatorListenerAdapter() {
                override fun onAnimationEnd(animation: Animator) {
                    if (pressAnimator !== animation) return
                    pressAnimator = null
                    if (target <= 0f && mode == CoeUdfpsConst.MODE_PRESS) {
                        pressProgress = 0f
                        mode = CoeUdfpsConst.MODE_IDLE
                        visibility = View.GONE
                        onEffectHidden(this@CoeGlowOverlayView)
                    }
                }
            })
        }
        pressAnimator = animator
        animator.start()
    }

    private fun drawPressGlow(canvas: Canvas, progress: Float, alphaScale: Float) {
        val shader = pressShader ?: return
        val p = coeUdfpsClampFloat(progress, 0f, 1f)
        if (p <= 0f) return
        shaderMatrix.reset()
        shaderMatrix.setScale(p, p, spec.centerX, spec.centerY)
        shader.setLocalMatrix(shaderMatrix)
        pressPaint.shader = shader
        pressPaint.alpha = (coeUdfpsClampFloat(alphaScale, 0f, 1f) * 255f).toInt()
        canvas.drawCircle(
            spec.centerX,
            spec.centerY,
            spec.baseRadius * CoeUdfpsConst.PRESS_GLOW_RADIUS_MULTIPLIER * p,
            pressPaint,
        )
    }

    private fun drawSuccessGlow(canvas: Canvas) {
        if (endRadius <= 0f) return
        val introShader = successIntroShader ?: return
        val monetShader = successMonetShader ?: return
        val p = coeUdfpsClampFloat(successProgress, 0f, 1f)
        val glow = CoeUdfpsConst.SUCCESS_GLOW_INTERPOLATOR.getInterpolation(p)
        val colorMix = coeUdfpsClampFloat(p / CoeUdfpsConst.SUCCESS_COLOR_TRANSITION_END, 0f, 1f)
        val intro = CoeUdfpsConst.SUCCESS_INTRO_INTERPOLATOR.getInterpolation(
            coeUdfpsClampFloat(p / CoeUdfpsConst.SUCCESS_SURFACE_INTRO_END, 0f, 1f),
        )
        val fade = 1f - CoeUdfpsConst.SUCCESS_FADE_INTERPOLATOR.getInterpolation(
            coeUdfpsClampFloat((p - CoeUdfpsConst.SUCCESS_FADE_START) / 0.7f, 0f, 1f),
        )
        val radius = coeUdfpsLerp(
            spec.baseRadius * CoeUdfpsConst.SUCCESS_START_RADIUS_MULTIPLIER,
            endRadius,
            glow,
        )
        val scale = radius / endRadius
        shaderMatrix.reset()
        shaderMatrix.setScale(scale, scale, spec.centerX, spec.centerY)

        successIntroPaint.shader = introShader
        successIntroPaint.alpha = coeUdfpsClampInt(((1f - colorMix) * 255f * intro * fade).toInt(), 0, 255)
        if (successIntroPaint.alpha > 0) {
            introShader.setLocalMatrix(shaderMatrix)
            canvas.drawCircle(spec.centerX, spec.centerY, radius, successIntroPaint)
        }

        successMonetPaint.shader = monetShader
        successMonetPaint.alpha = coeUdfpsClampInt((255f * colorMix * intro * fade).toInt(), 0, 255)
        if (successMonetPaint.alpha > 0) {
            monetShader.setLocalMatrix(shaderMatrix)
            canvas.drawCircle(spec.centerX, spec.centerY, radius, successMonetPaint)
        }
    }

    override fun onDraw(canvas: Canvas) {
        super.onDraw(canvas)
        when (mode) {
            CoeUdfpsConst.MODE_PRESS -> drawPressGlow(canvas, pressProgress, 1f)
            CoeUdfpsConst.MODE_SUCCESS -> drawSuccessGlow(canvas)
        }
    }

    override fun onSizeChanged(w: Int, h: Int, oldw: Int, oldh: Int) {
        super.onSizeChanged(w, h, oldw, oldh)
        pressShaderKey = null
        successShaderSpec = null
        if (mode == CoeUdfpsConst.MODE_PRESS) ensurePressShader()
        if (mode == CoeUdfpsConst.MODE_SUCCESS) ensureSuccessShaders()
    }

    fun showPress(newSpec: CoeGlowSpec) {
        if (mode == CoeUdfpsConst.MODE_SUCCESS) return
        cancelSuccessAnimator()
        spec = newSpec
        mode = CoeUdfpsConst.MODE_PRESS
        successProgress = 0f
        visibility = View.VISIBLE
        ensurePressShader()
        animatePressTo(1f)
    }

    fun hidePress() {
        if (mode != CoeUdfpsConst.MODE_PRESS) return
        animatePressTo(0f)
    }

    fun showSuccess(newSpec: CoeGlowSpec) {
        if (mode == CoeUdfpsConst.MODE_SUCCESS) return
        cancelSuccessAnimator()
        cancelPressAnimator()
        spec = newSpec
        mode = CoeUdfpsConst.MODE_SUCCESS
        successProgress = 0f
        visibility = View.VISIBLE
        ensureSuccessShaders()
        val animator = ValueAnimator.ofFloat(0f, 1f).apply {
            duration = CoeUdfpsConst.SUCCESS_GLOW_DURATION_MS
            interpolator = CoeUdfpsConst.SUCCESS_TIMELINE_INTERPOLATOR
            addUpdateListener { source ->
                successProgress = source.animatedValue as Float
                invalidate()
            }
            addListener(object : AnimatorListenerAdapter() {
                override fun onAnimationEnd(animation: Animator) {
                    if (successAnimator !== animation) return
                    successAnimator = null
                    pressProgress = 0f
                    mode = CoeUdfpsConst.MODE_IDLE
                    visibility = View.GONE
                    onEffectHidden(this@CoeGlowOverlayView)
                }
            })
        }
        successAnimator = animator
        animator.start()
    }
}

// ---------------------------------------------------------------- 悬浮窗

/** 按下 / 解锁成功光晕的宿主窗口：一个全屏、不可触摸的悬浮窗。 */
internal class CoeUdfpsGlowOverlay(
    private val hook: CoeUdfpsIconHook,
    context: Context,
) {

    private val mainHandler = Handler(Looper.getMainLooper())
    private val windowManager: WindowManager = context.getSystemService(WindowManager::class.java)
    private val view = CoeGlowOverlayView(context) { hidden ->
        hook.requestAodScreenState(hidden, CoeUdfpsConst.AOD_SCREEN_STATE_OFF)
    }
    private var added = false

    private fun onMain(block: () -> Unit) {
        if (Looper.myLooper() == Looper.getMainLooper()) {
            block()
        } else {
            mainHandler.post { block() }
        }
    }

    /** 依次尝试几种窗口类型，全失败就放弃（只记日志）。 */
    fun ensureAdded(): Boolean {
        if (added) return true
        val types = intArrayOf(
            CoeUdfpsConst.WINDOW_TYPE_OPLUS_FINGERPRINT_OVERLAY,
            CoeUdfpsConst.WINDOW_TYPE_MAGNIFICATION_OVERLAY,
            CoeUdfpsConst.WINDOW_TYPE_DISPLAY_OVERLAY,
            CoeUdfpsConst.WINDOW_TYPE_STATUS_BAR_SUB_PANEL,
            CoeUdfpsConst.WINDOW_TYPE_TYPE_APPLICATION_OVERLAY,
        )
        var lastError: Throwable? = null
        for (type in types) {
            val params = WindowManager.LayoutParams(
                -1,
                -1,
                type,
                CoeUdfpsConst.OVERLAY_WINDOW_FLAGS,
                CoeUdfpsConst.OVERLAY_WINDOW_FORMAT,
            )
            params.gravity = CoeUdfpsConst.OVERLAY_WINDOW_GRAVITY
            params.layoutInDisplayCutoutMode = CoeUdfpsConst.AOD_SCREEN_STATE_DOZE
            params.setFitInsetsTypes(0)
            params.setTitle(CoeUdfpsConst.OVERLAY_WINDOW_TITLE)
            try {
                windowManager.addView(view, params)
                added = true
                CoeUdfpsLog.log("glow overlay window added; type=$type")
                return true
            } catch (t: Throwable) {
                lastError = t
            }
        }
        CoeUdfpsLog.log("unable to add glow overlay window", lastError)
        return false
    }

    private fun requestDozeForEffect() {
        if (view.isAttachedToWindow) {
            hook.requestAodScreenState(view, CoeUdfpsConst.AOD_SCREEN_STATE_DOZE)
        } else {
            view.post {
                if (added && view.visibility == View.VISIBLE) {
                    hook.requestAodScreenState(view, CoeUdfpsConst.AOD_SCREEN_STATE_DOZE)
                }
            }
        }
    }

    fun showPress(spec: CoeGlowSpec) = onMain {
        if (ensureAdded()) {
            view.showPress(spec)
            requestDozeForEffect()
        }
    }

    fun showSuccess(spec: CoeGlowSpec) = onMain {
        if (ensureAdded()) {
            view.showSuccess(spec)
            requestDozeForEffect()
        }
    }

    fun hidePress() = onMain {
        if (added) view.hidePress()
    }
}
