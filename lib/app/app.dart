// ═══════════════════════════════════════════════════════════════════
// FILE:     app.dart
// LAYER:    app (root widget)
// PURPOSE:  The root MaterialApp widget that configures theme, router,
//           and top-level app settings.
//
// PLAIN ENGLISH:
//   Every Flutter app needs a root widget. This file creates a
//   MaterialApp.router which:
//   1. Sets up Material Design (themes, colors, text styles).
//   2. Connects GoRouter for navigation.
//   3. Is wrapped in a ConsumerWidget so it can read providers.
//
// WHO CREATES ME:
//   main.dart passes me to runApp() wrapped in a ProviderScope.
//
// WHO USES ME:
//   Flutter's engine renders this as the topmost widget.
//
// WHAT I TALK TO:
//   GoRouter (via routerProvider) for navigation configuration.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:vistream/app/router.dart';

/// The root widget of the Vistream application.
///
/// WHAT IS ConsumerWidget?
///   It's Riverpod's version of StatelessWidget. The build() method receives
///   a WidgetRef so we can read the routerProvider. Without ConsumerWidget,
///   we'd need to wrap the widget tree in a Consumer builder.
///
/// Called by: main.dart's runApp().
/// Calls: GoRouter (provides the router delegate and parser).
class VistreamApp extends ConsumerWidget {
  const VistreamApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // ref.watch(routerProvider) reads the GoRouter instance. Since
    // routerProvider is a plain Provider (not StateProvider), the router
    // never changes and this widget never rebuilds from this watch alone.
    final router = ref.watch(routerProvider);

    // MaterialApp.router is the variant of MaterialApp designed for
    // declarative routing packages like GoRouter. Instead of passing
    // `home:` or `routes:`, we pass `routerConfig:` which gives GoRouter
    // full control over which screen to display.
    return MaterialApp.router(
      title: 'Vistream',
      // Hides the red "DEBUG" banner in the top-right corner.
      debugShowCheckedModeBanner: false,

      // Light theme: Material 3 with red seed color.
      // ColorScheme.fromSeed() auto-generates a full palette (primary,
      // secondary, surface, error, etc.) from a single seed color.
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.red),
        useMaterial3: true,
      ),

      // Dark theme: same seed color, but with Brightness.dark.
      // Material 3 generates dark-mode-appropriate shades automatically.
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.red,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),

      // ThemeMode.system follows the device's dark/light mode setting.
      // Alternatives: ThemeMode.light (always light), ThemeMode.dark (always dark).
      themeMode: ThemeMode.system,

      // Hands full navigation control to GoRouter.
      routerConfig: router,
    );
  }
}
