// ═══════════════════════════════════════════════════════════════════
// FILE:     idh_card.dart
// LAYER:    core/widgets
// PURPOSE:  Rounded card with soft shadow matching the IDH design system.
//
// PLAIN ENGLISH:
//   A simple container with rounded corners (AppRadii.card), the card
//   shadow (AppShadows.card), and standard padding (AppSpacing.lg).
//   Used everywhere for content blocks, stat cards, info sections.
//
// WHO CREATES ME:
//   Feature screens and other widgets.
//
// WHO USES ME:
//   Dashboard tiles, profile stats, content sections.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_shadows.dart';
import 'package:sensei/core/theme/app_spacing.dart';

/// A branded card with rounded corners and soft shadow.
///
/// PLAIN ENGLISH: the standard card container used across the app.
/// Wraps [child] in consistent padding, rounding, and elevation.
class IdhCard extends StatelessWidget {
  /// Creates an [IdhCard].
  ///
  /// [child] — the card content.
  /// [padding] — overrides the default padding.
  /// [onTap] — optional tap handler.
  /// [color] — overrides the card background color.
  const IdhCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
    this.color,
  });

  /// The card content.
  final Widget child;

  /// Custom padding. Defaults to [AppSpacing.lg] on all sides.
  final EdgeInsetsGeometry? padding;

  /// Optional tap callback.
  final VoidCallback? onTap;

  /// Custom background color. Defaults to [AppColors.surfaceCard].
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: padding ?? const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: color ?? AppColors.surfaceCard,
          borderRadius: BorderRadius.circular(AppRadii.card),
          boxShadow: const [AppShadows.card],
        ),
        child: child,
      ),
    );
  }
}
