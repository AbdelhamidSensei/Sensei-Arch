// ═══════════════════════════════════════════════════════════════════
// FILE:     module_tile.dart
// LAYER:    core/widgets
// PURPOSE:  Big dashboard tile with icon, title, and navigation arrow.
//
// PLAIN ENGLISH:
//   A square-ish card used in the dashboard's 2x3 grid. Shows an icon
//   in the top-left, a title at the bottom-left, and a small arrow in
//   the bottom-right. The accent color tints the icon background.
//
// WHO CREATES ME:
//   DashboardScreen uses 6 of these in a grid.
//
// WHO USES ME:
//   Dashboard, hub screens.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_shadows.dart';
import 'package:sensei/core/theme/app_spacing.dart';

/// A dashboard module tile with icon, title, and accent color.
///
/// PLAIN ENGLISH: the big tappable squares on the dashboard grid.
/// Each one represents a module (Community, Feedback, etc.). Tapping
/// it navigates to that module's hub screen.
class ModuleTile extends StatelessWidget {
  /// Creates a [ModuleTile].
  ///
  /// [icon] — the tile's icon.
  /// [title] — the tile label.
  /// [accentColor] — tints the icon circle background.
  /// [onTap] — tap callback (usually navigation).
  const ModuleTile({
    super.key,
    required this.icon,
    required this.title,
    required this.accentColor,
    this.onTap,
  });

  /// The tile icon.
  final IconData icon;

  /// The tile title.
  final String title;

  /// The accent color for the icon background.
  final Color accentColor;

  /// Tap callback.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: AppColors.surfaceCard,
          borderRadius: BorderRadius.circular(AppRadii.card),
          boxShadow: const [AppShadows.soft],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Icon with tinted circle background
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: accentColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(AppRadii.sm),
              ),
              child: Icon(icon, color: accentColor, size: 22),
            ),
            const Spacer(),
            // Title and arrow
            Row(
              children: [
                Expanded(
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleMedium,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 14,
                  color: AppColors.textMuted,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
