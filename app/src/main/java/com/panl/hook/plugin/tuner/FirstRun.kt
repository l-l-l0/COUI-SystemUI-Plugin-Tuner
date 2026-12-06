package com.panl.hook.plugin.tuner

import android.content.Context

/**
 * 首次安装：把所有功能开关写成「关」。
 * 只跑一次（用 fct_first_run_done 标记），之后用户自己开过什么不会被重置。
 */
object FirstRun {

    private const val FLAG = "fct_first_run_done"
    private const val FLAG_COE = "fct_coe_first_run_done"

    private val SWITCHES = listOf(
        Const.K_ENABLED,
        "fct_nav_on",
        "backstyle_pill_blur_on",
        "backstyle_pill_sidebar",
        "fct_desktop_on",
        "fct_pop_camera",
        "fct_pop_gallery"
    )

    /**
     * COE 移植功能的开关：COE 自己的默认值大多是「开」，
     * 这里统一写成「关」，不写的话装上模块设置页就被改了。
     * 带前缀和不带前缀两个键都写（各 hook 读法不一样）。
     */
    private val COE_SWITCHES = listOf(
        "widget.enable_card_hook",
        "widget.enable_ripple_hook",
        "widget.enable_target_hook",
        "widget.enable_summary_hook",
        "widget.enable_list_title_color",
        "widget.enable_switch_hook",
        "widget.enable_toolbar_hook",
        "widget.enable_home_header_hook",
        "widget.enable_overscroll_hook",
        "widget.enable_button_hook",
        "widget.enable_settings_static_wallpaper_icon_color_fix",
        "systemui.enable_stock_udfps_icon",
        "systemui.enable_udfps_success_ripple",
        "systemui.use_hdr_udfps_press_effect"
    )

    fun apply(ctx: Context) {
        if (!Prefs.getBool(ctx, FLAG, false)) {
            for (k in SWITCHES) {
                runCatching { Prefs.putGlobalAsync(ctx, k, 0) }
            }
            Prefs.putGlobalAsync(ctx, FLAG, 1)
        }
        if (!Prefs.getBool(ctx, FLAG_COE, false)) {
            for (k in COE_SWITCHES) {
                val alias = k.substringAfter('.', k)
                runCatching { Prefs.putGlobalAsync(ctx, "fct_coe_$k", 0) }
                runCatching { Prefs.putGlobalAsync(ctx, "fct_coe_$alias", 0) }
            }
            Prefs.putGlobalAsync(ctx, FLAG_COE, 1)
        }
    }
}
