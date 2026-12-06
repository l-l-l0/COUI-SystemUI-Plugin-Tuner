package com.panl.hook.plugin.tuner.amalor

import android.content.Context
import android.content.res.Configuration
import android.content.res.Resources
import android.graphics.Bitmap
import android.graphics.Canvas
import android.graphics.PorterDuff
import android.graphics.PorterDuffColorFilter
import android.graphics.drawable.GradientDrawable
import android.os.Handler
import android.os.Looper
import android.os.Process
import android.util.LruCache
import android.view.View
import java.lang.reflect.Method
import java.util.WeakHashMap
import java.util.concurrent.Executors

/**
 * 移植自 Amalor 的 LauncherNotificationDotColorHook（ONextBox，GPL-3.0）。
 *
 * 桌面角标（小红点 / 数字角标）改成跟随图标主色：用 MCU 从图标位图取色，
 * 再套 Monet 的 primaryContainer / onPrimaryContainer。
 *
 * 与上游的差异：
 * - 上游把共享圆点 drawable 写死成 `com.android.common.util.f4` 的静态字段（其它 ROM 的混淆名），
 *   这里改成钩 `GradientDrawable.draw(Canvas)`：只在我们包住的绘制作用域里染色，
 *   不依赖混淆类名，也不用猜 drawable 存在哪。
 * - 钩子无条件安装，是否生效由运行时开关判断（与本模块其它移植一致）。
 */
internal class LauncherNotificationDotColorHook(private val r: LauncherRuntime) {

    private val key = NativeOptions.K_LAUNCHER_DOT
    private val rendererName = "com.android.launcher3.icons.OplusDotRenderer"
    private val itemType by lazy { r.type("com.android.launcher3.model.data.ItemInfoWithIcon") }
    private val bitmapInfo by lazy { r.field(itemType, "bitmap") }
    private val iconBitmap by lazy { r.field(r.type("com.android.launcher3.icons.BitmapInfo"), "icon") }
    private val folderType by lazy { r.type("com.android.launcher3.model.data.FolderInfo") }
    private val bubbleType by lazy { r.type("com.android.launcher3.BubbleTextView") }
    private val fastIconType by lazy { r.type("com.android.launcher3.icons.FastBitmapDrawable") }
    private val getBitmap by lazy { fastIconType.getDeclaredMethod("getBitmap") }
    private var launcherContext: Context? = null
    private val main = Handler(Looper.getMainLooper())
    private val bitmapPalettes = WeakHashMap<Bitmap, PaletteEntry>()
    private val filters = LruCache<Int, PorterDuffColorFilter>(128)
    private val drawingSource = Scope<IconSource>()
    private val drawScope = Scope<DrawScope>()
    private val emptySource = IconSource(null, null)
    private val worker by lazy {
        Executors.newSingleThreadExecutor { task ->
            Thread({
                Process.setThreadPriority(Process.THREAD_PRIORITY_BACKGROUND)
                task.run()
            }, "FCT-badge-colors").apply { isDaemon = true }
        }
    }
    private val enabled: Boolean get() = r.enabled(key)

    private class PaletteEntry(val generation: Int) {
        var palette: LauncherBadgePalette? = null
        var complete = false
        val waitingViews = WeakHashMap<View, Unit>()
    }

    private data class IconSource(val bitmap: Bitmap?, val host: View?)

    /** 一次绘制作用域：color 是要染成的底色，restores 在作用域结束时逆序还原。 */
    private class DrawScope {
        var color = 0
        val restores = mutableListOf<() -> Unit>()
    }

