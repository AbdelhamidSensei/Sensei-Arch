// ═══════════════════════════════════════════════════════════════════
// FILE:     idh_button.dart
// LAYER:    core/widgets
// PURPOSE:  Branded button with primary, secondary, and ghost variants.
//
// PLAIN ENGLISH:
//   One button widget with three visual modes:
//   - Primary: crimson fill, white text (main CTAs).
//   - Secondary: crimson outline, crimson text.
//   - Ghost: transparent, crimson text (subtle actions).
//   Supports loading state (shows spinner) and disabled state.
//
// WHO CREATES ME:
//   Feature screens use this for all tappable actions.
//
// WHO USES ME:
//   Sign-in, forms, modals, CTAs everywhere.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';

import 'package:sensei/core/theme/app_spacing.dart';

/// The visual variant of an [IdhButton].
enum IdhButtonVariant {
  /// Filled crimson background, white text.
  primary,

  /// Crimson outline, crimson text, transparent background.
  secondary,

  /// No outline or fill, crimson text.
  ghost,
}

/// A branded button with primary/secondary/ghost variants.
///
/// PLAIN ENGLISH: the single button widget used across the app.
/// Set [variant] to control the visual style. Set [isLoading] to
/// show a spinner instead of the label. Set [onPressed] to null
/// to disable the button.
class IdhButton extends StatelessWidget {
  /// Creates an [IdhButton].
  ///
  /// [label] — the button text.
  /// [onPressed] — tap callback. Null = disabled.
  /// [variant] — visual style.
  /// [isLoading] — shows a spinner and disables tap.
  /// [icon] — optional leading icon.
  /// [isExpanded] — when true, stretches to full width.
  const IdhButton({
    super.key,
    required this.label,
    this.onPressed,
    this.variant = IdhButtonVariant.primary,
    this.isLoading = false,
    this.icon,
    this.isExpanded = false,
  });

  /// Convenience constructor for primary variant.
  const IdhButton.primary({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.icon,
    this.isExpanded = false,
  }) : variant = IdhButtonVariant.primary;

  /// Convenience constructor for secondary variant.
  const IdhButton.secondary({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.icon,
    this.isExpanded = false,
  }) : variant = IdhButtonVariant.secondary;

  /// Convenience constructor for ghost variant.
  const IdhButton.ghost({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.icon,
    this.isExpanded = false,
  }) : variant = IdhButtonVariant.ghost;

  /// The button label.
  final String label;

  /// Tap callback. Null disables the button.
  final VoidCallback? onPressed;

  /// Visual variant.
  final IdhButtonVariant variant;

  /// Shows a loading spinner and disables the button.
  final bool isLoading;

  /// Optional leading icon.
  final IconData? icon;

  /// When true, the button stretches to fill available width.
  final bool isExpanded;

  @override
  Widget build(BuildContext context) {
    final effectiveOnPressed = isLoading ? null : onPressed;

    final child = isLoading
        ? const SizedBox(
            height: 20,
            width: 20,
            child: CircularProgressIndicator(strokeWidth: 2),
          )
        : Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (icon != null) ...[
                Icon(icon, size: 18),
                const SizedBox(width: AppSpacing.sm),
              ],
              Text(label),
            ],
          );

    final Widget button;
    switch (variant) {
      case IdhButtonVariant.primary:
        button = ElevatedButton(
          onPressed: effectiveOnPressed,
          child: child,
        );
      case IdhButtonVariant.secondary:
        button = OutlinedButton(
          onPressed: effectiveOnPressed,
          child: child,
        );
      case IdhButtonVariant.ghost:
        button = TextButton(
          onPressed: effectiveOnPressed,
          child: child,
        );
    }

    if (isExpanded) {
      return SizedBox(
        width: double.infinity,
        child: button,
      );
    }

    return button;
  }
}
