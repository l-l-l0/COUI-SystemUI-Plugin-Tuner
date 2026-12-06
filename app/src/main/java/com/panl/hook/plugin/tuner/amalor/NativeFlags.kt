package com.panl.hook.plugin.tuner.amalor

import android.content.Context
import android.os.SystemClock
import android.provider.Settings
import com.panl.hook.plugin.tuner.AppCtx

/**
 * hook 侧的开关读取。
 *
 * Amalor 用 libxposed 的 getRemotePreferences，进程一启动就能读到；
 * 本模块走 Settings.Global，必须先有 Context。handleLoadPackage 阶段 Application
 * 还没创建，AppCtx.current() 返回 null —— 所以这里「读不到就当关」只适用于运行时判断，
 * 绝不能拿来决定钩子装不装（那样钩子永远装不上）。
 *
 * 读失败不写缓存时间戳，下一次调用会立刻重试；读成功后 500ms 内不再刷 binder。
 */
internal object NativeFlags {

    private const val TTL_MS = 500L

    @Volatile
    private var lastRead = 0L

    private val values = HashMap<String, Boolean>()

    fun get(key: String): Boolean {
        val now = SystemClock.elapsedRealtime()
        if (now - lastRead > TTL_MS) {
            synchronized(this) {
                if (now - lastRead > TTL_MS && reload()) lastRead = now
            }
        }
        return synchronized(this) { values[key] == true }
    }

    private fun reload(): Boolean {
        val context: Context = AppCtx.current() ?: return false
        return try {
            for (key in NativeOptions.ALL_KEYS) {
                values[key] = Settings.Global.getInt(context.contentResolver, key, 0) != 0
            }
            true
        } catch (_: Throwable) {
            false
        }
    }
}
