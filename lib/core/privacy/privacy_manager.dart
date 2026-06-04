// ═══════════════════════════════════════════════════════════════════
// FILE:     privacy_manager.dart
// LAYER:    core / privacy
// PURPOSE:  Handles PERSISTENCE of privacy settings — saving to and
//           loading from SharedPreferences (local key-value storage).
//
// ARCHITECTURE PATTERN — MODEL + MANAGER SEPARATION:
//   We separate the data model (PrivacySettings) from its persistence
//   logic (PrivacyManager) for several reasons:
//   1. Single Responsibility: the model only defines WHAT the data is;
//      the manager handles HOW it's stored.
//   2. Testability: you can test PrivacySettings without needing
//      SharedPreferences (no disk I/O in unit tests).
//   3. Swappability: if we later switch from SharedPreferences to Hive
//      or SQLite, only this file changes — the model stays the same.
//
// WHAT IS SharedPreferences?
//   A Flutter plugin that stores simple key-value pairs on disk.
//   On Android it uses Android's SharedPreferences (XML file).
//   On iOS it uses NSUserDefaults. It's async because disk I/O.
//   Only supports: bool, int, double, String, List<String>.
//
// WHO USES ME:
//   - main.dart calls load() at startup to get saved settings.
//   - SettingsScreen calls save() whenever the user toggles a switch.
// ═══════════════════════════════════════════════════════════════════

import 'package:shared_preferences/shared_preferences.dart';
import 'package:vistream/core/privacy/privacy_settings.dart';

/// Persists and retrieves [PrivacySettings] from SharedPreferences.
///
/// All methods are static because we don't need instance state — this is
/// a pure utility class that maps PrivacySettings fields to/from string keys.
class PrivacyManager {
  static const _keyBlockAds = 'privacy_block_ads';
  static const _keyBlockTrackers = 'privacy_block_trackers';
  static const _keySpoofUserAgent = 'privacy_spoof_ua';
  static const _keyClearCookies = 'privacy_clear_cookies';
  static const _keyAllowSignIn = 'privacy_allow_signin';
  static const _keyBackgroundPlayback = 'privacy_bg_playback';
  static const _keyPiP = 'privacy_pip';
  static const _keySponsorBlock = 'privacy_sponsorblock';

  /// Loads saved settings from disk, falling back to defaults.
  ///
  /// The `?? true` pattern means: if no value was saved yet (first launch),
  /// use the default. This is how we set sensible defaults without a
  /// separate "first run" check.
  static Future<PrivacySettings> load() async {
    final prefs = await SharedPreferences.getInstance();
    return PrivacySettings(
      blockAds: prefs.getBool(_keyBlockAds) ?? true,
      blockTrackers: prefs.getBool(_keyBlockTrackers) ?? true,
      spoofUserAgent: prefs.getBool(_keySpoofUserAgent) ?? true,
      clearCookiesOnExit: prefs.getBool(_keyClearCookies) ?? false,
      allowSignIn: prefs.getBool(_keyAllowSignIn) ?? true,
      backgroundPlayback: prefs.getBool(_keyBackgroundPlayback) ?? true,
      pictureInPicture: prefs.getBool(_keyPiP) ?? true,
      sponsorBlock: prefs.getBool(_keySponsorBlock) ?? true,
    );
  }

  /// Saves all settings to disk.
  ///
  /// We use Future.wait() to run all setBool() calls in PARALLEL rather
  /// than sequentially. Each setBool() is an async disk write — running
  /// them in parallel is faster than awaiting each one individually.
  static Future<void> save(PrivacySettings settings) async {
    final prefs = await SharedPreferences.getInstance();
    await Future.wait([
      prefs.setBool(_keyBlockAds, settings.blockAds),
      prefs.setBool(_keyBlockTrackers, settings.blockTrackers),
      prefs.setBool(_keySpoofUserAgent, settings.spoofUserAgent),
      prefs.setBool(_keyClearCookies, settings.clearCookiesOnExit),
      prefs.setBool(_keyAllowSignIn, settings.allowSignIn),
      prefs.setBool(_keyBackgroundPlayback, settings.backgroundPlayback),
      prefs.setBool(_keyPiP, settings.pictureInPicture),
      prefs.setBool(_keySponsorBlock, settings.sponsorBlock),
    ]);
  }

  /// A generic user-agent string that hides the real device identity.
  ///
  /// WHY spoof? Websites use User-Agent to fingerprint and track users.
  /// By sending a common/generic UA, we blend in with millions of other
  /// Chrome-on-Android users, making tracking harder.
  static const String spoofedUserAgent =
      'Mozilla/5.0 (Linux; Android 14) AppleWebKit/537.36 '
      '(KHTML, like Gecko) Chrome/125.0.0.0 Mobile Safari/537.36';
}
