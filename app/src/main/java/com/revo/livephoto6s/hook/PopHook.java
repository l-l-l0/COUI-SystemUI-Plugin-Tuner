package com.revo.livephoto6s.hook;

import android.app.Application;
import android.content.pm.PackageInfo;

import de.robv.android.xposed.callbacks.XC_LoadPackage.LoadPackageParam;

/**
 * 模块入口。
 *
 * 作用域只有两个包：
 *   com.oplus.camera          —— 相机拍摄端（3s -> 6s）
 *   com.coloros.gallery3d     —— 相册「视频编辑 -> 导出为实况照片」（3s -> 6s）
 *
 * 设计原则：只替换「配置读取」的返回值，不碰编码器/媒体写入逻辑，
 * 关闭作用域即原样恢复。
 */
public final class PopHook {

    /** 由主模块在相机 / 相册进程里调用。 */
    public static void install(LoadPackageParam lp) {
        if (lp == null || lp.packageName == null) {
            return;
        }

        if (HookConfig.PKG_CAMERA.equals(lp.packageName)) {
            HookConfig.load();
            // 相机侧的时长 hook 始终安装（录制规则跟随官方，不受开关影响）；
            // 开关只控制"实况进度条"是否出现，判断放在 LivePhotoPanel.show() 里

            logVersion(lp, "camera");
            CameraHooks.install(lp.classLoader);
            return;
        }

        if (HookConfig.PKG_GALLERY.equals(lp.packageName)) {
            HookConfig.load();
            if (!HookConfig.galleryEnabled()) {
                XLog.i("gallery hooks disabled by user");
                return;
            }
            logVersion(lp, "gallery");
            GalleryHooks.install(lp.classLoader, lp.appInfo != null ? lp.appInfo.sourceDir : null);
        }
    }

    /** 只打日志，不做阻断：混淆名在同一个大版本内稳定，类不存在时各 Hook 点自己会跳过 */
    private static void logVersion(LoadPackageParam lp, String tag) {
        try {
            android.content.Context app = com.panl.hook.plugin.tuner.AppCtx.current();
            if (app == null) {
                return;
            }
            PackageInfo pi = app.getPackageManager().getPackageInfo(lp.packageName, 0);
            XLog.i(tag + " version " + pi.versionName + " (" + pi.getLongVersionCode() + ")");
        } catch (Throwable ignore) {
        }
    }
}
