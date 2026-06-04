// ═══════════════════════════════════════════════════════════════════
// FILE:     privacy_settings.dart
// LAYER:    core / privacy
// PURPOSE:  Defines the data model for all user-configurable privacy
//           and playback settings.
//
// ARCHITECTURE PATTERN — IMMUTABLE MODEL + copyWith:
//   This class is IMMUTABLE — every field is `final`, meaning once a
//   PrivacySettings object is created, it can never be changed. To
//   "update" a setting, you create a NEW object using copyWith().
//
//   WHY immutable? In state management (Riverpod, BLoC, etc.), immutable
//   models make state changes predictable and easy to track. When you
//   assign a new object to a StateProvider, Riverpod knows the state
//   changed and rebuilds listening widgets. With a mutable object, you'd
//   have to manually notify listeners after each change.
//
//   WHY copyWith? It lets you create a new object that's identical to
//   the current one EXCEPT for the fields you specify. Example:
//     settings.copyWith(blockAds: false)
//   returns a new PrivacySettings with blockAds=false and everything
//   else unchanged. This is Dart's standard pattern for immutable models
//   (also used by Flutter's ThemeData, TextStyle, etc.).
//
// WHO CREATES ME:
//   - PrivacyManager.load() creates me from saved SharedPreferences.
//   - copyWith() creates modified copies when settings change.
//   - The const constructor provides sensible defaults.
//
// WHO USES ME:
//   - browser_providers.dart holds me in a StateProvider.
//   - BrowserScreen reads me to decide which scripts to inject.
//   - SettingsScreen reads/writes me for the toggle switches.
// ═══════════════════════════════════════════════════════════════════

/// User-configurable privacy and playback settings.
///
/// This is an IMMUTABLE data class — use [copyWith] to create modified copies.
class PrivacySettings {
  const PrivacySettings({
    this.blockAds = true,
    this.blockTrackers = true,
    this.spoofUserAgent = true,
    this.clearCookiesOnExit = false,
    this.allowSignIn = true,
    this.backgroundPlayback = true,
    this.pictureInPicture = true,
    this.sponsorBlock = true,
  });

  final bool blockAds;
  final bool blockTrackers;
  final bool spoofUserAgent;
  final bool clearCookiesOnExit;
  final bool allowSignIn;

  /// Keep audio playing when app is minimized or screen is off.
  final bool backgroundPlayback;

  /// Enable floating mini-player (PiP) when leaving the app.
  final bool pictureInPicture;

  /// Auto-skip sponsor segments using SponsorBlock community data.
  final bool sponsorBlock;

  /// Creates a NEW PrivacySettings with some fields changed.
  ///
  /// The `??` (null-aware) operator is key here: if the caller passes a
  /// new value, we use it; if they pass null (or don't pass it at all),
  /// we keep the current value. This is why all parameters are nullable
  /// (`bool?`) — null means "don't change this field."
  ///
  /// Example usage:
  ///   final updated = settings.copyWith(blockAds: false);
  ///   // updated.blockAds == false, everything else unchanged
  PrivacySettings copyWith({
    bool? blockAds,
    bool? blockTrackers,
    bool? spoofUserAgent,
    bool? clearCookiesOnExit,
    bool? allowSignIn,
    bool? backgroundPlayback,
    bool? pictureInPicture,
    bool? sponsorBlock,
  }) {
    return PrivacySettings(
      blockAds: blockAds ?? this.blockAds,
      blockTrackers: blockTrackers ?? this.blockTrackers,
      spoofUserAgent: spoofUserAgent ?? this.spoofUserAgent,
      clearCookiesOnExit: clearCookiesOnExit ?? this.clearCookiesOnExit,
      allowSignIn: allowSignIn ?? this.allowSignIn,
      backgroundPlayback: backgroundPlayback ?? this.backgroundPlayback,
      pictureInPicture: pictureInPicture ?? this.pictureInPicture,
      sponsorBlock: sponsorBlock ?? this.sponsorBlock,
    );
  }
}
