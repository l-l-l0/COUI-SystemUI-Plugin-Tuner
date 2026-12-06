package com.panl.hook.plugin.tuner.coe

import android.app.Activity
import android.app.Application
import android.content.Context
import android.content.ContextWrapper
import android.graphics.Path
import android.graphics.RectF
import android.graphics.drawable.ColorDrawable
import android.graphics.drawable.GradientDrawable
import android.graphics.drawable.InsetDrawable
import android.graphics.drawable.LayerDrawable
import android.graphics.drawable.RippleDrawable
import android.os.Bundle
import android.os.SystemClock
import android.view.MotionEvent
import android.view.View
import android.view.ViewGroup
import android.widget.TextView
import com.panl.hook.plugin.tuner.AppCtx
import com.panl.hook.plugin.tuner.amalor.Chain
import com.panl.hook.plugin.tuner.amalor.NativeRuntime

/**
 * one.dot.couiexpressive.hooks.widget.CardHook 的移植版（老式 Xposed API）。
 *
 * 目标类 / 方法与 COE 完全一致：
 *   android.app.Activity#onCreate(Bundle)                                     after（仅 com.android.settings）
 *   android.app.Activity#onResume()                                           after（仅 com.android.settings）
 *   android.app.Application#onConfigurationChanged(Configuration)             after
 *   com.coui.appcompat.cardlist.COUICardListHelper#getPositionInGroup(Preference)          after
 *   com.coui.appcompat.cardlist.COUICardListHelper#setItemCardBackground(View, int)        before
 *   com.coui.appcompat.cardlist.COUICardListSelectedItemLayout#setPositionInGroup(int)     before + after
 *   com.coui.appcompat.cardlist.COUICardListSelectedItemLayout#updatePath()                after
 *   com.coui.appcompat.preference.ListSelectedItemLayout#dispatchTouchEvent(MotionEvent)   after
 *   androidx.preference.PreferenceGroupAdapter#onBindViewHolder(PreferenceViewHolder, int) after（仅 com.android.settings）
 */
internal object CoeCardHook {

    private const val TAG = "CardHook"

    private const val POSITION_TOP = 1
    private const val POSITION_MIDDLE = 2
    private const val POSITION_BOTTOM = 3
    private const val POSITION_SINGLE = 4

    private const val RIPPLE_FRAME_WINDOW_MS = 500L

    private const val FIELD_BOUND_PREFERENCE = "expressive_bound_preference"
    private const val FIELD_CAPSULE_RADIUS = "expressive_capsule_radius"
    private const val FIELD_CONFIRMED_HIGHLIGHT_TARGET = "expressive_confirmed_highlight_target"
    private const val FIELD_EFFECTIVE_POSITION = "expressive_effective_pos"
    private const val FIELD_NATIVE_POSITION = "expressive_native_position"
    private const val FIELD_RIPPLE_FRAME_DEADLINE = "expressive_ripple_frame_deadline"
    private const val FIELD_RIPPLE_FRAME_RUNNABLE = "expressive_ripple_frame_runnable"

    private val ABOUT_DEVICE_HARDWARE_KEYS: Set<String> = setOf(
        "device_market_name_header",
        "cpu_info",
        "ram_info",
        "camera_info",
        "processor_detail",
        "battery_capacity",
        "battery_and_charge_info",
        "charge_info",
        "screen_physics_size",
        "game_architecture",
        "security_chip_info",
        "tidal_architecture",
        "phone_build_number",
        "device_model",
    )

    private val pendingPositionConfig = ThreadLocal<CoeWidgetConfig>()
    private val pendingHelperPreference = ThreadLocal<Any>()
    private val pendingHelperPosition = ThreadLocal<Int>()

    @Volatile
    private var isCurrentSettingsHomepageActivity = false

    private var cachedTargetTitlesSource: String? = null
    private var cachedTargetTitles: Set<String> = emptySet()

    // ---------------------------------------------------------------- 入口

    @JvmStatic
    fun install(loader: ClassLoader) = install(loader, null)

