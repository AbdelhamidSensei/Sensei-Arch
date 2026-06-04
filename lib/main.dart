// ═══════════════════════════════════════════════════════════════════
// FILE:     main.dart
// LAYER:    entry point
// PURPOSE:  The app's entry point. Initializes Flutter, loads saved
//           settings, configures Riverpod, and launches the root widget.
//
// KEY CONCEPTS:
//
// 1. async main():
//    Dart's main() can be async, which lets us use `await` before
//    runApp(). We need this to load settings from SharedPreferences
//    (disk I/O) before the first frame renders. Without async, the
//    app would briefly show default settings then flash to saved ones.
//
// 2. WidgetsFlutterBinding.ensureInitialized():
//    MUST be called before any plugin interaction (SharedPreferences,
//    MethodChannel, etc.) if main() is async. It initializes the
//    binding between Flutter's engine and the framework. Without it,
//    plugin calls crash with "Binding has not yet been initialized."
//
// 3. ProviderScope (from Riverpod):
//    The root of all Riverpod state. Every provider in the app lives
//    inside this scope. You MUST wrap your app in ProviderScope for
//    any Riverpod provider to work.
//
// 4. ProviderScope overrides:
//    By default, privacySettingsProvider returns `const PrivacySettings()`
//    (all defaults). The override replaces that initial value with the
//    settings we loaded from disk. This way, the very first build()
//    already has the user's saved preferences — no loading state needed.
//
//    This is a common Riverpod pattern for "async initialization":
//    load the data BEFORE runApp(), then inject it via overrides.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:vistream/app/app.dart';
import 'package:vistream/core/privacy/privacy_manager.dart';
import 'package:vistream/features/browser/di/browser_providers.dart';

void main() async {
  // Required before using any plugins in an async main().
  WidgetsFlutterBinding.ensureInitialized();

  // Load user's saved settings from SharedPreferences BEFORE building
  // the widget tree. This avoids a flash of default values.
  final savedSettings = await PrivacyManager.load();

  runApp(
    // ProviderScope is the "container" for all Riverpod providers.
    // Without it, ref.watch() and ref.read() would have no place to
    // store state.
    ProviderScope(
      overrides: [
        // Override the default PrivacySettings with the saved ones.
        // overrideWith() replaces the provider's create function,
        // so the first time any widget reads this provider, it gets
        // the saved settings instead of the defaults.
        privacySettingsProvider.overrideWith((ref) => savedSettings),
      ],
      child: const VistreamApp(),
    ),
  );
}
