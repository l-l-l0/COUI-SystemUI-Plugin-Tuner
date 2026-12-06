package com.panl.hook.plugin.tuner.amalor

/**
 * 移植自 Amalor 的 NativeFeatureHooks 里与返回手势相关的部分。
 *
 * 注意：这里**不按开关决定是否安装**。
 * Amalor 在进程启动时就能读 remote preferences，所以它按开关挑着装；
 * 本模块的开关在 Settings.Global 里，handleLoadPackage 阶段还拿不到 Context，
 * 读出来永远是「关」，照抄它的挑装逻辑会让钩子一个都装不上。
 * 改为：钩子全部装上，是否生效由各钩子内部的运行时开关判断（面板 / 预测动画 /
 * 触感在每次手势里都会重新读 NativeFlags），关掉时行为与原厂一致。
 */
object NativeBackHooks {

    @JvmStatic
    fun install(loader: ClassLoader) {
        val runtime = NativeRuntime(loader)
        // 每个钩子单独兜底：某一个在当前 ROM 上装不上，不影响另外两个。
        runtime.installAlways("native-back-panel") { AospBackPanelHook(runtime).install() }
        runtime.installAlways("native-back-haptics") { BackGestureHapticsHook(runtime).install() }
        runtime.installAlways("native-back-predictive") { BackGesturePredictionHook(runtime).install() }
        runtime.info(
            "back hooks installed; panel=${runtime.enabled(NativeOptions.K_BACK_PANEL)}, " +
                "predictive=${runtime.enabled(NativeOptions.K_BACK_PREDICTIVE)} (flags read at runtime)"
        )
    }
}
