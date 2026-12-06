package com.panl.hook.plugin.tuner.coe

import android.content.Context
import com.panl.hook.plugin.tuner.amalor.NativeRuntime

/**
 * 移植自 COE `one.dot.couiexpressive.hooks.widget.SettingsThemeUtilsHook`。
 *
 * 原始行为：只在 `com.android.settings` 进程里，把
 *   - com.oplus.settings.utils.ThemeUtils#isRejectTheme(Context)
 *   - com.coui.appcompat.theme.COUIThemeOverlay#isRejectTheme(Context)
 * 两个候选类里能找到的那个方法改成永远返回 true（设置页静态壁纸图标配色修复）。
 *
 * 开关：cr.L -> ho.o0("enable_settings_static_wallpaper_icon_color_fix", false)
 *   真实键名 "widget.enable_settings_static_wallpaper_icon_color_fix"，别名 "enable_settings_static_wallpaper_icon_color_fix"。
 * COE 是「装 hook 时读开关」，这里改成「装 hook、运行时每次判断」，所以 install 不看开关。
 */
internal object CoeSettingsThemeUtilsHook {

    /** 调用方（MainHook）需要自己按包名过滤：只有这个包才调用 install。 */
    const val PACKAGE = "com.android.settings"

    private const val TAG = "SettingsThemeUtilsHook"
    private const val TARGET_METHOD = "isRejectTheme"

    private const val KEY = "widget.enable_settings_static_wallpaper_icon_color_fix"
    private const val KEY_ALIAS = "enable_settings_static_wallpaper_icon_color_fix"
    private const val KEY_DEFAULT = false

    private val TARGET_CLASSES = listOf(
        "com.oplus.settings.utils.ThemeUtils",
        "com.coui.appcompat.theme.COUIThemeOverlay",
    )

    @JvmStatic
    fun install(loader: ClassLoader) {
        val runtime = NativeRuntime(loader)
        runtime.installAlways("coe:settings-theme-utils") {
            var foundClasses = 0
            var hooked = 0
            for (name in TARGET_CLASSES) {
                val target = CoeRefl.findClass(loader, name)
                if (target == null) {
                    CoeLog.info(TAG, "target-probe $name not found")
                    continue
                }
                foundClasses++
                val method = CoeRefl.declaredMethod(target, TARGET_METHOD, Context::class.java)
                if (method == null) {
                    CoeLog.info(TAG, "install-$name: #$TARGET_METHOD(Context) unavailable")
                    continue
                }
                runtime.hookResult("coe:settings-theme-utils:${target.name}", method) { _, _ ->
                    if (coeBool(KEY, KEY_ALIAS, KEY_DEFAULT)) true else NativeRuntime.KEEP
                }
                hooked++
                CoeLog.info(TAG, "install: $name#$TARGET_METHOD(Context) now always returns true when enabled")
            }
            if (hooked == 0) {
                CoeLog.info(
                    TAG,
                    "target-unavailable: no compatible $TARGET_METHOD(Context) target hooked; " +
                        "foundClasses=$foundClasses candidates=${TARGET_CLASSES.size}",
                )
            }
        }
    }
}
