package com.panl.hook.plugin.tuner

import android.content.Intent
import android.net.Uri
import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.BackHandler
import androidx.activity.compose.setContent
import androidx.activity.enableEdgeToEdge
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.unit.dp
import com.panl.pui.PuiButton
import com.panl.pui.PuiButtonStyle
import com.panl.pui.PuiGroup
import com.panl.pui.PuiListRow
import com.panl.pui.PuiPageTitle
import com.panl.pui.PuiTheme
import com.panl.pui.rememberStatusBarHeight
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import org.json.JSONObject
import java.net.HttpURLConnection
import java.net.URL

/** 在线更新：读 GitHub Releases 的最新版，和本地 versionName 比对。 */
class UpdateActivity : ComponentActivity() {
    override fun onCreate(b: Bundle?) {
        super.onCreate(b)
        enableEdgeToEdge()
        setContent {
            PuiTheme {
                UpdateScreen(onBack = { finish() })
            }
        }
    }
}

private const val REPO = "sakurakingfifth-debug/COUI-SystemUI-Plugin-Tuner"
private const val API = "https://api.github.com/repos/$REPO/releases/latest"
private const val RELEASES = "https://github.com/$REPO/releases"

private data class Release(
    val tag: String,
    val name: String,
    val body: String,
    val url: String,
    val published: String
)

private fun fetchLatest(): Release? = runCatching {
    val conn = (URL(API).openConnection() as HttpURLConnection).apply {
        connectTimeout = 8000
        readTimeout = 8000
        setRequestProperty("Accept", "application/vnd.github+json")
    }
    conn.inputStream.bufferedReader().use { it.readText() }.let { s ->
        val o = JSONObject(s)
        Release(
            tag = o.optString("tag_name"),
            name = o.optString("name"),
            body = o.optString("body"),
            url = o.optString("html_url", RELEASES),
            published = o.optString("published_at").take(10)
        )
    }
}.getOrNull()

@Composable
private fun UpdateScreen(onBack: () -> Unit) {
    val ctx = LocalContext.current
    BackHandler { onBack() }
    val statusH = rememberStatusBarHeight()
    val scheme = MaterialTheme.colorScheme
    val local = remember {
        runCatching {
            ctx.packageManager.getPackageInfo(ctx.packageName, 0).versionName ?: "-"
        }.getOrDefault("-")
    }
    var release by remember { mutableStateOf<Release?>(null) }
    var loading by remember { mutableStateOf(true) }
    var failed by remember { mutableStateOf(false) }
    var reload by remember { mutableStateOf(0) }
    val rel = release

    LaunchedEffect(reload) {
        loading = true
        failed = false
        val r = withContext(Dispatchers.IO) { fetchLatest() }
        release = r
        failed = r == null
        loading = false
    }

    LazyColumn(
        modifier = Modifier
            .fillMaxSize()
            .background(scheme.surface),
        contentPadding = PaddingValues(start = 16.dp, end = 16.dp, top = statusH + 20.dp, bottom = 40.dp)
    ) {
        item { PuiPageTitle("在线更新") }

        item {
            PuiGroup(title = "版本") {
                PuiListRow(
                    icon = null,
                    vector = null,
                    title = "当前版本",
                    subtitle = local,
                    showDivider = true,
                    showChevron = false
                )
                PuiListRow(
                    icon = null,
                    vector = null,
                    title = "最新版本",
                    subtitle = when {
                        loading -> "检查中…"
                        failed -> "获取失败，点下方重试"
                        else -> rel?.tag?.ifBlank { rel.name } ?: "-"
                    },
                    showDivider = false,
                    showChevron = false
                )
            }
        }

        item {
            Spacer(Modifier.height(20.dp))
            PuiGroup(title = "更新说明") {
                Column(Modifier.padding(16.dp), verticalArrangement = Arrangement.spacedBy(6.dp)) {
                    Text(
                        when {
                            loading -> "正在获取…"
                            failed -> "没能连上 GitHub，检查网络后重试。"
                            rel?.body.isNullOrBlank() -> "这个版本没有写说明。"
                            else -> rel?.body ?: ""
                        },
                        style = MaterialTheme.typography.bodyMedium,
                        color = scheme.onSurfaceVariant
                    )
                    if (!rel?.published.isNullOrBlank()) {
                        Spacer(Modifier.height(4.dp))
                        Text(
                            "发布于 ${rel?.published}",
                            style = MaterialTheme.typography.labelSmall,
                            color = scheme.onSurfaceVariant
                        )
                    }
                }
            }
        }

        item {
            Spacer(Modifier.height(20.dp))
            PuiButton(
                "重新检查",
                onClick = { reload++ },
                modifier = Modifier.fillMaxWidth(),
                style = PuiButtonStyle.Tonal
            )
            Spacer(Modifier.height(10.dp))
            PuiButton(
                "打开发布页",
                onClick = {
                    ctx.startActivity(Intent(Intent.ACTION_VIEW, Uri.parse(RELEASES)))
                },
                modifier = Modifier.fillMaxWidth(),
                style = PuiButtonStyle.Filled
            )
        }
    }
}
