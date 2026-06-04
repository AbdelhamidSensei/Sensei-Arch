// ═══════════════════════════════════════════════════════════════════
// FILE:     MainActivity.kt
// LAYER:    Android native (Kotlin)
// PURPOSE:  The native Android side of the Flutter↔Android bridge for
//           Picture-in-Picture (PiP) functionality.
//
// HOW MethodChannel WORKS (the other side of pip_helper.dart):
//   Flutter (Dart) and Android (Kotlin) run in different runtimes.
//   MethodChannel is a message-passing bridge between them:
//
//   Dart calls:    _channel.invokeMethod('enterPiP')
//                          ↓ (serialized message)
//   Kotlin receives: call.method == "enterPiP" → runs enterPiPMode()
//                          ↓ (serialized result)
//   Dart gets:     result Future completes with true/false
//
//   The channel name ("com.vistream/pip") must match EXACTLY on both sides.
//
// PiP PARAMETERS:
//   Android's PiP requires a PictureInPictureParams object:
//   - setAspectRatio(Rational(16, 9)): the mini-player's aspect ratio.
//     Rational is numerator/denominator — 16:9 for widescreen video.
//   - PiP requires Android 8.0 (API 26, Build.VERSION_CODES.O) or higher.
//
// AUTO-PiP (onUserLeaveHint):
//   Android calls onUserLeaveHint() when the user presses Home or switches
//   apps. We auto-enter PiP here, but ONLY if Flutter told us it's allowed
//   (meaning a video page is currently loaded). Without this check, the app
//   would enter PiP on every Home press, even from the settings screen.
//
// WHO TALKS TO ME: PipHelper (pip_helper.dart) on the Dart side.
// ═══════════════════════════════════════════════════════════════════
package com.abdelhamid.sensei

import android.app.PictureInPictureParams
import android.content.res.Configuration
import android.os.Build
import android.util.Rational
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

// FlutterActivity is the base class for an Android Activity that hosts
// a Flutter view. All Flutter Android apps need at least one of these.
class MainActivity : FlutterActivity() {

    // The channel name — must match PipHelper._channel in Dart exactly.
    private val PIP_CHANNEL = "com.vistream/pip"

    // Flag controlled by Flutter to enable/disable auto-PiP.
    // Set to true when a video page is loaded, false otherwise.
    private var pipAllowed = false

    // Called when Flutter's engine is ready. This is where we register
    // the MethodChannel handler — the Kotlin side of the bridge.
    //
    // configureFlutterEngine is the standard place to set up platform
    // channels in a Flutter Android app.
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        // Create the channel and register a handler for incoming method calls.
        // The `when` block matches the method name string from Dart's invokeMethod().
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, PIP_CHANNEL)
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    // Dart called: PipHelper.enterPiP()
                    "enterPiP" -> {
                        result.success(enterPiPMode())
                    }
                    // Dart called: PipHelper.setPiPAllowed(true/false)
                    // call.argument<Boolean>("allowed") extracts the named
                    // parameter from the Map that Dart passed.
                    "setPiPAllowed" -> {
                        pipAllowed = call.argument<Boolean>("allowed") ?: false
                        result.success(true)
                    }
                    // Unknown method — tell Dart it's not implemented.
                    else -> result.notImplemented()
                }
            }
    }

    // Actually enters PiP mode using Android's system API.
    //
    // Returns false if the device doesn't support PiP (pre-Android 8.0)
    // or if an exception occurs (e.g., app not in foreground).
    private fun enterPiPMode(): Boolean {
        // PiP requires Android 8.0+ (API level 26, codename "Oreo")
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return false
        return try {
            val params = PictureInPictureParams.Builder()
                // 16:9 widescreen ratio for the floating mini-player window.
                // Rational(width, height) — Android enforces min 1:2.39 to max 2.39:1.
                .setAspectRatio(Rational(16, 9))
                .build()
            enterPictureInPictureMode(params)
            true
        } catch (_: Exception) { false }
    }

    // Called by Android when the user presses Home or switches apps.
    // We auto-enter PiP here, but ONLY if a video page is active.
    override fun onUserLeaveHint() {
        super.onUserLeaveHint()
        if (pipAllowed) {
            enterPiPMode()
        }
    }
}