    /**
     * @param packageName 目标进程包名；传 null 时用 AppCtx.current()?.packageName 推断。
     */
    @JvmStatic
    fun install(loader: ClassLoader, packageName: String?) {
        val pkg = packageName ?: AppCtx.current()?.packageName
        if (pkg == "android" || pkg == "com.android.systemui") return

        val rt = NativeRuntime(loader)
        CoeCardLog.bind(rt)

        // 目标类探测结果：某个进程里缺类就说明卡片样式在那儿装不上
        val probe = listOf(
            "com.coui.appcompat.cardlist.COUICardListSelectedItemLayout",
            "com.coui.appcompat.cardlist.COUICardListHelper",
            "com.coui.appcompat.preference.ListSelectedItemLayout",
            "androidx.preference.PreferenceGroupAdapter",
        ).joinToString(" ") { name ->
            val ok = runCatching { rt.type(name) }.isSuccess
            name.substringAfterLast('.') + "=" + ok
        }
        CoeCardLog.info("CardHook", "install", "package=$pkg $probe")

        if (pkg == "com.android.settings") {
            rt.installAlways("coe.card.group.settings-activity") { installSettingsActivityHooks(rt) }
        }
        rt.installAlways("coe.card.group.monet-refresh") { installMonetRefresh(rt) }
        rt.installAlways("coe.card.group.helper-correlation") { installHelperCorrelation(rt) }
        rt.installAlways("coe.card.group.core") { installCoreHooks(rt) }
        if (pkg == "com.android.settings") {
            rt.installAlways("coe.card.group.about-device") { installAboutDeviceCardBinding(rt) }
        }
        rt.installAlways("coe.card.group.ripple-frame") { installRippleFrameHook(rt) }
    }

    // ---------------------------------------------------------------- 安装分组

    private fun installSettingsActivityHooks(rt: NativeRuntime) {
        val onCreate = Activity::class.java.getDeclaredMethod("onCreate", Bundle::class.java)
        rt.hookAfter("coe.card.hook.activity.onCreate", onCreate) { chain ->
            if (!CoeGates.card()) return@hookAfter
            val activity = chain.thisObject as? Activity ?: return@hookAfter
            updateSettingsHomepageState(activity)
        }
        val onResume = Activity::class.java.getDeclaredMethod("onResume")
        rt.hookAfter("coe.card.hook.activity.onResume", onResume) { chain ->
            if (!CoeGates.card()) return@hookAfter
            val activity = chain.thisObject as? Activity ?: return@hookAfter
            updateSettingsHomepageState(activity)
        }
    }

    private fun installMonetRefresh(rt: NativeRuntime) {
        // COE：只有 COUICardListSelectedItemLayout 存在时才挂 Application#onConfigurationChanged
        classOrNull(rt, "com.coui.appcompat.cardlist.COUICardListSelectedItemLayout") ?: return
        val method = Application::class.java
            .declaredMethods
            .firstOrNull { it.name == "onConfigurationChanged" }
            ?: return
        rt.hookAfter("coe.card.hook.application.onConfigurationChanged", method) { _ ->
            if (!CoeGates.card()) return@hookAfter
            refreshHighlightedCardColors()
        }
    }

    private fun installHelperCorrelation(rt: NativeRuntime) {
        val helper = classOrNull(rt, "com.coui.appcompat.cardlist.COUICardListHelper") ?: return
        val preference = rt.type("androidx.preference.Preference")

        val getPosition = helper.getDeclaredMethod("getPositionInGroup", preference)
        rt.hookAfter("coe.card.hook.helper.getPositionInGroup", getPosition) { chain ->
            if (!CoeGates.card()) return@hookAfter
            val pref = chain.getArg(0) ?: return@hookAfter
            val pos = chain.result as? Int ?: return@hookAfter
            pendingHelperPreference.set(pref)
            pendingHelperPosition.set(pos)
        }

        val setBackground = helper.getDeclaredMethod(
            "setItemCardBackground",
            View::class.java,
            Integer.TYPE,
        )
        rt.hookBefore("coe.card.hook.helper.setItemCardBackground", setBackground) { chain ->
            if (!CoeGates.card()) return@hookBefore
            val pref = pendingHelperPreference.get()
            val pendingPos = pendingHelperPosition.get()
            pendingHelperPreference.remove()
            pendingHelperPosition.remove()

            val view = chain.getArg(0) as? View ?: return@hookBefore
            CoeTagStore.remove(view, FIELD_BOUND_PREFERENCE)
            val position = chain.getArg(1) as? Int ?: return@hookBefore
            if (pref == null || pendingPos == null || pendingPos != position) return@hookBefore
            try {
                val prefTitle = CoeCardReflect.invoke(pref, "getTitle")?.toString()
                val titleView = view.findViewById(android.R.id.title) as? TextView
                val shownTitle = titleView?.text?.toString()
                if (prefTitle == null || prefTitle.isBlank() ||
                    shownTitle == null || shownTitle.isBlank() ||
                    prefTitle == shownTitle
                ) {
                    CoeTagStore.put(view, FIELD_BOUND_PREFERENCE, pref)
                }
            } catch (_: Throwable) {
                // COE 里同样是空 catch
            }
        }
    }

