package com.panl.hook.plugin.tuner.coe

import android.graphics.Path
import kotlin.math.abs
import kotlin.math.atan2
import kotlin.math.ceil
import kotlin.math.cos
import kotlin.math.sin
import kotlin.math.sqrt
import kotlin.math.tan

/**
 * c51 / b51 的等价重写：SVG path data → android.graphics.Path。
 *
 * 解析规则（androidx PathParser 的语义，和 c51.a 一致）：
 * - 以「命令字母」切段，命令字母 = A-Z / a-z 中除 e、E 之外的字符（e/E 是科学计数法）
 * - 段内从下标 1 开始扫数字：空格/逗号结束当前数字；`-` 在「不是数字开头且前一个字符不是 e/E」
 *   时结束当前数字且下一个数字从它开始；`.` 在本数字已出现过小数点时结束当前数字
 * - Z/z 段不带参数；段内命令字母后缺参数时按「隐式重复」处理（M→L、m→l 由构建阶段判断）
 *
 * 构建规则（c51.b）：维护 cur / lastCtrl / subpathStart / prevCmd，
 * S/s 的控制点用上一次三次曲线的控制点镜像，T/t 用上一次二次曲线的控制点镜像。
 */
internal object CoeSvgPath {

    private class Node(val command: Char, val params: FloatArray)

    fun parse(data: String): Path {
        val path = Path()
        build(parseNodes(data), path)
        return path
    }

    // ------------------------------------------------------------------ 解析

    private fun parseNodes(data: String): List<Node> {
        val nodes = ArrayList<Node>()
        var start = 0
        var index = 1
        while (index < data.length) {
            while (index < data.length && !isCommandLetter(data[index])) index++
            val segment = data.substring(start, index).trim()
            if (segment.isNotEmpty()) {
                val command = segment[0]
                if (command == 'z' || command == 'Z') {
                    nodes.add(Node(command, FloatArray(0)))
                } else {
                    nodes.add(Node(command, parseFloats(segment)))
                }
            }
            start = index
            index++
        }
        if (index - start == 1 && start < data.length) {
            nodes.add(Node(data[start], FloatArray(0)))
        }
        return nodes
    }

    private fun isCommandLetter(c: Char): Boolean =
        ((c in 'A'..'Z') || (c in 'a'..'z')) && c != 'e' && c != 'E'

    private fun parseFloats(segment: String): FloatArray {
        val out = ArrayList<Float>()
        val length = segment.length
        var start = 1
        while (start < length) {
            var index = start
            var seenDot = false
            var prevIsExponent = false
            var numberEnds = false
            var nextStartsHere = false
            while (index < length) {
                when (segment[index]) {
                    ' ', ',' -> {
                        prevIsExponent = false
                        numberEnds = true
                    }
                    'e', 'E' -> {
                        prevIsExponent = true
                    }
                    '-' -> {
                        val wasExponent = prevIsExponent
                        prevIsExponent = false
                        if (index != start && !wasExponent) {
                            numberEnds = true
                            nextStartsHere = true
                        }
                    }
                    '.' -> {
                        prevIsExponent = false
                        if (seenDot) {
                            numberEnds = true
                            nextStartsHere = true
                        } else {
                            seenDot = true
                        }
                    }
                    else -> {
                        prevIsExponent = false
                    }
                }
                if (numberEnds) break
                index++
            }
            if (start < index) {
                out.add(
                    try {
                        segment.substring(start, index).toFloat()
                    } catch (e: NumberFormatException) {
                        throw RuntimeException("error in parsing \"$segment\"", e)
                    }
                )
            }
            start = if (nextStartsHere) index else index + 1
        }
        return out.toFloatArray()
    }

    // ------------------------------------------------------------------ 构建

