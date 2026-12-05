package com.revo.livephoto6s.hook;


/**
 * 运行期配置。
 *
 * UI 写 SharedPreferences（模块进程），Hook 在目标进程用 XSharedPreferences 读同一份文件；
 * 模块清单里声明了 {@code xposedsharedprefs=true}，LSPosed 会把这份 prefs 放开读权限。
 *
 * 读失败（文件还不存在 / 权限异常）时一律回落到默认值：开、6 秒。
 */
public final class HookConfig {

    public static final String PKG_CAMERA = "com.oplus.camera";
    public static final String PKG_GALLERY = "com.coloros.gallery3d";

    /** UI 与 Hook 共用的 prefs 文件名 */
    public static final String PREFS = "livephoto6s_prefs";

    public static final String KEY_CAMERA = "fct_pop_camera";
    public static final String KEY_GALLERY = "fct_pop_gallery";
    public static final String KEY_SECONDS = "target_seconds";
    /** 相机内滑杆写入的精确时长（毫秒，3000..6000） */
    public static final String KEY_MS = "fct_pop_ms";
    /** 相册导出实况的秒数（3..60，和相机分开） */
    public static final String KEY_GALLERY_SEC = "fct_gallery_sec";
    /** 模块 UI 每次改设置都刷新，用来判断相机本地缓存是否过期 */
    public static final String KEY_REV = "fct_pop_rev";

    public static final int DEFAULT_SECONDS = 6;
    public static final int MIN_MS = 500;
    public static final int MAX_MS = 30000;

    private static volatile boolean sLoaded = false;
    private static volatile boolean sCamera = true;
    private static volatile boolean sGallery = true;
    private static volatile int sSeconds = DEFAULT_SECONDS;
    private static volatile long sTargetMs = DEFAULT_SECONDS * 1000L;
    private static volatile int sGallerySec = 60;
    private static volatile long sConfigRev = 0L;

    /* ==================== 相机键 ==================== */

    /**
     * 四个 max 键的公共后缀（单位毫秒）：
     *   com.oplus.camera.livephoto.video.max.duration
     *   com.oplus.camera.highpixel.livephoto.video.max.duration
     *   com.oplus.camera.lowmemory.livephoto.video.max.duration
     *   com.oplus.camera.6g.livephoto.video.max.duration
     *
     * 必须后缀匹配：测试机上真正生效的往往是 lowmemory 变体
     * （y3() 里 only.before.shutter 默认 true）。
     */
    public static final String CAM_MAX_SUFFIX = ".livephoto.video.max.duration";
    public static final String CAM_PROP_MAX = "persist.camera.livephoto.durationMax";

    /* ==================== 相册键 ==================== */

    public static final String GAL_FLAG_DYNAMIC = "feature_is_support_olive_export_dynamic_duration";
    public static final String GAL_MAX_SEC = "video_editor_olive_save_max_duration";
    /** 相册导出实况的时长上限（秒）：跟相机分开，上限 60 */
    public static final int GAL_MIN_SEC = 3;
    public static final int GAL_MAX_SEC_VALUE = 60;

    public static void load() {
        if (sLoaded) {
            return;
        }
        synchronized (HookConfig.class) {
            if (sLoaded) {
                return;
            }
            try {
                android.content.Context ctx = com.panl.hook.plugin.tuner.AppCtx.current();
                if (ctx == null) {
                    // 相册进程里 AppCtx 可能还没挂上（我们只给 SystemUI 挂了 attach 钩子），
                    // 退一步直接问 ActivityThread，否则这里会一直返回默认值，
                    // 设置页改的秒数/开关全部不生效。
                    try {
                        Object app = Class.forName("android.app.ActivityThread")
                                .getMethod("currentApplication").invoke(null);
                        if (app instanceof android.content.Context) {
                            ctx = (android.content.Context) app;
                        }
                    } catch (Throwable ignore) {
                    }
                }
                android.content.ContentResolver cr = ctx != null ? ctx.getContentResolver() : null;
                if (cr == null) {
                    // 进程刚起来时还没有 Application，等下一次访问再读
                    return;
                }
                if (cr != null) {
                    sCamera = android.provider.Settings.Global.getInt(cr, KEY_CAMERA, 1) != 0;
                    sGallery = android.provider.Settings.Global.getInt(cr, KEY_GALLERY, 1) != 0;
                    int ms = android.provider.Settings.Global.getInt(cr, KEY_MS, DEFAULT_SECONDS * 1000);
                    sTargetMs = (ms >= MIN_MS && ms <= MAX_MS) ? ms : DEFAULT_SECONDS * 1000L;
                    sSeconds = clampSeconds(Math.round(sTargetMs / 1000f));
                    int gs = android.provider.Settings.Global.getInt(cr, KEY_GALLERY_SEC, 60);
                    sGallerySec = Math.max(GAL_MIN_SEC, Math.min(GAL_MAX_SEC_VALUE, gs));
                    sConfigRev = android.provider.Settings.Global.getLong(cr, KEY_REV, 0L);
                }
                XLog.i("config: camera=" + sCamera + " gallery=" + sGallery + " ms=" + sTargetMs);
            } catch (Throwable t) {
                XLog.w("config read failed, use defaults: " + t);
            }
            sLoaded = true;
        }
    }