    private fun installCoreHooks(rt: NativeRuntime) {
        val selected = rt.type("com.coui.appcompat.cardlist.COUICardListSelectedItemLayout")

        val setPosition = selected.getDeclaredMethod("setPositionInGroup", Integer.TYPE)
        rt.hookBefore("coe.card.hook.selected.setPositionInGroup.before", setPosition) { chain ->
            if (!CoeGates.card()) return@hookBefore
            beforeSetPositionInGroup(chain)
        }
        rt.hookAfter("coe.card.hook.selected.setPositionInGroup.after", setPosition) { chain ->
            if (!CoeGates.card()) return@hookAfter
            afterSetPositionInGroup(chain)
        }

        val updatePath = selected.getDeclaredMethod("updatePath")
        rt.hookAfter("coe.card.hook.selected.updatePath", updatePath) { chain ->
            if (!CoeGates.card()) return@hookAfter
            afterUpdatePath(chain)
        }
    }

    private fun installAboutDeviceCardBinding(rt: NativeRuntime) {
        val selected = rt.type("com.coui.appcompat.cardlist.COUICardListSelectedItemLayout")
        val helper = rt.type("com.coui.appcompat.cardlist.COUICardListHelper")
        val holder = rt.type("androidx.preference.PreferenceViewHolder")
        val adapter = rt.type("androidx.preference.PreferenceGroupAdapter")
        val method = adapter.getDeclaredMethod("onBindViewHolder", holder, Integer.TYPE)

        rt.hookAfter("coe.card.hook.preferenceGroupAdapter.onBindViewHolder", method) { chain ->
            if (!CoeGates.card()) return@hookAfter
            try {
                val item = CoeCardReflect.invoke(chain.thisObject!!, "getItem", chain.getArg(1)) ?: return@hookAfter
                val key = CoeCardReflect.invoke(item, "getKey") as? String ?: return@hookAfter
                if (!ABOUT_DEVICE_HARDWARE_KEYS.contains(key)) return@hookAfter
                val parent = CoeCardReflect.invoke(item, "getParent") ?: return@hookAfter
                val grandParent = CoeCardReflect.invoke(parent, "getParent") ?: return@hookAfter
                if (CoeCardReflect.invoke(grandParent, "getKey") != "my_device_info_pref_screen") return@hookAfter
                val viewHolder = chain.getArg(0) ?: return@hookAfter
                val itemView = CoeCardReflect.fieldValue(viewHolder, "itemView") as? View ?: return@hookAfter
                if (!selected.isInstance(itemView)) return@hookAfter
                val position = CoeCardReflect.invokeStatic(helper, "getPositionInGroup", item) as? Int
                    ?: return@hookAfter
                if (position < POSITION_TOP || position >= 5) return@hookAfter
                CoeCardReflect.invokeStatic(helper, "setItemCardBackground", itemView, position)
                CoeCardLog.info(
                    TAG,
                    "about-device-bind-$key",
                    "preference=${item.javaClass.name} view=${itemView.javaClass.name} position=$position",
                )
            } catch (t: Throwable) {
                CoeCardLog.error(
                    TAG,
                    "about-device-bind",
                    "failed to apply hardware card grouping after Preference binding",
                    t,
                )
            }
        }
    }

