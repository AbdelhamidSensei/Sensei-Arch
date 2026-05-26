// ═══════════════════════════════════════════════════════════════════
// FILE:     idh_text_field.dart
// LAYER:    core/widgets
// PURPOSE:  Branded input field with outline border, prefix/suffix icons.
//
// PLAIN ENGLISH:
//   A styled TextField matching the IDH design system. Supports all
//   standard TextField features (hint, label, obscure, multiline)
//   plus prefix/suffix icons and error text.
//
// WHO CREATES ME:
//   Feature screens with forms (sign-in, speakup, referrals, search).
//
// WHO USES ME:
//   Any screen needing user text input.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';

/// A branded text input field.
///
/// PLAIN ENGLISH: the standard text field across the app. Picks up
/// the InputDecorationTheme from AppTheme automatically. Extra props
/// like [prefixIcon] and [suffixIcon] add icons inside the field.
class IdhTextField extends StatelessWidget {
  /// Creates an [IdhTextField].
  ///
  /// [hint] — placeholder text.
  /// [label] — floating label.
  /// [controller] — text editing controller.
  /// [obscureText] — hides input (passwords).
  /// [prefixIcon] — icon on the left.
  /// [suffixIcon] — widget on the right (e.g., visibility toggle).
  /// [errorText] — shows an error message below the field.
  /// [maxLines] — number of lines (null = auto, 1 = single line).
  /// [onChanged] — called on every keystroke.
  /// [onSubmitted] — called when the user presses done/enter.
  /// [keyboardType] — the keyboard type.
  /// [textInputAction] — the action button on the keyboard.
  const IdhTextField({
    super.key,
    this.hint,
    this.label,
    this.controller,
    this.obscureText = false,
    this.prefixIcon,
    this.suffixIcon,
    this.errorText,
    this.maxLines = 1,
    this.onChanged,
    this.onSubmitted,
    this.keyboardType,
    this.textInputAction,
  });

  /// Placeholder text shown when the field is empty.
  final String? hint;

  /// Floating label above the field.
  final String? label;

  /// Text editing controller.
  final TextEditingController? controller;

  /// Whether to obscure input (for passwords).
  final bool obscureText;

  /// Icon on the left side of the field.
  final IconData? prefixIcon;

  /// Widget on the right side of the field.
  final Widget? suffixIcon;

  /// Error message shown below the field.
  final String? errorText;

  /// Number of visible lines.
  final int? maxLines;

  /// Called on every keystroke.
  final ValueChanged<String>? onChanged;

  /// Called when the user submits.
  final ValueChanged<String>? onSubmitted;

  /// Keyboard type.
  final TextInputType? keyboardType;

  /// Action button on the keyboard.
  final TextInputAction? textInputAction;

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      obscureText: obscureText,
      maxLines: obscureText ? 1 : maxLines,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      decoration: InputDecoration(
        hintText: hint,
        labelText: label,
        errorText: errorText,
        prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null,
        suffixIcon: suffixIcon,
      ),
    );
  }
}