    fun install() {
        // 角标绑定：提前把图标位图取出来算配色
        for (name in listOf(bubbleType.name, "com.android.launcher3.OplusBubbleTextView")) {
            runCatching { r.type(name) }.getOrNull()?.declaredMethods
                ?.filter { it.name == "applyDotState" && it.parameterCount == 2 }
                ?.forEach { method ->
                    r.hookAfter("dot-color:badge-bound:$method", method) { chain ->
                        val host = chain.thisObject as? View ?: return@hookAfter
                        if (!enabled) return@hookAfter
                        runCatching {
                            if (r.call(host, "hasDot") == true) hostEntry(host)
                        }.onFailure { r.failure("Prepare notification badge palette", it) }
                    }
                }
        }
        // 作用域内画出来的 GradientDrawable（圆点 / 数字底板）统一染色
        r.hookBefore(
            "dot-color:gradient-draw",
            GradientDrawable::class.java.getDeclaredMethod("draw", Canvas::class.java)
        ) { chain ->
            val scope = drawScope.peek() ?: return@hookBefore
            val color = scope.color
            if (color == 0) return@hookBefore
            val drawable = chain.thisObject as? GradientDrawable ?: return@hookBefore
            val original = drawable.colorFilter
            scope.restores.add { drawable.colorFilter = original }
            drawable.colorFilter = filters.get(color)
                ?: PorterDuffColorFilter(color, PorterDuff.Mode.SRC_IN).also { filters.put(color, it) }
        }
        scoped("dot-color:draw", method(rendererName, "draw", 3)) { chain, scope ->
            val host = r.get(requireNotNull(chain.thisObject), "drawDotView")
            val colors = drawingColors(host) ?: return@scoped
            scope.color = colors.background
        }
        scoped("dot-color:draw-number", method(rendererName, "drawNumber", 5)) { chain, scope ->
            val colors = drawingColors(chain.getArg(4)) ?: return@scoped
            scope.color = colors.background
            val renderer = requireNotNull(chain.thisObject)
            tint(scope, numberPill(renderer), colors.background)
            textColor(scope, renderer, colors.foreground)
        }
        installBigFolder()
        sourceScope("dot-color:folder-source", method("com.android.launcher3.folder.FlexibleFolderIcon", "drawDot", 1)) { chain ->
            val host = chain.thisObject as View
            val info = r.get(host, "mInfo") ?: return@sourceScope null
            val items = r.get(info, "contents") as? List<*> ?: return@sourceScope null
            IconSource(notifiedBitmap(host, items), host)
        }
        sourceScope("dot-color:shortcut-container", method("com.android.launcher3.viewcontainer.ShortcutContainer", "dispatchDraw", 1)) { chain ->
            val host = chain.thisObject as View
            IconSource(hostBitmap(host), host)
        }
        // 动画调用方去优化，保证角标绘制路径不被内联掉
        runCatching {
            r.type("com.android.launcher3.iconrender.impl.IconNotificationDotRenderer").declaredMethods.filter {
                it.name.startsWith("drawDotIfNecessary") && it.parameterTypes.contentEquals(arrayOf(Canvas::class.java))
            }.forEach { r.deoptimize(it) }
        }
        r.info("Launcher notification dot color hooks installed")
    }

    private fun method(owner: String, name: String, count: Int): Method =
        r.type(owner).declaredMethods.single { it.name == name && it.parameterCount == count }

    private fun installBigFolder() {
        val manager = r.type("com.android.launcher3.folder.big.BigFolderPreviewItemManager")
        val drawDot = manager.declaredMethods.single {
            it.name == "drawDotIfNecessary" && it.parameterCount == 2 &&
                it.parameterTypes[1].name.endsWith("PreviewItemDrawingParams")
        }
        sourceScope("dot-color:big-folder-source", drawDot) { chain ->
            val params = chain.getArg(1) ?: return@sourceScope null
            val item = r.get(params, "item")
            val host = r.get(requireNotNull(chain.thisObject), "mIcon") as? View
            IconSource(itemBitmap(item), host)
        }
        val owner = "com.android.launcher3.folder.big.BigFolderNumBadgeRender"
        scoped("dot-color:big-folder-draw", method(owner, "draw", 4)) { _, scope ->
            val colors = drawingColors(null) ?: return@scoped
            scope.color = colors.background
        }
        scoped("dot-color:big-folder-number", method(owner, "drawNumberForBigFolderItem", 6)) { chain, scope ->
            val colors = drawingColors(null) ?: return@scoped
            scope.color = colors.background
            val renderer = requireNotNull(chain.thisObject)
            tint(scope, numberPill(renderer), colors.background)
            textColor(scope, renderer, colors.foreground)
        }
    }

    private fun sourceScope(name: String, method: Method, source: (Chain) -> IconSource?) {
        r.hookGuarded(name, method,
            before = { chain ->
                if (!enabled) return@hookGuarded false
                // 在这里确定图标来源；只有作用域里真的画了角标才用得上
                // 空的文件夹来源不能借用上一次无关的 drawDotView
                val value = runCatching { source(chain) }.onFailure { r.failure(name, it) }
                    .getOrNull() ?: emptySource
                drawingSource.push(value)
                true
            },
            after = { drawingSource.pop() })
    }

    private fun scoped(name: String, method: Method, prepare: (Chain, DrawScope) -> Unit) {
        r.hookGuarded(name, method,
            before = { chain ->
                if (!enabled) return@hookGuarded false
                val scope = DrawScope()
                runCatching { prepare(chain, scope) }.onFailure { r.failure(name, it) }
                drawScope.push(scope)
                true
            },
            after = {
                val scope = drawScope.pop() ?: return@hookGuarded
                scope.restores.asReversed().forEach { restore -> runCatching(restore) }
            })
    }

    private fun drawingColors(host: Any?): LauncherBadgeColors? {
        val source = drawingSource.peek()
        val cached = if (source != null) entry(source.bitmap, source.host) else (host as? View)?.let(::hostEntry)
        val palette = synchronized(bitmapPalettes) { cached?.palette } ?: return null
        // 跟随真实的系统配置，不要反转 ColorOS 的夜间模式位
        val context = (host as? View)?.context?.applicationContext ?: launcherContext
        val configuration = (context?.resources ?: Resources.getSystem()).configuration
        val dark = configuration.uiMode and Configuration.UI_MODE_NIGHT_MASK == Configuration.UI_MODE_NIGHT_YES
        return palette.colors(dark)
    }