    private fun installRippleFrameHook(rt: NativeRuntime) {
        val layout = rt.type("com.coui.appcompat.preference.ListSelectedItemLayout")
        val method = layout.getDeclaredMethod("dispatchTouchEvent", MotionEvent::class.java)
        rt.hookAfter("coe.card.hook.listSelectedItemLayout.dispatchTouchEvent", method) { chain ->
            if (!CoeGates.card()) return@hookAfter
            val view = chain.thisObject as? View ?: return@hookAfter
            val event = chain.getArg(0) as? MotionEvent ?: return@hookAfter
            val action = event.actionMasked
            if (action != MotionEvent.ACTION_DOWN &&
                action != MotionEvent.ACTION_UP &&
                action != MotionEvent.ACTION_CANCEL
            ) {
                return@hookAfter
            }
            if (!isSettingsHomepage(view.context) ||
                CoeTagStore.get(view, "expressive_mask") == null
            ) {
                return@hookAfter
            }
            val config = CoeWidgetConfig.current()
            if (!config.enableRippleHook || !config.enableHomeHeaderHook) return@hookAfter
            try {
                keepRippleFramesAlive(view)
            } catch (t: Throwable) {
                CoeCardLog.error(TAG, "ripple-frame-window", "view=${view.javaClass.name}", t)
            }
        }
    }

    // ---------------------------------------------------------------- setPositionInGroup: before

    private fun beforeSetPositionInGroup(chain: Chain) {
        val view = chain.thisObject as? View ?: return
        val position = chain.getArg(0) as? Int ?: return
        CoeTagStore.put(view, FIELD_NATIVE_POSITION, position)
        try {
            val config = CoeWidgetConfig.current()
            pendingPositionConfig.set(config)
            if (!config.enableTargetHook) return

            val titles = targetTitles(config.targetTitles)
            val titleView = view.findViewById(android.R.id.title) as? TextView
            val title = titleView?.text?.toString()

            if ((position == POSITION_TOP || position == POSITION_SINGLE) &&
                title != null &&
                titles.contains(title)
            ) {
                if (containsCouiSwitch(view)) {
                    chain.param.args?.set(0, POSITION_SINGLE)
                }
            }
            if (position == POSITION_MIDDLE || position == POSITION_BOTTOM) {
                if (isPreferenceDirectlyBelowTarget(view, titles)) {
                    chain.param.args?.set(
                        0,
                        if (position != POSITION_MIDDLE) POSITION_SINGLE else POSITION_TOP,
                    )
                }
            }
        } catch (t: Throwable) {
            CoeCardLog.error(TAG, "pre-bind-separation", "view=${view.javaClass.name}", t)
        }
    }

    // ---------------------------------------------------------------- setPositionInGroup: after

