package com.panl.hook.plugin.tuner.coe

import android.content.Context
import android.os.SystemClock
import android.provider.Settings
import com.panl.hook.plugin.tuner.AppCtx

/**
 * COE 模块配置在 Settings.Global 上的映射。
 *
 * COE 自己用 libxposed 的 remote preferences（SharedPreferences）存配置，键名就是它源码里的
 * 那些 `enable_card_hook` / `large_radius` 之类；本模块统一走 Settings.Global，
 * 所以这里统一加 `fct_coe_` 前缀，键名其余部分保持一致，缺省值由调用方按 COE 的默认值传。
 *
 * 读取带 500ms 进程内缓存（手势 / 绘制回调里不能刷 binder）；拿不到 Context 时返回缺省值。
 */
internal object CoeConfig {

    private const val PREFIX = "fct_coe_"
    private const val TTL_MS = 500L

    private val cache = HashMap<String, Pair<Long, String?>>()

    /** 原始值：未设置返回 null */
    fun raw(key: String): String? {
        val now = SystemClock.elapsedRealtime()
        synchronized(this) {
            val hit = cache[key]
            if (hit != null && now - hit.first < TTL_MS) return hit.second
        }
        val context: Context = AppCtx.current() ?: return null
        val value = try {
            Settings.Global.getString(context.contentResolver, PREFIX + key)
        } catch (_: Throwable) {
            null
        }
        synchronized(this) { cache[key] = now to value }
        return value
    }

    fun bool(key: String, def: Boolean): Boolean = when (val v = raw(key)) {
        null, "" -> def
        "1", "true", "TRUE", "on" -> true
        "0", "false", "FALSE", "off" -> false
        else -> v.toBooleanStrictOrNull() ?: def
    }

    fun int(key: String, def: Int): Int = raw(key)?.trim()?.toIntOrNull() ?: def

    fun float(key: String, def: Float): Float = raw(key)?.trim()?.toFloatOrNull() ?: def

    fun string(key: String, def: String): String = raw(key)?.takeIf { it.isNotEmpty() } ?: def

    fun stringSet(key: String, def: String): String = string(key, def)
}
