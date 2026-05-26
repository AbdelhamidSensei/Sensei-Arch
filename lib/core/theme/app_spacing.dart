// ═══════════════════════════════════════════════════════════════════
// FILE:     app_spacing.dart
// LAYER:    core/theme
// PURPOSE:  Spacing constants following a 4-point grid.
//
// PLAIN ENGLISH:
//   Instead of scattering magic numbers like 16 or 24 in EdgeInsets,
//   we use named constants. This keeps spacing consistent and makes
//   it easy to adjust the rhythm of the entire app in one place.
//
// WHO CREATES ME:
//   Nobody — compile-time constants.
//
// WHO USES ME:
//   Every widget that uses padding, margin, or gaps.
// ═══════════════════════════════════════════════════════════════════

/// Spacing constants on a 4-point grid.
///
/// PLAIN ENGLISH: use `AppSpacing.lg` instead of `16`. If the design
/// system ever changes spacing, update here and the whole app adjusts.
abstract final class AppSpacing {
  /// 4 px — hairline gaps, icon padding.
  static const double xs = 4;

  /// 8 px — tight gaps between related elements.
  static const double sm = 8;

  /// 12 px — medium gaps.
  static const double md = 12;

  /// 16 px — standard content padding.
  static const double lg = 16;

  /// 20 px — generous spacing.
  static const double xl = 20;

  /// 24 px — section spacing.
  static const double xxl = 24;

  /// 32 px — large section separators.
  static const double xxxl = 32;

  /// 40 px — hero-level spacing.
  static const double huge = 40;
}
