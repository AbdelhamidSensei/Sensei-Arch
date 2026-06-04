// ═══════════════════════════════════════════════════════════════════
// FILE:     browser_providers.dart
// LAYER:    features / browser / di (dependency injection)
// PURPOSE:  Declares Riverpod providers for the browser feature.
//           Currently just the privacy settings provider, but this file
//           would grow as we add more browser-related state.
//
// WHAT IS A StateProvider?
//   Riverpod is a state management library. A "provider" is a container
//   that holds a piece of state and lets widgets read it.
//
//   StateProvider<T> is the simplest kind — it holds a single value of
//   type T and lets you read/write it:
//     - ref.watch(provider) → rebuilds widget when state changes (reactive)
//     - ref.read(provider) → reads current value once (non-reactive)
//     - ref.read(provider.notifier).state = newValue → updates the state
//
//   There are more powerful providers (StateNotifierProvider, AsyncNotifier,
//   etc.) but StateProvider is perfect for simple values like this.
//
// WHY A SEPARATE FILE FOR PROVIDERS?
//   The "di" (dependency injection) folder keeps provider declarations
//   separate from UI code. This way, multiple screens (BrowserScreen,
//   SettingsScreen) can import and share the same provider without
//   depending on each other.
//
// WHO USES ME:
//   - main.dart overrides this provider's initial value with saved settings
//   - BrowserScreen watches it to decide which scripts to inject
//   - SettingsScreen watches it for toggle states and writes it on change
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vistream/core/privacy/privacy_settings.dart';

/// Global privacy settings state, shared between browser and settings screens.
///
/// The default `(ref) => const PrivacySettings()` is overridden at startup
/// in main.dart with the values loaded from SharedPreferences. If we didn't
/// override, the app would start with all-defaults and ignore saved settings.
///
/// StateProvider gives us a `.notifier` to update state and automatic
/// widget rebuilds whenever the state changes.
final privacySettingsProvider =
    StateProvider<PrivacySettings>((ref) => const PrivacySettings());