    private fun afterSetPositionInGroup(chain: Chain) {
        val view = chain.thisObject as? View ?: return
        val config = pendingPositionConfig.get() ?: CoeWidgetConfig.current()
        pendingPositionConfig.remove()

        val density = view.context.resources.displayMetrics.density

        val extraPadding = config.extraPadding
        val minHeight = config.minHeight
        val targetMinHeight = config.targetMinHeight
        val cardGap = config.cardGap
        val largeRadius = config.largeRadius
        var smallRadius = config.smallRadius
        val enableTargetHook = config.enableTargetHook
        val titles = targetTitles(config.targetTitles)

        val nativePosition = CoeTagStore.get(view, FIELD_NATIVE_POSITION) as? Int
            ?: (chain.getArg(0) as Number).toInt()

        val txtContentId = view.context.resources.getIdentifier(
            "txt_content",
            "id",
            view.context.packageName,
        )
        val hasTxtContent = txtContentId != 0 && view.findViewById<View>(txtContentId) != null

        val titleView = view.findViewById(android.R.id.title) as? TextView
        val titleText = titleView?.text?.toString()
        val summaryView = view.findViewById(android.R.id.summary) as? TextView

        val accountTitle = CoeTagStore.get(view, "expressive_account_title") as? String
        val isAccount = accountTitle != null &&
            (titleText == null || titleText.isBlank() || titleText == accountTitle)

        val summaryText = summaryView?.text
        val homepageSummary = isSettingsHomepage(view.context) &&
            summaryView != null &&
            summaryText != null &&
            !summaryText.isBlank()
        val isAccountOrHomepage = isAccount || homepageSummary

        if (isAccountOrHomepage && titleText != null && !titleText.isBlank()) {
            CoeTagStore.put(view, "expressive_account_title", titleText)
        }

        val highlight = !isAccountOrHomepage &&
            titleText != null &&
            titles.contains(titleText) &&
            containsCouiSwitch(view) &&
            enableTargetHook &&
            nativePosition != POSITION_TOP &&
            nativePosition != POSITION_SINGLE

        val boundPreference = CoeTagStore.get(view, FIELD_BOUND_PREFERENCE)
        if (boundPreference != null) {
            CoeTagStore.put(boundPreference, FIELD_CONFIRMED_HIGHLIGHT_TARGET, highlight)
        }

        var separated = false
        if (enableTargetHook &&
            (nativePosition == POSITION_MIDDLE || nativePosition == POSITION_BOTTOM)
        ) {
            val argPosition = (chain.getArg(0) as Number).toInt()
            separated = nativePosition != argPosition
        }

        val isCapsule = highlight || isAccountOrHomepage

        // 胶囊一律当成独立卡片（SINGLE）；非胶囊且与组分离时，
        // 中间项升为顶部、底部项升为独立卡片（与 COE 原版一致）
        var effectivePosition = nativePosition
        if (isCapsule) {
            effectivePosition = POSITION_SINGLE
        } else if (separated) {
            if (effectivePosition == POSITION_MIDDLE) {
                effectivePosition = POSITION_TOP
            } else if (effectivePosition == POSITION_BOTTOM) {
                effectivePosition = POSITION_SINGLE
            }
        }

        // ---- 背景色：高亮时用 primaryContainer，否则恢复原色
        val originalBackground: Int = CoeTagStore.get(view, "expressive_original_bg") as? Int
            ?: CoeCardReflect.intField(view, "mCardBackgroundColor").also {
                CoeTagStore.put(view, "expressive_original_bg", it)
            }
        if (highlight) {
            CoeHighlightedCards.map[view] = java.lang.Boolean.TRUE
            CoeCardReflect.setFieldValue(
                view,
                "mCardBackgroundColor",
                CoeCardColors.primaryContainer(view.context),
            )
        } else {
            CoeHighlightedCards.map.remove(view)
            CoeCardReflect.setFieldValue(view, "mCardBackgroundColor", originalBackground)
        }

        // ---- 标题色
        if (titleView != null) {
            val originalTitleColor: Int =
                CoeTagStore.get(titleView, "expressive_original_title_color") as? Int
                    ?: titleView.currentTextColor.also {
                        CoeTagStore.put(titleView, "expressive_original_title_color", it)
                    }
            titleView.setTextColor(
                if (highlight) {
                    CoeCardColors.onPrimaryContainer(view.context)
                } else {
                    originalTitleColor
                },
            )
        }

        // ---- 圆角标签
        CoeTagStore.put(view, "expressive_large_radius", largeRadius)
        if (!hasTxtContent) {
            val activityName = findActivityName(view.context)
            if (activityName != null && activityName.contains("SavedWlanActivity", false)) {
                smallRadius = 0
            }
        }
        CoeTagStore.put(view, "expressive_small_radius", smallRadius)
        CoeTagStore.put(
            view,
            FIELD_CAPSULE_RADIUS,
            if (isAccountOrHomepage) config.accountRadius else config.targetRadius,
        )
        CoeTagStore.put(view, FIELD_EFFECTIVE_POSITION, effectivePosition)
        CoeTagStore.put(view, "expressive_is_capsule", isCapsule)
        CoeTagStore.put(view, "expressive_is_account", isAccountOrHomepage)
        CoeTagStore.put(view, "expressive_has_txt_content", hasTxtContent)

        // ---- 最小高度
        if (!hasTxtContent) {
            val height = if (highlight) targetMinHeight else minHeight
            view.minimumHeight = (height * density).toInt()
        }

        // ---- 外边距
        val layoutParams = view.layoutParams
        if (layoutParams is ViewGroup.MarginLayoutParams) {
            // 下边距：只有「无 txt_content 且（顶部 / 中间 / 胶囊）」才保留 card_gap，其余贴紧
            val bottomMargin = if (hasTxtContent ||
                (effectivePosition != POSITION_TOP &&
                    effectivePosition != POSITION_MIDDLE &&
                    !isCapsule)
            ) {
                0
            } else {
                (cardGap * density).toInt()
            }
            // 上边距：只有与组分离的条目才给 secondary_top_margin，其余为 0
            val topMargin = if (separated) (config.secondaryTopMargin * density).toInt() else 0
            layoutParams.bottomMargin = bottomMargin
            layoutParams.topMargin = topMargin
            view.layoutParams = layoutParams
        }

        // ---- 内边距
        if (CoeTagStore.get(view, "expressive_base_pad_left") == null) {
            CoeTagStore.put(view, "expressive_base_pad_left", view.paddingLeft)
            CoeTagStore.put(view, "expressive_base_pad_right", view.paddingRight)
            CoeTagStore.put(view, "expressive_base_pad_top", view.paddingTop)
            CoeTagStore.put(view, "expressive_base_pad_bottom", view.paddingBottom)
        }
        val baseLeft = (CoeTagStore.get(view, "expressive_base_pad_left") as Number).toInt()
        val baseRight = (CoeTagStore.get(view, "expressive_base_pad_right") as Number).toInt()
        val baseTop = (CoeTagStore.get(view, "expressive_base_pad_top") as Number).toInt()
        val baseBottom = (CoeTagStore.get(view, "expressive_base_pad_bottom") as Number).toInt()

        var extraVertical = (extraPadding * density).toInt()
        var extraHorizontal = 0
        if (hasTxtContent) {
            extraVertical = 0
        } else if (isAccountOrHomepage) {
            extraHorizontal = (config.accountExtraPadH * density).toInt()
            extraVertical += (config.accountExtraPadV * density).toInt()
        } else if (highlight) {
            extraHorizontal = (config.targetExtraPadH * density).toInt()
            extraVertical += (config.targetExtraPadV2 * density).toInt()
        }
        view.setPadding(
            baseLeft + extraHorizontal,
            baseTop + extraVertical,
            baseRight + extraHorizontal,
            baseBottom + extraVertical,
        )

        // ---- 水波纹：把 COUIStateEffectDrawable 的第 0 层换成 RippleDrawable
        if (config.enableRippleHook) {
            val layer = view.background as? LayerDrawable
            if (layer != null && layer.javaClass.name.contains("COUIStateEffectDrawable", false)) {
                val inner = layer.getDrawable(0)
                if (inner !is RippleDrawable) {
                    val mask = GradientDrawable()
                    mask.setShape(GradientDrawable.RECTANGLE)
                    mask.setColor(-1)
                    val horizontalMargin = CoeCardReflect.intField(view, "mHorizontalMargin")
                    val inset = InsetDrawable(mask, horizontalMargin, 0, horizontalMargin, 0)
                    val ripple = RippleDrawable(CoeCardColors.ripple(view.context), inner, inset)
                    CoeCardReflect.invoke(layer, "setViewBackground", ripple)
                    val layerCount = layer.numberOfLayers
                    for (i in 1 until layerCount) {
                        layer.setDrawable(i, ColorDrawable(0))
                    }
                    CoeTagStore.put(view, "expressive_mask", mask)
                }
            }
        }

        if (view.foreground != null) {
            view.foreground = null
        }

        try {
            CoeCardReflect.invoke(view, "updatePath")
            view.invalidate()
        } catch (t: Throwable) {
            CoeCardLog.error(TAG, "immediate-path-update", "view=${view.javaClass.name}", t)
        }
    }

