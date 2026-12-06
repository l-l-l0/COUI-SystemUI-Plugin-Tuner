package com.panl.hook.plugin.tuner.coe

import android.app.Activity
import android.content.Context
import android.content.ContextWrapper
import android.content.res.Resources
import android.text.TextUtils
import android.view.View
import android.view.ViewGroup
import android.view.ViewParent
import android.widget.TextView
import com.panl.hook.plugin.tuner.amalor.NativeRuntime
import java.util.WeakHashMap

/**
 * one.dot.couiexpressive.hooks.widget.ListHook 的移植版（老式 Xposed API）。
 *
 * 目标类 / 方法：
 *   com.coui.appcompat.preference.COUICustomLinearLayoutForPreference#onMeasure(int, int)  before
 *
 * COE 的 ListHook.handleLoadPackage 不做包名 / 总开关判断，只在回调里读 enable_summary_hook，
 * 这里保持一致。
 */
internal object CoeListHook {

    private const val TAG = "ListHook"

    private val resourceIds = WeakHashMap<Resources, MutableMap<String, PreferenceIds>>()

    private class PreferenceIds(val assignment: Int, val messageLayout: Int)

    @JvmStatic
    fun install(loader: ClassLoader) {
        val rt = NativeRuntime(loader)
        CoeCardLog.bind(rt)
        rt.installAlways("coe.list.group.onMeasure") {
            val cls = rt.type("com.coui.appcompat.preference.COUICustomLinearLayoutForPreference")
            val method = cls.getDeclaredMethod(
                "onMeasure",
                Integer.TYPE,
                Integer.TYPE,
            )
            rt.hookBefore("coe.list.hook.onMeasure", method) { chain ->
                if (!CoeGates.summary()) return@hookBefore
                onMeasure(chain.thisObject as? ViewGroup ?: return@hookBefore)
            }
        }
    }

    private fun onMeasure(viewGroup: ViewGroup) {
        val context = viewGroup.context
        val ids = preferenceIds(context)
        val assignment = ids.assignment
        val messageLayout = ids.messageLayout
        if (assignment == 0) return

        val assignmentView = viewGroup.findViewById(assignment) as? TextView
        val summaryView = viewGroup.findViewById(android.R.id.summary) as? TextView
        val titleView = viewGroup.findViewById(android.R.id.title) as? TextView
        val messageLayoutView: View? =
            if (messageLayout != 0) viewGroup.findViewById<View>(messageLayout) else null

        var parent: ViewParent? = viewGroup.parent
        var insideListSelected = false
        while (parent != null) {
            if (parent.javaClass.name.contains("ListSelected", false)) {
                insideListSelected = true
                break
            }
            parent = parent.parent
        }

        if (CoeConfig.bool("enable_list_title_color", true) && !insideListSelected && titleView != null) {
            CoeCardColors.listTitleColor(context)?.let { titleView.setTextColor(it) }
        }

        val activityName = findActivityName(context)
        if ((activityName != null &&
                activityName.contains("Settings\$StorageDashboardActivity", false)) ||
            assignmentView == null ||
            summaryView == null
        ) {
            return
        }

        val text = assignmentView.text
        val textColors = assignmentView.textColors
        if (TextUtils.isEmpty(text) || assignmentView.visibility != View.VISIBLE) return

        summaryView.text = text
        if (textColors != null) summaryView.setTextColor(textColors)
        summaryView.visibility = View.VISIBLE
        if (messageLayoutView != null) messageLayoutView.visibility = View.VISIBLE
        assignmentView.text = ""
        assignmentView.visibility = View.GONE
    }

    private fun findActivityName(context: Context?): String? {
        var ctx = context
        while (ctx is ContextWrapper) {
            if (ctx is Activity) return ctx.javaClass.name
            ctx = ctx.baseContext
        }
        return (ctx as? Activity)?.javaClass?.name
    }

    private fun preferenceIds(context: Context): PreferenceIds {
        synchronized(resourceIds) {
            val resources = context.resources
            val map = resourceIds.get(resources)
                ?: LinkedHashMap<String, PreferenceIds>().also { resourceIds.put(resources, it) }
            var ids = map[context.packageName]
            if (ids == null) {
                ids = PreferenceIds(
                    resources.getIdentifier("assignment", "id", context.packageName),
                    resources.getIdentifier("messageLayout", "id", context.packageName),
                )
                if (ids.assignment != 0 && ids.messageLayout != 0) {
                    map[context.packageName] = ids
                }
            }
            return ids
        }
    }
}
