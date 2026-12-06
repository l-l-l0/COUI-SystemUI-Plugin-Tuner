package com.panl.hook.plugin.tuner

import android.content.Context

/**
 * 首次安装：把所有功能开关写成「关」。
 * 只跑一次（用 fct_first_run_done 标记），之后用户自己开过什么不会被重置。
 */
object FirstRun {

    private const val FLAG = "fct_first_run_done"

    private val SWITCHES = listOf(
        Const.K_ENABLED,
        "fct_nav_on",
        "backstyle_pill_blur_on",
        "backstyle_pill_sidebar",
        "fct_desktop_on",
        "fct_pop_camera",
        "fct_pop_gallery"
    )

    fun apply(ctx: Context) {
        if (Prefs.getBool(ctx, FLAG, false)) return
        for (k in SWITCHES) {
            runCatching { Prefs.putGlobalAsync(ctx, k, 0) }
        }
        Prefs.putGlobalAsync(ctx, FLAG, 1)
    }
}