    // ---------------------------------------------------------------- updatePath: after

    private fun afterUpdatePath(chain: Chain) {
        val target = chain.thisObject ?: return
        val view = target as View

        val effectivePosition = CoeTagStore.get(view, FIELD_EFFECTIVE_POSITION) as? Int
        val isCapsule = CoeTagStore.get(view, "expressive_is_capsule") as? Boolean ?: false

        var topRounded = CoeCardReflect.boolField(target, "mTopRounded")
        var bottomRounded = CoeCardReflect.boolField(target, "mBottomRounded")
        if (effectivePosition != null) {
            topRounded = effectivePosition == POSITION_TOP || effectivePosition == POSITION_SINGLE
            bottomRounded = effectivePosition == POSITION_BOTTOM ||
                effectivePosition == POSITION_SINGLE
        }

        val path = CoeCardReflect.fieldValue(target, "mPath") as Path
        val cardRect = CoeCardReflect.fieldValue(target, "mCardRect") as RectF
        val horizontalMargin = CoeCardReflect.intField(target, "mHorizontalMargin")
        val density = view.context.resources.displayMetrics.density

        var largeRadius = CoeTagStore.get(view, "expressive_large_radius") as? Int
            ?: CoeConfig.int("large_radius", 20)
        var smallRadius = CoeTagStore.get(view, "expressive_small_radius") as? Int
            ?: CoeConfig.int("small_radius", 4)

        if (isCapsule) {
            val isAccount = CoeTagStore.get(view, "expressive_is_account") as? Boolean ?: false
            val capsuleRadius = CoeTagStore.get(view, FIELD_CAPSULE_RADIUS) as? Int
                ?: if (isAccount) {
                    CoeConfig.int("account_radius", 20)
                } else {
                    CoeConfig.int("target_radius", 42)
                }
            largeRadius = capsuleRadius
            smallRadius = capsuleRadius
        }

        val largePx = largeRadius * density
        val smallPx = smallRadius * density

        path.reset()
        val margin = horizontalMargin.toFloat()
        cardRect.set(margin, 0f, view.width - margin, view.height.toFloat())

        val topRadius = if (topRounded) largePx else smallPx
        val bottomRadius = if (bottomRounded) largePx else smallPx

        val radii: FloatArray =
            (CoeCardReflect.fieldValue(target, "mRadii") as? FloatArray)?.takeIf { it.size == 8 }
                ?: FloatArray(8).also { CoeCardReflect.setFieldValue(target, "mRadii", it) }
        radii[0] = topRadius
        radii[1] = topRadius
        radii[2] = topRadius
        radii[3] = topRadius
        radii[4] = bottomRadius
        radii[5] = bottomRadius
        radii[6] = bottomRadius
        radii[7] = bottomRadius
        path.addRoundRect(cardRect, radii, Path.Direction.CCW)

        val mask = CoeTagStore.get(view, "expressive_mask") as? GradientDrawable ?: return
        val applied = CoeTagStore.get(view, "expressive_applied_mask_radii") as? FloatArray
        var needsUpdate = applied == null || applied.size != 8
        if (!needsUpdate) {
            for (i in 0 until 8) {
                if (applied!![i] != radii[i]) {
                    needsUpdate = true
                    break
                }
            }
        }
        if (needsUpdate) {
            val target: FloatArray = if (applied == null || applied.size != 8) {
                FloatArray(8).also { CoeTagStore.put(view, "expressive_applied_mask_radii", it) }
            } else {
                applied
            }
            for (i in 0 until 8) {
                target[i] = radii[i]
            }
            mask.setCornerRadii(target)
        }
    }

