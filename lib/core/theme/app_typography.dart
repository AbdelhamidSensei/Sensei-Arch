// ═══════════════════════════════════════════════════════════════════
// FILE:     app_typography.dart
// LAYER:    core/theme
// PURPOSE:  Text styles using Plus Jakarta Sans via google_fonts.
//
// PLAIN ENGLISH:
//   Defines every text style the app uses (headings, body, labels).
//   All styles use the Plus Jakarta Sans typeface and are wired into
//   the Material TextTheme so `Theme.of(context).textTheme.bodyLarge`
//   just works with the branded font.
//
// WHO CREATES ME:
//   Nobody — accessed as a static getter.
//
// WHO USES ME:
//   AppTheme uses this to build ThemeData. Widgets use it via Theme.of.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:sensei/core/theme/app_colors.dart';

/// IDH-branded text theme built on Plus Jakarta Sans.
///
/// PLAIN ENGLISH: the typeface and sizing rules for every piece of text
/// in the app. Follows the Material 3 naming convention so widgets can
/// use `Theme.of(context).textTheme.titleLarge` etc.
abstract final class AppTypography {
  /// The complete [TextTheme] wired with Plus Jakarta Sans.
  static TextTheme get textTheme {
    return GoogleFonts.plusJakartaSansTextTheme(
      const TextTheme(
        // 32 / w800 — Welcome hero
        displayLarge: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.w800,
          color: AppColors.textPrimary,
        ),
        // 24 / w700 — Screen titles
        headlineLarge: TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
        // 20 / w700 — Section headers
        titleLarge: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: AppColors.textPrimary,
        ),
        // 16 / w600 — Card titles
        titleMedium: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        // 16 / w400 — Body copy
        bodyLarge: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w400,
          color: AppColors.textPrimary,
        ),
        // 14 / w400 — Secondary body
        bodyMedium: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w400,
          color: AppColors.textSecondary,
        ),
        // 14 / w600 — Button text
        labelLarge: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AppColors.textPrimary,
        ),
        // 12 / w500 — Captions, chips
        labelSmall: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: AppColors.textMuted,
        ),
      ),
    );
  }
}