    /** 拿到 Application 之后强制重读一次（安装时还没有 context，读到的是默认值）。 */
    public static synchronized void reload() {
        sLoaded = false;
        load();
    }

    public static boolean cameraEnabled() {
        load();
        return sCamera;
    }

    public static boolean galleryEnabled() {
        load();
        if (sLoaded) return sGallery;
        Integer direct = readNow(KEY_GALLERY);
        return direct == null || direct != 0;
    }

    public static int seconds() {
        load();
        return clampSeconds(Math.round(sTargetMs / 1000f));
    }

    public static long targetMs() {
        load();
        return sTargetMs;
    }

    private static volatile boolean sLoggedGallerySec = false;

    /**
     * 相册进程里第一次读配置往往发生在 Application 之前（读不到，只能拿默认值）。
     * 所以这里不等缓存：没缓存成功就直接现场读一次，保证拿到的永远是用户设置的值。
     */
    private static Integer readNow(String key) {
        try {
            android.content.Context ctx = com.panl.hook.plugin.tuner.AppCtx.current();
            if (ctx == null) {
                Object app = Class.forName("android.app.ActivityThread")
                        .getMethod("currentApplication").invoke(null);
                if (app instanceof android.content.Context) ctx = (android.content.Context) app;
            }
            if (ctx == null) return null;
            return android.provider.Settings.Global.getInt(ctx.getContentResolver(), key, 60);
        } catch (Throwable t) {
            return null;
        }
    }

    /** 相册侧导出的秒数（3..60） */
    public static int gallerySeconds() {
        load();
        int value = sLoaded ? sGallerySec : 60;
        Integer direct = null;
        if (!sLoaded) {
            direct = readNow(KEY_GALLERY_SEC);
            if (direct != null) {
                value = Math.max(GAL_MIN_SEC, Math.min(GAL_MAX_SEC_VALUE, direct));
            }
        }
        // 只在真正拿到值时打一次（进程刚起来时没有 context，读到的是默认值，不该当结论）
        if (!sLoggedGallerySec && (sLoaded || direct != null)) {
            sLoggedGallerySec = true;
            XLog.i("gallery seconds=" + value + (sLoaded ? " (cache)" : " (direct)"));
        }
        return value;
    }

    /** 相册侧用的上限（毫秒），与相机拍摄互不影响 */
    public static long galleryTargetMs() {
        return gallerySeconds() * 1000L;
    }

    public static long configRev() {
        load();
        return sConfigRev;
    }

    /** 相机内滑杆实时改的时长，立刻对下一次拍摄生效 */
    public static void setRuntimeMs(long ms) {
        sTargetMs = Math.max(MIN_MS, Math.min(MAX_MS, ms));
    }

    private static int clampSeconds(int s) {
        return s < 1 ? 1 : (s > 30 ? 30 : s);
    }

    public static boolean isCameraMaxKey(String key) {
        return key != null
                && key.length() > CAM_MAX_SUFFIX.length()
                && key.startsWith("com.oplus.camera")
                && key.endsWith(CAM_MAX_SUFFIX);
    }

    private HookConfig() {
    }
}