    // ---------------------------------------------------------------- 辅助

    private fun classOrNull(rt: NativeRuntime, name: String): Class<*>? =
        runCatching { rt.type(name) }.getOrNull()

    private fun updateSettingsHomepageState(activity: Activity) {
        isCurrentSettingsHomepageActivity =
            activity.javaClass.name.contains("SettingsHomepageActivity", false)
    }

    fun containsCouiSwitch(view: View): Boolean {
        val group = view.findViewById(android.R.id.widget_frame) as? ViewGroup ?: return false
        if (group.childCount <= 0) return false
        val child = group.getChildAt(0) ?: return false
        return child.javaClass.name.contains("COUISwitch", false)
    }

    fun findActivityName(context: Context?): String? {
        var ctx = context
        while (ctx is ContextWrapper) {
            if (ctx is Activity) return ctx.javaClass.name
            ctx = ctx.baseContext
        }
        return (ctx as? Activity)?.javaClass?.name
    }

    fun isSettingsHomepage(context: Context): Boolean {
        val name = findActivityName(context)
        return if (name != null) {
            name.contains("SettingsHomepageActivity", false)
        } else {
            isCurrentSettingsHomepageActivity
        }
    }

    fun isPreferenceDirectlyBelowTarget(view: View, titles: Set<String>): Boolean {
        try {
            val bound = CoeTagStore.get(view, FIELD_BOUND_PREFERENCE) ?: return false
            val parent = CoeCardReflect.invoke(bound, "getParent") ?: return false
            val count = CoeCardReflect.invoke(parent, "getPreferenceCount") as? Int ?: return false
            var previous: Any? = null
            for (i in 0 until count) {
                val preference = CoeCardReflect.invoke(parent, "getPreference", i) ?: continue
                val visible = CoeCardReflect.invoke(preference, "isVisible") as? Boolean ?: false
                if (!visible) continue
                if (preference === bound) break
                previous = preference
            }
            if (previous != null) {
                val previousTitle = CoeCardReflect.invoke(previous, "getTitle")?.toString()
                if (previousTitle != null && titles.contains(previousTitle)) {
                    return CoeTagStore.get(previous, FIELD_CONFIRMED_HIGHLIGHT_TARGET) ==
                        java.lang.Boolean.TRUE
                }
            }
            return false
        } catch (t: Throwable) {
            CoeCardLog.error(
                TAG,
                "resolve-confirmed-previous-target",
                "view=${view.javaClass.name}",
                t,
            )
            return false
        }
    }

