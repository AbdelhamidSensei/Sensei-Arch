// ═══════════════════════════════════════════════════════════════════
// FILE:     MainActivity.kt
// LAYER:    Android native (Kotlin)
// PURPOSE:  PiP bridge with proper source-rect-hint and dynamic aspect
//           ratio, so PiP frames the actual video region (not the
//           white scaffold around it).
//
// CHANGES vs the old version:
//   - Dart passes the video widget's screen Rect (px) and aspect ratio
//     (numerator/denominator) via setVideoBounds.
//   - enterPictureInPictureMode uses setSourceRectHint(rect): Android
//     animates from that rect and uses it for cropping — no more
//     "half white" page chrome leaking into PiP.
//   - On Android 12+ (S, API 31) we call setAutoEnterEnabled(true),
//     which is the modern PiP-on-home flow; we fall back to
//     onUserLeaveHint for API 26–30.
// ═══════════════════════════════════════════════════════════════════
package com.abdelhamid.sensei

import android.app.PictureInPictureParams
import android.graphics.Rect
import android.os.Build
import android.util.Rational
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {

    private val PIP_CHANNEL = "com.vistream/pip"

    private var pipAllowed = false
    private var videoBounds: Rect? = null
    private var aspect: Rational = Rational(16, 9)

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, PIP_CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "enterPiP" -> result.success(enterPiPMode())
                    "setPiPAllowed" -> {
                        pipAllowed = call.argument<Boolean>("allowed") ?: false
                        if (!pipAllowed) videoBounds = null
                        applyAutoEnter()
                        result.success(true)
                    }
                    "setVideoBounds" -> {
                        val l = call.argument<Int>("left") ?: 0
                        val t = call.argument<Int>("top") ?: 0
                        val r = call.argument<Int>("right") ?: 0
                        val b = call.argument<Int>("bottom") ?: 0
                        val num = (call.argument<Double>("num") ?: 16.0).toInt().coerceAtLeast(1)
                        val den = (call.argument<Double>("den") ?: 9.0).toInt().coerceAtLeast(1)
                        videoBounds = if (r > l && b > t) Rect(l, t, r, b) else null
                        aspect = clampAspect(Rational(num, den))
                        applyAutoEnter()
                        result.success(true)
                    }
                    else -> result.notImplemented()
                }
            }
    }

    // Android enforces 1:2.39 .. 2.39:1 — clamp to avoid IllegalArgumentException.
    private fun clampAspect(r: Rational): Rational {
        val min = Rational(100, 239)
        val max = Rational(239, 100)
        return when {
            r.toFloat() < min.toFloat() -> min
            r.toFloat() > max.toFloat() -> max
            else -> r
        }
    }

    private fun buildParams(): PictureInPictureParams? {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return null
        val builder = PictureInPictureParams.Builder().setAspectRatio(aspect)
        videoBounds?.let { builder.setSourceRectHint(it) }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
            builder.setAutoEnterEnabled(pipAllowed)
            builder.setSeamlessResizeEnabled(true)
        }
        return builder.build()
    }

    private fun applyAutoEnter() {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S) return
        val params = buildParams() ?: return
        try { setPictureInPictureParams(params) } catch (_: Exception) {}
    }

    private fun enterPiPMode(): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return false
        return try {
            val params = buildParams() ?: return false
            enterPictureInPictureMode(params)
            true
        } catch (_: Exception) { false }
    }

    // For API 26–30: no auto-enter API, so we enter PiP on home press.
    // API 31+ handles this automatically via setAutoEnterEnabled.
    override fun onUserLeaveHint() {
        super.onUserLeaveHint()
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.S && pipAllowed) {
            enterPiPMode()
        }
    }
}
