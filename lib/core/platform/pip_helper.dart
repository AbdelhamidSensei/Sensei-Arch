// ═══════════════════════════════════════════════════════════════════
// FILE:     pip_helper.dart
// LAYER:    core / platform
// PURPOSE:  Bridge between Flutter (Dart) and Android (Kotlin) for
//           Picture-in-Picture (PiP) functionality.
//
// WHAT IS MethodChannel?
//   Flutter runs Dart code, but PiP is an Android OS feature that can
//   only be triggered from native Kotlin/Java code. MethodChannel is
//   Flutter's way of calling native platform code:
//
//   Dart side (this file):
//     _channel.invokeMethod('enterPiP')  →  sends message to native
//
//   Kotlin side (MainActivity.kt):
//     MethodChannel(...).setMethodCallHandler { call, result -> ... }
//     →  receives the message and calls Android's enterPictureInPictureMode()
//
//   The channel name ('com.vistream/pip') must be IDENTICAL on both sides.
//   Think of it like a named pipe — both ends must agree on the name.
//
// WHY NOT A PLUGIN?
//   We could use a pub.dev PiP plugin, but our needs are simple (just
//   enter PiP + toggle auto-PiP). Writing a small MethodChannel is
//   simpler and avoids a dependency.
//
// WHO USES ME:
//   BrowserScreen calls setPiPAllowed(true) when a video page loads,
//   and the Android side auto-enters PiP when the user presses Home.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/services.dart';

/// Helper to manage Picture-in-Picture mode on Android.
///
/// Uses a [MethodChannel] to communicate with native Android code.
/// The channel name must match exactly with MainActivity.kt's PIP_CHANNEL.
class PipHelper {
  /// The channel name is a reverse-domain string, matching the Kotlin side.
  /// Think of it as a "topic" that both Dart and Kotlin subscribe to.
  static const _channel = MethodChannel('com.vistream/pip');

  /// Request the system to enter PiP mode.
  ///
  /// `invokeMethod<bool>('enterPiP')` sends the string 'enterPiP' to the
  /// native side, which matches it in a `when` block and calls Android's
  /// enterPictureInPictureMode(). The result comes back as a bool.
  ///
  /// We catch two exceptions:
  /// - PlatformException: the native side threw an error (e.g., PiP not supported)
  /// - MissingPluginException: no native handler registered (e.g., running on web)
  static Future<bool> enterPiP() async {
    try {
      final result = await _channel.invokeMethod<bool>('enterPiP');
      return result ?? false;
    } on PlatformException {
      return false;
    } on MissingPluginException {
      return false;
    }
  }

  /// Tell the native side whether auto-PiP on home press is allowed.
  /// Call with `true` when a video is playing, `false` otherwise.
  static Future<void> setPiPAllowed(bool allowed) async {
    try {
      await _channel.invokeMethod('setPiPAllowed', {'allowed': allowed});
    } on PlatformException {
      // Ignore — PiP not supported
    } on MissingPluginException {
      // Ignore — running on web/unsupported platform
    }
  }

  /// Hand the OS the on-screen rect of the video widget (in device px)
  /// plus its aspect ratio. The rect is used as source-rect-hint so PiP
  /// crops from the actual video region (no white page chrome).
  static Future<void> setVideoBounds({
    required int left,
    required int top,
    required int right,
    required int bottom,
    required double aspectNumerator,
    required double aspectDenominator,
  }) async {
    try {
      await _channel.invokeMethod('setVideoBounds', {
        'left': left,
        'top': top,
        'right': right,
        'bottom': bottom,
        'num': aspectNumerator,
        'den': aspectDenominator,
      });
    } on PlatformException {
      // Ignore
    } on MissingPluginException {
      // Ignore
    }
  }
}