    fun targetTitles(source: String): Set<String> {
        if (cachedTargetTitlesSource != source) {
            val titles = source.split(",")
                .map { it.trim() }
                .filter { it.isNotEmpty() }
                .toSet()
            cachedTargetTitles = titles
            cachedTargetTitlesSource = source
        }
        return cachedTargetTitles
    }

    fun keepRippleFramesAlive(view: View) {
        CoeTagStore.put(
            view,
            FIELD_RIPPLE_FRAME_DEADLINE,
            SystemClock.uptimeMillis() + RIPPLE_FRAME_WINDOW_MS,
        )
        if (CoeTagStore.get(view, FIELD_RIPPLE_FRAME_RUNNABLE) is Runnable) return
        val frame = object : Runnable {
            override fun run() {
                val deadline = CoeTagStore.get(view, FIELD_RIPPLE_FRAME_DEADLINE) as? Long ?: 0L
                if (!view.isAttachedToWindow || SystemClock.uptimeMillis() >= deadline) {
                    CoeTagStore.remove(view, FIELD_RIPPLE_FRAME_RUNNABLE)
                    CoeTagStore.remove(view, FIELD_RIPPLE_FRAME_DEADLINE)
                } else {
                    view.invalidate()
                    view.postOnAnimation(this)
                }
            }
        }
        CoeTagStore.put(view, FIELD_RIPPLE_FRAME_RUNNABLE, frame)
        view.postOnAnimation(frame)
    }

    fun refreshHighlightedCardColors() {
        CoeCardColors.clearCache()
        val views = synchronized(CoeHighlightedCards.map) {
            CoeHighlightedCards.map.keys.toList()
        }
        for (view in views) {
            view.post { refreshHighlightedCard(view) }
        }
        CoeCardLog.info(TAG, "monet-refresh", "scheduled=${views.size}")
    }

    private fun refreshHighlightedCard(view: View) {
        if (!view.isAttachedToWindow) return
        try {
            val context: Context = view.context
            CoeCardReflect.setFieldValue(
                view,
                "mCardBackgroundColor",
                CoeCardColors.primaryContainer(context),
            )
            val titleView = view.findViewById(android.R.id.title) as? TextView
            if (titleView != null) {
                titleView.setTextColor(CoeCardColors.onPrimaryContainer(view.context))
            }
            view.background?.invalidateSelf()
            view.invalidate()
        } catch (t: Throwable) {
            CoeCardLog.error(TAG, "monet-refresh-card", "view=${view.javaClass.name}", t)
        }
    }
}
