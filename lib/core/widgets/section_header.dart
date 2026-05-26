// ═══════════════════════════════════════════════════════════════════
// FILE:     section_header.dart
// LAYER:    core/widgets
// PURPOSE:  "Section Title  >" header with optional trailing link.
//
// PLAIN ENGLISH:
//   A simple row used throughout the app to introduce list sections.
//   Shows a bold title on the left and an optional "See all" or
//   custom trailing action on the right.
//
// WHO CREATES ME:
//   Any screen with titled sections (dashboard carousels, lists).
//
// WHO USES ME:
//   Dashboard, home, profile, hub screens.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_spacing.dart';

/// A section header with title and optional trailing action.
///
/// PLAIN ENGLISH: "Featured  See all >" — the standard header above
/// horizontal carousels and list sections.
class SectionHeader extends StatelessWidget {
  /// Creates a [SectionHeader].
  ///
  /// [title] — the section title.
  /// [trailing] — optional trailing text (e.g., "See all").
  /// [onTrailingTap] — tap callback for the trailing text.
  const SectionHeader({
    super.key,
    required this.title,
    this.trailing,
    this.onTrailingTap,
  });

  /// The section title.
  final String title;

  /// Optional trailing text.
  final String? trailing;

  /// Tap callback for the trailing text.
  final VoidCallback? onTrailingTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.sm,
      ),
      child: Row(
        children: [
          Text(
            title,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const Spacer(),
          if (trailing != null)
            GestureDetector(
              onTap: onTrailingTap,
              child: Text(
                trailing!,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: AppColors.brandCrimson,
                    ),
              ),
            ),
        ],
      ),
    );
  }
}
