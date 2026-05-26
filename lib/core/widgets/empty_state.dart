// ═══════════════════════════════════════════════════════════════════
// FILE:     empty_state.dart
// LAYER:    core/widgets
// PURPOSE:  Empty / error state with icon, title, subtitle, and CTA.
//
// PLAIN ENGLISH:
//   Used when a list has no data or an error occurred. Shows a
//   centered icon, title, subtitle, and an optional retry button.
//   Replaces the raw error views scattered across screens with a
//   consistent, branded component.
//
// WHO CREATES ME:
//   List screens when the data is empty or loading fails.
//
// WHO USES ME:
//   Newsletter list, events list, users list, any list screen.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_button.dart';

/// A centered empty/error state with icon, text, and optional CTA.
///
/// PLAIN ENGLISH: the standard "nothing here" or "something broke"
/// screen. Shows a big icon, a title, a subtitle, and an optional
/// retry button.
class EmptyState extends StatelessWidget {
  /// Creates an [EmptyState].
  ///
  /// [icon] — the large icon to display.
  /// [title] — the main message.
  /// [subtitle] — additional context.
  /// [actionLabel] — optional button label.
  /// [onAction] — optional button callback.
  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    this.actionLabel,
    this.onAction,
  });

  /// The large centered icon.
  final IconData icon;

  /// The main message.
  final String title;

  /// Additional context text.
  final String? subtitle;

  /// Optional CTA button label.
  final String? actionLabel;

  /// Optional CTA button callback.
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 64,
              color: AppColors.textMuted,
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              title,
              style: Theme.of(context).textTheme.titleLarge,
              textAlign: TextAlign.center,
            ),
            if (subtitle != null) ...[
              const SizedBox(height: AppSpacing.sm),
              Text(
                subtitle!,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textMuted,
                    ),
                textAlign: TextAlign.center,
              ),
            ],
            if (actionLabel != null && onAction != null) ...[
              const SizedBox(height: AppSpacing.xxl),
              IdhButton.primary(
                label: actionLabel!,
                icon: Icons.refresh,
                onPressed: onAction,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