    private fun build(nodes: List<Node>, path: Path) {
        var curX = 0f
        var curY = 0f
        var ctrlX = 0f
        var ctrlY = 0f
        var startX = 0f
        var startY = 0f
        var prev = 'm'
        for (node in nodes) {
            val command = node.command
            val p = node.params
            if (command == 'Z' || command == 'z') {
                path.close()
                path.moveTo(startX, startY)
                curX = startX
                ctrlX = startX
                curY = startY
                ctrlY = startY
                prev = command
                continue
            }
            val argCount = when (command) {
                'A', 'a' -> 7
                'C', 'c' -> 6
                'H', 'V', 'h', 'v' -> 1
                'Q', 'S', 'q', 's' -> 4
                else -> 2
            }
            var i = 0
            while (i < p.size) {
                when (command) {
                    'A' -> {
                        arcTo(
                            path, curX, curY, p[i + 5], p[i + 6],
                            p[i], p[i + 1], p[i + 2], p[i + 3] != 0f, p[i + 4] != 0f
                        )
                        ctrlX = p[i + 5]
                        ctrlY = p[i + 6]
                        curX = p[i + 5]
                        curY = p[i + 6]
                    }
                    'a' -> {
                        val x2 = curX + p[i + 5]
                        val y2 = curY + p[i + 6]
                        arcTo(
                            path, curX, curY, x2, y2,
                            p[i], p[i + 1], p[i + 2], p[i + 3] != 0f, p[i + 4] != 0f
                        )
                        ctrlX = x2
                        ctrlY = y2
                        curX = x2
                        curY = y2
                    }
                    'C' -> {
                        path.cubicTo(p[i], p[i + 1], p[i + 2], p[i + 3], p[i + 4], p[i + 5])
                        ctrlX = p[i + 2]
                        ctrlY = p[i + 3]
                        curX = p[i + 4]
                        curY = p[i + 5]
                    }
                    'c' -> {
                        path.rCubicTo(p[i], p[i + 1], p[i + 2], p[i + 3], p[i + 4], p[i + 5])
                        ctrlX = curX + p[i + 2]
                        ctrlY = curY + p[i + 3]
                        curX += p[i + 4]
                        curY += p[i + 5]
                    }
                    'S' -> {
                        var x1 = curX
                        var y1 = curY
                        if (prev == 'c' || prev == 's' || prev == 'C' || prev == 'S') {
                            x1 = curX * 2f - ctrlX
                            y1 = curY * 2f - ctrlY
                        }
                        path.cubicTo(x1, y1, p[i], p[i + 1], p[i + 2], p[i + 3])
                        ctrlX = p[i]
                        ctrlY = p[i + 1]
                        curX = p[i + 2]
                        curY = p[i + 3]
                    }
                    's' -> {
                        var dx = 0f
                        var dy = 0f
                        if (prev == 'c' || prev == 's' || prev == 'C' || prev == 'S') {
                            dx = curX - ctrlX
                            dy = curY - ctrlY
                        }
                        path.rCubicTo(dx, dy, p[i], p[i + 1], p[i + 2], p[i + 3])
                        ctrlX = curX + p[i]
                        ctrlY = curY + p[i + 1]
                        curX += p[i + 2]
                        curY += p[i + 3]
                    }
                    'Q' -> {
                        path.quadTo(p[i], p[i + 1], p[i + 2], p[i + 3])
                        ctrlX = p[i]
                        ctrlY = p[i + 1]
                        curX = p[i + 2]
                        curY = p[i + 3]
                    }
                    'q' -> {
                        path.rQuadTo(p[i], p[i + 1], p[i + 2], p[i + 3])
                        ctrlX = curX + p[i]
                        ctrlY = curY + p[i + 1]
                        curX += p[i + 2]
                        curY += p[i + 3]
                    }
                    'T' -> {
                        var x1 = curX
                        var y1 = curY
                        if (prev == 'q' || prev == 't' || prev == 'Q' || prev == 'T') {
                            x1 = curX * 2f - ctrlX
                            y1 = curY * 2f - ctrlY
                        }
                        path.quadTo(x1, y1, p[i], p[i + 1])
                        ctrlX = x1
                        ctrlY = y1
                        curX = p[i]
                        curY = p[i + 1]
                    }
                    't' -> {
                        var dx = 0f
                        var dy = 0f
                        if (prev == 'q' || prev == 't' || prev == 'Q' || prev == 'T') {
                            dx = curX - ctrlX
                            dy = curY - ctrlY
                        }
                        path.rQuadTo(dx, dy, p[i], p[i + 1])
                        ctrlX = curX + dx
                        ctrlY = curY + dy
                        curX += p[i]
                        curY += p[i + 1]
                    }
                    'H' -> {
                        path.lineTo(p[i], curY)
                        curX = p[i]
                    }
                    'h' -> {
                        path.rLineTo(p[i], 0f)
                        curX += p[i]
                    }
                    'V' -> {
                        path.lineTo(curX, p[i])
                        curY = p[i]
                    }
                    'v' -> {
                        path.rLineTo(0f, p[i])
                        curY += p[i]
                    }
                    'L' -> {
                        path.lineTo(p[i], p[i + 1])
                        curX = p[i]
                        curY = p[i + 1]
                    }
                    'l' -> {
                        path.rLineTo(p[i], p[i + 1])
                        curX += p[i]
                        curY += p[i + 1]
                    }
                    'M' -> {
                        if (i > 0) {
                            path.lineTo(p[i], p[i + 1])
                        } else {
                            path.moveTo(p[i], p[i + 1])
                            startX = p[i]
                            startY = p[i + 1]
                        }
                        curX = p[i]
                        curY = p[i + 1]
                    }
                    'm' -> {
                        val dx = p[i]
                        val dy = p[i + 1]
                        curX += dx
                        curY += dy
                        if (i > 0) {
                            path.rLineTo(dx, dy)
                        } else {
                            path.rMoveTo(dx, dy)
                            startX = curX
                            startY = curY
                        }
                    }
                }
                prev = command
                i += argCount
            }
        }
    }

