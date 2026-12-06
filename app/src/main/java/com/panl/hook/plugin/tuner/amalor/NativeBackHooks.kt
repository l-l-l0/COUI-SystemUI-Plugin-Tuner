package com.panl.hook.plugin.tuner.amalor

/**
 * 移植自 Amalor 的 NativeFeatureHooks 里与返回手势相关的部分。
 *
 * 开关在进程启动时判定一次（与上游一致），所以改完开关需要重启系统界面才生效；
 * 面板 / 预测动画内部仍会逐次读开关做兜底判断。
 */
object NativeBackHooks {

    @JvmStatic
    fun install(loader: ClassLoader) {
        val runtime = NativeRuntime(loader)
        val nativeBack = runtime.enabled(NativeOptions.K_BACK_PANEL)
        runtime.install(NativeOptions.K_BACK_PANEL) { AospBackPanelHook(runtime).install() }
        runtime.install(NativeOptions.K_BACK_HAPTICS, nativeBack) { BackGestureHapticsHook(runtime).install() }
        runtime.install(
            NativeOptions.K_BACK_PREDICTIVE,
            nativeBack || runtime.enabled(NativeOptions.K_BACK_PREDICTIVE)
        ) { BackGesturePredictionHook(runtime).install() }
    }
}
