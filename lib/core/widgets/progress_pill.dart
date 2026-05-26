// ═══════════════════════════════════════════════════════════════════
// FILE:     progress_pill.dart
// LAYER:    core/widgets
// PURPOSE:  Horizontal progress bar with animated fill.
//
// PLAIN ENGLISH:
//   An 8px-tall rounded bar that fills from left to right based on
//   a [value] between 0.0 and 1.0. Animates smoothly when the value
//   changes. Used in missions, surveys, profile level progress.
//
// WHO CREATES ME:
//   Mission cards, profile stats, survey progress.
//
// WHO USES ME:
//   Any screen showing progress toward a goal.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';

/// An animated horizontal progress bar.
///
/// PLAIN ENGLISH: a thin rounded bar that fills proportionally.
/// [value] ranges from 0.0 (empty) to 1.0 (full). The fill animates
/// smoothly over 300ms when the value changes.
class ProgressPill extends StatelessWidget {
  /// Creates a [ProgressPill].
  ///
  /// [value] — fill percentage (0.0 to 1.0).
  /// [color] — override the fill color.
  /// [backgroundColor] — override the track color.
  /// [height] — override the bar height.
  const ProgressPill({
    super.key,
    required this.value,
    this.color,
    this.backgroundColor,
    this.height = 8,
  });

  /// Fill percentage, clamped to 0.0 – 1.0.
  final double value;

  /// Fill color. Defaults to [AppColors.brandCrimson].
  final Color? color;

  /// Track background color. Defaults to [AppColors.surface].
  final Color? backgroundColor;

  /// Bar height in pixels.
  final double height;

  @override
  Widget build(BuildContext context) {
    final clampedValue = value.clamp(0.0, 1.0);

    return Container(
      height: height,
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.surface,
        borderRadius: BorderRadius.circular(AppRadii.pill),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          return Align(
            alignment: Alignment.centerLeft,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeInOut,
              width: constraints.maxWidth * clampedValue,
              decoration: BoxDecoration(
                color: color ?? AppColors.brandCrimson,
                borderRadius: BorderRadius.circular(AppRadii.pill),
              ),
            ),
          );
        },
      ),
    );
  }
}
