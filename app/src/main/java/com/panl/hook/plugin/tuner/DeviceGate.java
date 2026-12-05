package com.panl.hook.plugin.tuner;

import java.lang.reflect.Method;

/**
 * 机型闸门：只有 OPPO Find X10 Pro Max（PMX110）才允许挂 POP 的相机钩子。
 *
 * 这几条 build.prop 必须**全部**对上：
 *   ro.vendor.oplus.market.name     = OPPO Find X10 Pro Max
 *   ro.product.vendor.manufacturer  = OPPO
 *   ro.product.odm.manufacturer     = OPPO
 *   ro.product.name                 = PMX110
 *   ro.product.model                = PMX110
 *
 * 其它机型上 POP 的混淆类名/方法签名对不上，硬挂只会报一堆 NoSuchMethod，
 * 所以这里直接拦在入口。
 */
public final class DeviceGate {

    public static final String MARKET = "OPPO Find X10 Pro Max";
    public static final String NAME = "PMX110";
    public static final String MODEL = "PMX110";

    public static String marketName() {
        return prop("ro.vendor.oplus.market.name", "");
    }

    public static String vendorManufacturer() {
        return prop("ro.product.vendor.manufacturer", "");
    }

    public static String odmManufacturer() {
        return prop("ro.product.odm.manufacturer", "");
    }

    public static String productName() {
        return prop("ro.product.name", "");
    }

    public static String productModel() {
        return prop("ro.product.model", "");
    }

    /** 五条 build.prop 是否全部匹配。 */
    public static boolean isSupported() {
        return MARKET.equals(marketName())
                && "OPPO".equals(vendorManufacturer())
                && "OPPO".equals(odmManufacturer())
                && NAME.equals(productName())
                && MODEL.equals(productModel());
    }

    /**
     * POP 功能是否启用 —— 只认机型，没有手动开关。
     *
     * 实况时长、刻度条不归这里管，它们在 CameraHooks 里装在闸门之前，任何机型都生效。
     */
    public static boolean popEnabled() {
        return isSupported();
    }

    /** 日志用的一行摘要。 */
    public static String summary() {
        return "market=" + marketName()
                + " vendor=" + vendorManufacturer()
                + " odm=" + odmManufacturer()
                + " product=" + productName()
                + " model=" + productModel();
    }

    private static String prop(String key, String def) {
        try {
            Class<?> c = Class.forName("android.os.SystemProperties");
            Method m = c.getMethod("get", String.class, String.class);
            Object v = m.invoke(null, key, def);
            if (v instanceof String) {
                return (String) v;
            }
        } catch (Throwable ignored) {
        }
        return def;
    }

    private DeviceGate() {
    }
}
