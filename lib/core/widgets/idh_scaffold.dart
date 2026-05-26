// ═══════════════════════════════════════════════════════════════════
// FILE:     idh_scaffold.dart
// LAYER:    core/widgets
// PURPOSE:  Screen wrapper with SafeArea and optional gradient background.
//
// PLAIN ENGLISH:
//   Wraps every screen in a consistent shell: SafeArea to avoid notch
//   overlap, optional branded gradient background, and a branded back
//   button when navigation supports popping.
//
// WHO CREATES ME:
//   Feature screens use this instead of raw Scaffold.
//
// WHO USES ME:
//   Every screen in the app.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';

import 'package:sensei/core/theme/app_colors.dart';

/// A branded Scaffold with SafeArea and optional gradient background.
///
/// PLAIN ENGLISH: the standard "frame" for every screen. Set
/// [gradientBackground] to true for hero/welcome-style pages that use
/// the brand gradient as their background color.
class IdhScaffold extends StatelessWidget {
  /// Creates an [IdhScaffold].
  ///
  /// [appBar] — optional app bar widget.
  /// [body] — the screen content.
  /// [gradientBackground] — when true, uses [AppColors.brandGradient].
  /// [floatingActionButton] — optional FAB.
  /// [bottomNavigationBar] — optional bottom nav.
  const IdhScaffold({
    super.key,
    this.appBar,
    required this.body,
    this.gradientBackground = false,
    this.floatingActionButton,
    this.bottomNavigationBar,
  });

  /// Optional app bar.
  final PreferredSizeWidget? appBar;

  /// The main content of the screen.
  final Widget body;

  /// When true, the scaffold background uses [AppColors.brandGradient].
  final bool gradientBackground;

  /// Optional floating action button.
  final Widget? floatingActionButton;

  /// Optional bottom navigation bar.
  final Widget? bottomNavigationBar;

  @override
  Widget build(BuildContext context) {
    if (gradientBackground) {
      return Container(
        decoration: const BoxDecoration(gradient: AppColors.brandGradient),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          appBar: appBar,
          body: SafeArea(child: body),
          floatingActionButton: floatingActionButton,
          bottomNavigationBar: bottomNavigationBar,
        ),
      );
    }

    return Scaffold(
      appBar: appBar,
      body: SafeArea(child: body),
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: bottomNavigationBar,
    );
  }
}
