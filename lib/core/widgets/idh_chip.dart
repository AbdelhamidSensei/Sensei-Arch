// ═══════════════════════════════════════════════════════════════════
// FILE:     idh_chip.dart
// LAYER:    core/widgets
// PURPOSE:  Pill chip with selected/unselected states.
//
// PLAIN ENGLISH:
//   A small pill-shaped label that can be tapped to toggle selection.
//   Selected state uses accentCrimsonBg + brandCrimson text. Unselected
//   uses the mist background + secondary text.
//
// WHO CREATES ME:
//   Filter bars, category selectors, tag lists.
//
// WHO USES ME:
//   Newsletter categories, event types, survey question options.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_spacing.dart';

/// A branded pill chip with selected/unselected visual states.
///
/// PLAIN ENGLISH: a small tappable label. Selected = crimson tint,
/// unselected = mist background. Used for filters, categories, tags.
class IdhChip extends StatelessWidget {
  /// Creates an [IdhChip].
  ///
  /// [label] — the chip text.
  /// [isSelected] — controls the visual state.
  /// [onTap] — tap callback.
  const IdhChip({
    super.key,
    required this.label,
    this.isSelected = false,
    this.onTap,
  });

  /// The chip label.
  final String label;

  /// Whether the chip is currently selected.
  final bool isSelected;

  /// Tap callback.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.accentCrimsonBg : AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadii.pill),
        ),
        child: Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: isSelected
                    ? AppColors.brandCrimson
                    : AppColors.textSecondary,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              ),
        ),
      ),
    );
  }
}
