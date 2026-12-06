package com.panl.hook.plugin.tuner.amalor;

/**
 * 从 Amalor 移植过来的两项功能的开关键（Settings.Global）。
 *
 * 原模块用 libxposed 的 remote preferences；本模块统一走 Settings.Global，
 * 所以键名换成 fct_ 前缀，语义保持一致：
 *   K_BACK_PANEL      = Amalor 的 native_back_panel（原生返回面板 + 原生触感方案）
 *   K_BACK_PREDICTIVE = Amalor 的 native_back_predictive_animation（原生预测性返回动画）
 *   K_BACK_HAPTICS    = Amalor 的 native_back_haptics（跟随原生面板的触感）
 *   K_WETYPE_FONT     = Amalor 的 wetype_follow_system_font（微信输入法跟随系统字体）
 */
public final class NativeOptions {

    public static final String K_BACK_PANEL = "fct_native_back_panel";
    public static final String K_BACK_PREDICTIVE = "fct_native_back_predictive";
    public static final String K_BACK_HAPTICS = "fct_native_back_haptics";
    public static final String K_WETYPE_FONT = "fct_wetype_system_font";
    /** 桌面角标跟随图标取色（Amalor 的 launcher_colorful_notification_dot） */
    public static final String K_LAUNCHER_DOT = "fct_launcher_colorful_dot";

    public static final String WETYPE_PKG = "com.tencent.wetype";
    /** 微信输入法自绘键盘加载的字体资源 */
    public static final String WETYPE_FONT_ASSET = "fonts/WE-Regular.ttf";

    public static final String[] ALL_KEYS = {
            K_BACK_PANEL, K_BACK_PREDICTIVE, K_BACK_HAPTICS, K_WETYPE_FONT, K_LAUNCHER_DOT
    };

    private NativeOptions() {
    }
}
