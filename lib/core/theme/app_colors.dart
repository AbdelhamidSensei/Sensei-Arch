// ═══════════════════════════════════════════════════════════════════
// FILE:     app_colors.dart
// LAYER:    core/theme
// PURPOSE:  Centralized color tokens for the entire app.
//
// PLAIN ENGLISH:
//   This is the ONLY place colors are defined. Widgets reference
//   AppColors.xxx — they never hardcode a Color value. To rebrand,
//   change values here and the whole app updates.
//
// WHO CREATES ME:
//   Nobody — compile-time constants.
//
// WHO USES ME:
//   Every widget, theme, and screen in the app.
//
// WHAT I TALK TO:
//   Nothing — pure constants.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';

/// All color tokens for the IDH brand.
///
/// PLAIN ENGLISH: the single source of truth for every color in the app.
/// Never use raw `Color(0xFF...)` in widgets — always reference this class.
abstract final class AppColors {
  // ── Brand (the 5 official palette colors) ─────────────────────────────
  /// Primary CTAs, AppBar accents.
  static const Color brandCrimson = Color(0xFFB11E28);

  /// Pressed states, gradients, dark hero backgrounds.
  static const Color brandWine = Color(0xFFA50D1A);

  /// Soft accent, badges, celebrations.
  static const Color brandRose = Color(0xFFD97E85);

  /// Muted text, disabled states, icons.
  static const Color brandGray = Color(0xFFA6A6A6);

  /// Page background, dividers.
  static const Color brandMist = Color(0xFFF2F2F2);

  // ── Base ──────────────────────────────────────────────────────────────
  /// Pure white.
  static const Color white = Color(0xFFFFFFFF);

  /// Near-black for type (no pure black in palette).
  static const Color ink = Color(0xFF1A1A1A);

  // ── Surfaces ──────────────────────────────────────────────────────────
  /// Default page/scaffold background.
  static const Color surface = brandMist;

  /// Card and elevated surface background.
  static const Color surfaceCard = white;

  /// Dark surface (hero headers, branded sections).
  static const Color surfaceDark = brandWine;

  /// Divider lines.
  static const Color divider = Color(0xFFE5E5E5);

  // ── Text ──────────────────────────────────────────────────────────────
  /// Primary text color.
  static const Color textPrimary = ink;

  /// Secondary text (subtitles, descriptions).
  static const Color textSecondary = Color(0xFF595959);

  /// Muted text (hints, placeholders).
  static const Color textMuted = brandGray;

  /// Text on dark backgrounds.
  static const Color textOnDark = white;

  /// Text on accent-colored backgrounds.
  static const Color textOnAccent = white;

  // ── Derived accents ───────────────────────────────────────────────────
  /// Soft accent color.
  static const Color accentSoft = brandRose;

  /// Very light accent background.
  static const Color accentSoftBg = Color(0xFFFCE9EB);

  /// Light crimson background for chips and badges.
  static const Color accentCrimsonBg = Color(0xFFFADCDF);

  // ── Semantic (muted to harmonize) ─────────────────────────────────────
  /// Success / positive actions.
  static const Color success = Color(0xFF2E7D32);

  /// Warning / caution.
  static const Color warning = Color(0xFFD68A1F);

  /// Danger / destructive actions.
  static const Color danger = brandCrimson;

  /// Informational.
  static const Color info = Color(0xFF3F6FA3);

  // ── Mood spectrum (5 emojis: very happy → very awful) ─────────────────
  /// Mood: Great.
  static const Color moodGreat = Color(0xFF2E7D32);

  /// Mood: Good.
  static const Color moodGood = Color(0xFF8FAF3F);

  /// Mood: Meh.
  static const Color moodMeh = Color(0xFFD9B23F);

  /// Mood: Bad.
  static const Color moodBad = Color(0xFFD68A1F);

  /// Mood: Awful.
  static const Color moodAwful = brandCrimson;

  // ── Gamification (badge tiers) ────────────────────────────────────────
  /// Gold tier.
  static const Color gold = Color(0xFFD4A93A);

  /// Silver tier.
  static const Color silver = Color(0xFFB8B8B8);

  /// Bronze tier.
  static const Color bronze = Color(0xFFB07A4A);

  // ── Named gradients ───────────────────────────────────────────────────
  /// Brand gradient: wine → crimson (diagonal).
  static const LinearGradient brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [brandWine, brandCrimson],
  );

  /// Soft gradient: rose → crimson (diagonal).
  static const LinearGradient softGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [brandRose, brandCrimson],
  );
}
