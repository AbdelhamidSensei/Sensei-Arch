// ═══════════════════════════════════════════════════════════════════
// FILE:     app_shadows.dart
// LAYER:    core/theme
// PURPOSE:  Named BoxShadow constants for consistent elevation.
//
// PLAIN ENGLISH:
//   Instead of defining BoxShadow inline every time, we define two
//   named presets: `card` (stronger, for elevated cards) and `soft`
//   (lighter, for subtle depth). Widgets reference these by name.
//
// WHO CREATES ME:
//   Nobody — compile-time constants.
//
// WHO USES ME:
//   IdhCard, elevated containers, modals.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/painting.dart';

/// Named shadow presets for the design system.
///
/// PLAIN ENGLISH: pre-defined shadows so cards and elevated elements
/// look consistent throughout the app.
abstract final class AppShadows {
  /// Card shadow — medium elevation, used on IdhCard and similar.
  static const BoxShadow card = BoxShadow(
    color: Color(0x11000000),
    blurRadius: 20,
    offset: Offset(0, 6),
  );

  /// Soft shadow — lighter elevation for subtle depth.
  static const BoxShadow soft = BoxShadow(
    color: Color(0x0A000000),
    blurRadius: 12,
    offset: Offset(0, 4),
  );
}
