// ═══════════════════════════════════════════════════════════════════
// FILE:     points_badge.dart
// LAYER:    core/widgets
// PURPOSE:  "+N pts" pill badge for gamification rewards.
//
// PLAIN ENGLISH:
//   A small pill that displays point awards. Gold variant for big
//   rewards (50+ pts), rose variant for small ones. Used in toasts,
//   mission cards, and activity feeds.
//
// WHO CREATES ME:
//   Gamification system, activity feeds, SnackBars.
//
// WHO USES ME:
//   Missions, badges, points-awarding interactions.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_spacing.dart';

/// A pill-shaped badge showing "+N pts".
///
/// PLAIN ENGLISH: the small reward indicator shown when points are
/// awarded. Automatically picks gold for large rewards (>= 50 pts)
/// and rose for smaller ones.
class PointsBadge extends StatelessWidget {
  /// Creates a [PointsBadge].
  ///
  /// [points] — the number of points to display.
  const PointsBadge({
    super.key,
    required this.points,
  });

  /// The point amount.
  final int points;

  @override
  Widget build(BuildContext context) {
    final isLarge = points >= 50;
    final bgColor = isLarge ? AppColors.gold : AppColors.accentSoftBg;
    final textColor = isLarge ? AppColors.white : AppColors.brandCrimson;

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppRadii.pill),
      ),
      child: Text(
        '+$points pts',
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              color: textColor,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}