    private fun tint(scope: DrawScope, drawable: GradientDrawable?, color: Int) {
        drawable ?: return
        val original = drawable.colorFilter
        scope.restores.add { drawable.colorFilter = original }
        drawable.colorFilter = filters.get(color)
            ?: PorterDuffColorFilter(color, PorterDuff.Mode.SRC_IN).also { filters.put(color, it) }
    }

    private fun textColor(scope: DrawScope, renderer: Any, color: Int) {
        val original = r.get(renderer, "mBadgeNumTextColor")
        scope.restores.add { r.set(renderer, "mBadgeNumTextColor", original) }
        r.set(renderer, "mBadgeNumTextColor", color)
    }

    private fun numberPill(renderer: Any) = r.get(renderer, "mGradientNumBg") as? GradientDrawable

    private fun itemBitmap(item: Any?): Bitmap? {
        if (item == null || !itemType.isInstance(item)) return null
        val info = bitmapInfo.get(item) ?: return null
        return iconBitmap.get(info) as? Bitmap
    }

    private fun notifiedBitmap(host: Any, items: List<*>): Bitmap? {
        val activity = r.get(host, "mActivity") ?: return null
        for (item in items) {
            if (item == null) continue
            val dot = runCatching { r.call(activity, "getDotInfoForItem", item) }.getOrNull() ?: continue
            val number = runCatching { (r.call(dot, "getBadgeType") as? Number)?.toInt() == 1 }.getOrDefault(false)
            val visible = runCatching { r.call(dot, "canShowDot") == true }.getOrDefault(false)
            if (number || visible) itemBitmap(item)?.let { return it }
        }
        return null
    }

    private fun hostEntry(host: View): PaletteEntry? = entry(hostBitmap(host), host)

    private fun hostBitmap(host: View): Bitmap? {
        if (host.javaClass.name == "com.android.launcher3.viewcontainer.ShortcutContainer") {
            (r.call(host, "getApplicationChild") as? View)?.let { child ->
                hostBitmap(child)?.let { bitmap -> return bitmap }
            }
            val info = r.get(host, "mInfo") ?: return null
            return itemBitmap(r.call(info, "getApplicationItem"))
        }
        val tag = host.tag
        if (tag is List<*>) return notifiedBitmap(host, tag)
        itemBitmap(tag)?.let { return it }
        if (tag != null && folderType.isInstance(tag)) {
            val contents = r.get(tag, "contents") as? List<*> ?: return null
            return notifiedBitmap(host, contents)
        }
        if (!bubbleType.isInstance(host)) return null
        val icon = r.call(host, "getIcon") ?: return null
        return if (fastIconType.isInstance(icon)) getBitmap.invoke(icon) as? Bitmap else null
    }

    private fun entry(bitmap: Bitmap?, host: View?): PaletteEntry? {
        if (launcherContext == null && host != null) launcherContext = host.context.applicationContext
        if (bitmap == null || bitmap.isRecycled) return null
        val generation = bitmap.generationId
        var created = false
        val result = synchronized(bitmapPalettes) {
            val current = bitmapPalettes[bitmap]?.takeIf { it.generation == generation }
                ?: PaletteEntry(generation).also {
                    bitmapPalettes[bitmap] = it
                    created = true
                }
            if (!current.complete && host != null) current.waitingViews[host] = Unit
            current
        }
        if (created) worker.execute {
            val palette = runCatching { extractPalette(bitmap) }
                .onFailure { r.failure("Generate icon Monet palette", it) }.getOrNull()
            main.post {
                val views = synchronized(bitmapPalettes) {
                    result.complete = true
                    if (bitmapPalettes[bitmap] === result && !bitmap.isRecycled && bitmap.generationId == generation) {
                        result.palette = palette
                    }
                    result.waitingViews.keys.toList().also { result.waitingViews.clear() }
                }
                // RenderManager.requestInvalidate() 走的也是这套原生 View 失效
                if (enabled) views.forEach { if (it.isAttachedToWindow) it.invalidate() }
            }
        }
        return result
    }

    private fun extractPalette(bitmap: Bitmap): LauncherBadgePalette? {
        if (bitmap.isRecycled) return null
        val software = if (bitmap.config == Bitmap.Config.HARDWARE) {
            bitmap.copy(Bitmap.Config.ARGB_8888, false) ?: return null
        } else {
            bitmap
        }
        try {
            val sample = Bitmap.createScaledBitmap(
                software, minOf(32, software.width), minOf(32, software.height), false
            )
            try {
                val pixels = IntArray(sample.width * sample.height)
                sample.getPixels(pixels, 0, sample.width, 0, 0, sample.width, sample.height)
                return LauncherBadgePalettes.fromPixels(pixels)
            } finally {
                if (sample !== software) sample.recycle()
            }
        } finally {
            if (software !== bitmap) software.recycle()
        }
    }
}