    // ------------------------------------------------------------------ 圆弧（b51.a）

    private fun arcTo(
        path: Path,
        x1: Float,
        y1: Float,
        x2: Float,
        y2: Float,
        rxIn: Float,
        ryIn: Float,
        angle: Float,
        largeArc: Boolean,
        sweep: Boolean
    ) {
        val radians = Math.toRadians(angle.toDouble())
        val cos = cos(radians)
        val sin = sin(radians)
        var rx = rxIn.toDouble()
        var ry = ryIn.toDouble()

        val p1x = ((y1 * sin) + (x1 * cos)) / rx
        val p1y = ((y1 * cos) + (-x1 * sin)) / ry
        val p2x = ((y2 * sin) + (x2 * cos)) / rx
        val p2y = ((y2 * cos) + (-x2 * sin)) / ry
        val dx = p1x - p2x
        val dy = p1y - p2y
        val squared = (dy * dy) + (dx * dx)
        if (squared == 0.0) {
            CoeLog.warn("CoeSvgPath", "arc", "Points are coincident")
            return
        }
        val radiusScale = (1.0 / squared) - 0.25
        if (radiusScale < 0.0) {
            CoeLog.warn("CoeSvgPath", "arc", "Points are too far apart $squared")
            val scale = sqrt(squared) / 1.99999
            arcTo(path, x1, y1, x2, y2, (rxIn * scale).toFloat(), (scale * ryIn).toFloat(), angle, largeArc, sweep)
            return
        }
        val root = sqrt(radiusScale)
        val rdx = root * dx
        val rdy = root * dy
        val midX = (p1x + p2x) / 2.0
        val midY = (p1y + p2y) / 2.0
        val centerX: Double
        val centerY: Double
        if (largeArc == sweep) {
            centerX = midX - rdy
            centerY = midY + rdx
        } else {
            centerX = midX + rdy
            centerY = midY - rdx
        }
        val startAngle = atan2(p1y - centerY, p1x - centerX)
        var sweepAngle = atan2(p2y - centerY, p2x - centerX) - startAngle
        if (sweep != (sweepAngle >= 0.0)) {
            sweepAngle = if (sweepAngle > 0.0) {
                sweepAngle - 6.283185307179586
            } else {
                sweepAngle + 6.283185307179586
            }
        }
        val cx = centerX * rx
        val cy = centerY * ry
        val offsetX = (cx * cos) - (cy * sin)
        val offsetY = (cy * cos) + (cx * sin)
        val segments = ceil(abs((sweepAngle * 4.0) / 3.141592653589793)).toInt()

        val cosA = cos(radians)
        val sinA = sin(radians)
        val cosStart = cos(startAngle)
        val sinStart = sin(startAngle)
        val negRx = -rx
        val negRxCos = negRx * cosA
        val rySin = ry * sinA
        var c1x = (negRxCos * sinStart) - (rySin * cosStart)
        var c1y = (cosStart * ry * cosA) + (sinStart * negRx * sinA)
        val step = sweepAngle / segments
        var fromX = x1.toDouble()
        var fromY = y1.toDouble()
        var theta = startAngle
        var index = 0
        while (index < segments) {
            val next = theta + step
            val sinNext = sin(next)
            val cosNext = cos(next)
            val toX = (((rx * cosA) * cosNext) + offsetX) - (rySin * sinNext)
            val toY = ((ry * cosA) * sinNext) + (rx * sinA * cosNext) + offsetY
            val c2x = (negRxCos * sinNext) - (rySin * cosNext)
            val c2y = (cosNext * ry * cosA) + (sinNext * negRx * sinA)
            val delta = next - theta
            val tanHalf = tan(delta / 2.0)
            val alpha = ((sqrt(((tanHalf * 3.0) * tanHalf) + 4.0) - 1.0) * sin(delta)) / 3.0
            path.rLineTo(0f, 0f)
            path.cubicTo(
                (c1x * alpha + fromX).toFloat(),
                (c1y * alpha + fromY).toFloat(),
                (toX - (alpha * c2x)).toFloat(),
                (toY - (alpha * c2y)).toFloat(),
                toX.toFloat(),
                toY.toFloat()
            )
            index++
            fromX = toX
            fromY = toY
            theta = next
            c1x = c2x
            c1y = c2y
        }
    }
}
