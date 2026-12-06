package com.panl.hook.plugin.tuner.amalor

/**
 * 桌面角标取色的安装入口。
 *
 * 与其它移植一致：钩子无条件安装，是否生效由运行时开关
 * （fct_launcher_colorful_dot）判断；安装失败只记一条日志，不影响桌面预测性返回。
 */
object LauncherBadgeHooks {

    @JvmStatic
    fun install(loader: ClassLoader) {
        val runtime = LauncherRuntime(NativeRuntime(loader))
        runCatching { LauncherNotificationDotColorHook(runtime).install() }
            .onFailure { runtime.failure("install notification dot color hooks", it) }
    }
}
