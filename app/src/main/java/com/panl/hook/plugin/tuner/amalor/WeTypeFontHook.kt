package com.panl.hook.plugin.tuner.amalor

import android.content.res.AssetManager
import android.graphics.Typeface
import de.robv.android.xposed.XC_MethodHook
import de.robv.android.xposed.XposedBridge

/**
 * 移植自 Amalor 的 WeTypeFontHook。
 *
 * 微信输入法 4.0.1 的自绘键盘会在调 setTypeface 之前先从这个 asset 加载字体，
 * 这里直接换成系统默认字体，键盘就跟随系统字体了。
 */
object WeTypeFontHook {

    @JvmStatic
    fun install() {
        val create = Typeface::class.java.getDeclaredMethod(
            "createFromAsset", AssetManager::class.java, String::class.java
        )
        XposedBridge.hookMethod(create, object : XC_MethodHook() {
            override fun beforeHookedMethod(param: MethodHookParam) {
                try {
                    if (param.args?.getOrNull(1) == NativeOptions.WETYPE_FONT_ASSET &&
                        NativeFlags.get(NativeOptions.K_WETYPE_FONT)
                    ) {
                        param.result = Typeface.DEFAULT
                    }
                } catch (t: Throwable) {
                    XposedBridge.log("[FCT-Native] wetype font hook failed: $t")
                }
            }
        })
        XposedBridge.log("[FCT-Native] WeType keyboard system font hook installed")
    }
}
