package com.panl.hook.plugin.tuner.panorama;

import android.content.ContentResolver;
import android.provider.Settings;

/**
 * 系统桌面（全景虚拟屏）的开关与窗口数，走 Settings.Global，
 * system_server / pscanvas 读它不需要任何权限。
 */
public final class Prefs {

    static final String K_ON = "fct_desktop_on";
    static final String K_NUM = "fct_desktop_num";
    static final int DEF_NUM = 3;

    private static ContentResolver resolver() {
        try {
            Class<?> at = Class.forName("android.app.ActivityThread");
            Object app = at.getMethod("currentActivityThread").invoke(null);
            if (app == null) app = at.getMethod("systemMain").invoke(null);
            android.content.Context ctx = (android.content.Context)
                    at.getMethod("getSystemContext").invoke(app);
            return ctx.getContentResolver();
        } catch (Throwable t) {
            return null;
        }
    }

    public static boolean enabled() {
        ContentResolver cr = resolver();
        // system_server 里拿不到 ContentResolver 时直接放行：
        // 否则开关一开也装不上 hook，功能表现为"完全没效果"
        if (cr == null) return true;
        try {
            return Settings.Global.getInt(cr, K_ON, 0) != 0;
        } catch (Throwable t) {
            return false;
        }
    }

    static boolean getBool(String key, boolean def) {
        ContentResolver cr = resolver();
        if (cr == null) return def;
        try {
            if ("float".equals(key)) return Settings.Global.getInt(cr, "fct_desktop_float", 1) != 0;
            return def;
        } catch (Throwable t) {
            return def;
        }
    }

    static int getInt(String key, int def) {
        ContentResolver cr = resolver();
        if (cr == null) return def;
        try {
            if ("num".equals(key)) return Settings.Global.getInt(cr, K_NUM, def);
            return def;
        } catch (Throwable t) {
            return def;
        }
    }

    private Prefs() {
    }
}
