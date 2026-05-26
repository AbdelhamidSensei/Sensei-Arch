// ═══════════════════════════════════════════════════════════════════
// FILE:     app_radii.dart
// LAYER:    core/theme
// PURPOSE:  Corner radius constants for the design system.
//
// PLAIN ENGLISH:
//   Consistent corner rounding across the app. Never hardcode
//   `BorderRadius.circular(16)` — use `AppRadii.card` instead.
//
// WHO CREATES ME:
//   Nobody — compile-time constants.
//
// WHO USES ME:
//   Cards, buttons, chips, inputs, modals — anything with rounded corners.
// ═══════════════════════════════════════════════════════════════════

/// Corner radius constants.
///
/// PLAIN ENGLISH: named border radii so every rounded corner in the app
/// is consistent. Change a value here and all matching widgets update.
abstract final class AppRadii {
  /// 8 px — small elements (chips, tags).
  static const double sm = 8;

  /// 12 px — medium elements (inputs, small cards).
  static const double md = 12;

  /// 14 px — buttons.
  static const double btn = 14;

  /// 16 px — cards and dialogs.
  static const double card = 16;

  /// 999 px — fully rounded (pills, avatars).
  static const double pill = 999;
}
