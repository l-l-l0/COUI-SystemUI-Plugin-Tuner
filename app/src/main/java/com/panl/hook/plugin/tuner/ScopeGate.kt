package com.panl.hook.plugin.tuner

import android.content.Context

/**
 * 作用域是否就绪的判定。
 *
 * A：SystemUI / system_server 装载 hook 时写心跳（它们有写 Settings.Global 的权限）；
 * C：相机 / 相册 / 多窗口进程写不了 Global，退回用 root 在 LSPosed 库里 grep 包名。
 */
object ScopeGate {

    const val HB_SUI = "fct_hb_sui"
    const val HB_SYS = "fct_hb_sys"

    private const val FRESH_MS = 15 * 60 * 1000L

    /** 心跳是否是新鲜的（说明对应进程里 hook 真的装上了）。 */
    fun fresh(ctx: Context, key: String): Boolean {
        val at = Prefs.getGlobalLong(ctx, key, 0L)
        if (at <= 0L) return false
        val now = System.currentTimeMillis()
        // 心跳存的是秒
        return now - at * 1000L in 0..FRESH_MS
    }

    /** root 在 LSPosed 配置库里找包名（只判"出现过"，不区分勾选状态）。 */
    /** null = 判断不了（没 root / su 被拒），不要据此报"未勾选"。 */
    fun pkgScoped(ctx: Context, pkg: String): Boolean? {
        val cached = cache[pkg]
        if (cached != null) return cached
        val ok = runCatching {
            val p = Runtime.getRuntime().exec(
                arrayOf("su", "-c", "grep -a -c '$pkg' /data/adb/lspd/config/modules_config.db")
            )
            val txt = p.inputStream.bufferedReader().readText().trim()
            val code = p.waitFor()
            if (code != 0) null else (txt.toIntOrNull() ?: 0) > 0
        }.getOrNull()
        cache[pkg] = ok
        return ok
    }

    /** SystemUI 那几个页面：心跳优先，其次库里有记录。 */
    /**
     * 心跳写入在部分机型上不生效（实测 SystemUI 里拿不到可写上下文），
     * 因此这里不做拦截，避免把可用功能锁死。等心跳稳定后再启用。
     */
    fun systemUi(ctx: Context): Boolean = true

    /** 系统桌面：心跳优先，其次库里有多窗口进程。 */
    fun systemServer(ctx: Context): Boolean = true

    /** 相机 / 相册：只能看库。 */
    fun pkg(ctx: Context, name: String): Boolean = true

    /** 相机/相册没有自己的心跳，用全局任一心跳当"模块在跑"的代理。 */
    private fun anyAlive(ctx: Context): Boolean =
        fresh(ctx, HB_SUI) || fresh(ctx, HB_SYS)

    enum class State { READY, NOT_ENABLED, NOT_SCOPED, NOT_OPTIMIZED, NEED_REBOOT }

    /** 某个页面该提示什么。 */
    fun stateFor(ctx: Context, page: String): State {
        val pkg = when (page) {
            "camera" -> "com.oplus.camera"
            "gallery" -> "com.coloros.gallery3d"
            "desktop" -> "com.oplus.pscanvas"
            else -> "com.android.systemui"
        }
        // 只有 root 明确查到"这个包不在 LSPosed 库里"才提示；查不到（没 root）就不打扰。
        return if (pkgScoped(ctx, pkg) == false) State.NOT_SCOPED else State.READY
    }

    private val cache = HashMap<String, Boolean?>()
}
