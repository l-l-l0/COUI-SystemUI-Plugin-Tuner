package com.panl.hook.plugin.tuner.amalor

import android.content.Context
import android.os.SystemClock
import android.provider.Settings
import com.panl.hook.plugin.tuner.AppCtx

/**
 * hook 侧的开关读取。
 *
 * Amalor 用 libxposed 的 getRemotePreferences + 变更监听；本模块走 Settings.Global，
 * 这里做 500ms 的进程内缓存，避免手势逐帧回调里刷 binder。
 * 拿不到 Context（进程刚起）时一律按「关」处理，功能保持原厂行为。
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
                if (now - lastRead > TTL_MS) {
                    lastRead = now
                    reload()
                }
            }
        }
        return synchronized(this) { values[key] == true }
    }

    private fun reload() {
        val context: Context = AppCtx.current() ?: return
        try {
            for (key in NativeOptions.ALL_KEYS) {
                values[key] = Settings.Global.getInt(context.contentResolver, key, 0) != 0
            }
        } catch (_: Throwable) {
            // 读不到就沿用上一次的值
        }
    }
}
