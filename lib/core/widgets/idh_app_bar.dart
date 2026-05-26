// ═══════════════════════════════════════════════════════════════════
// FILE:     idh_app_bar.dart
// LAYER:    core/widgets
// PURPOSE:  Branded AppBar with surface (white) and brand (wine) variants.
//
// PLAIN ENGLISH:
//   Two variants of AppBar matching the IDH design system:
//   - `.surface()` — white background, dark text (most screens).
//   - `.brand()` — brandWine background, white text (hero screens).
//
// WHO CREATES ME:
//   Feature screens pass this to IdhScaffold or Scaffold.
//
// WHO USES ME:
//   Every screen that needs an app bar.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';

import 'package:sensei/core/theme/app_colors.dart';

/// A branded [AppBar] with two constructor variants.
///
/// PLAIN ENGLISH: the consistent header bar across the app. Use
/// `IdhAppBar.surface(title: 'Users')` for white bars and
/// `IdhAppBar.brand(title: 'Welcome')` for dark branded bars.
class IdhAppBar extends StatelessWidget implements PreferredSizeWidget {
  /// Creates a white/surface-colored app bar.
  const IdhAppBar.surface({
    super.key,
    this.title,
    this.titleWidget,
    this.actions,
    this.leading,
    this.centerTitle = true,
  })  : _backgroundColor = AppColors.white,
        _foregroundColor = AppColors.textPrimary;

  /// Creates a brand-colored (wine) app bar.
  const IdhAppBar.brand({
    super.key,
    this.title,
    this.titleWidget,
    this.actions,
    this.leading,
    this.centerTitle = true,
  })  : _backgroundColor = AppColors.brandWine,
        _foregroundColor = AppColors.textOnDark;

  /// The title text. Ignored if [titleWidget] is provided.
  final String? title;

  /// A custom title widget (overrides [title]).
  final Widget? titleWidget;

  /// Action icons on the right.
  final List<Widget>? actions;

  /// Leading widget (back button by default).
  final Widget? leading;

  /// Whether to center the title.
  final bool centerTitle;

  final Color _backgroundColor;
  final Color _foregroundColor;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: _backgroundColor,
      foregroundColor: _foregroundColor,
      elevation: 0,
      scrolledUnderElevation: 0.5,
      centerTitle: centerTitle,
      leading: leading,
      title: titleWidget ??
          (title != null
              ? Text(
                  title!,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: _foregroundColor,
                      ),
                )
              : null),
      actions: actions,
      iconTheme: IconThemeData(color: _foregroundColor),
    );
  }
}
