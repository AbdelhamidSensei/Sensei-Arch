// ═══════════════════════════════════════════════════════════════════
// FILE:     settings_screen.dart
// LAYER:    features / settings / presentation
// PURPOSE:  UI for toggling privacy, playback, and ad-blocking options.
//           Each toggle immediately updates the Riverpod state AND saves
//           to SharedPreferences for persistence across app restarts.
//
// KEY FLUTTER CONCEPT — ConsumerWidget:
//   ConsumerWidget is Riverpod's version of StatelessWidget that can
//   read providers. The build() method receives a `WidgetRef ref` which
//   lets us:
//     - ref.watch(provider): read + subscribe to changes (reactive)
//     - ref.read(provider): read once without subscribing
//     - ref.read(provider.notifier): get the StateController to update state
//
//   We don't need StatefulWidget here because all our state lives in
//   the Riverpod provider, not in local widget state.
//
// ref.watch vs ref.read:
//   - ref.watch(privacySettingsProvider) in build(): the widget REBUILDS
//     every time settings change. This is why toggles update instantly.
//   - ref.read(privacySettingsProvider.notifier) in _update(): we just
//     need the controller to SET new state, not subscribe to it.
//   Rule of thumb: watch in build(), read in callbacks.
//
// WHO CREATES ME: GoRouter's /settings route (see router.dart).
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:vistream/core/privacy/privacy_manager.dart';
import 'package:vistream/features/browser/di/browser_providers.dart';

/// Settings screen for configuring privacy, playback, and ad-blocking options.
///
/// ConsumerWidget = StatelessWidget + Riverpod. No local mutable state needed
/// because all settings live in the privacySettingsProvider.
class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // ref.watch() subscribes to the provider — this entire build() re-runs
    // whenever any setting changes, keeping all toggles in sync.
    final settings = ref.watch(privacySettingsProvider);

    // ref.read() gets the StateController without subscribing. We pass this
    // to _update() so it can set new state. Using ref.read here is correct
    // because we don't need to rebuild when the notifier itself changes.
    final notifier = ref.read(privacySettingsProvider.notifier);
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          // ── Ad Blocking ──
          _SectionHeader(title: 'Ad Blocking', icon: Icons.block),
          SwitchListTile(
            title: const Text('Block Ads'),
            subtitle: const Text(
              'Remove all video ads, banners, and promoted content',
            ),
            value: settings.blockAds,
            onChanged: (v) => _update(notifier, settings.copyWith(blockAds: v)),
          ),
          SwitchListTile(
            title: const Text('SponsorBlock'),
            subtitle: const Text(
              'Auto-skip in-video sponsor segments, intros, and outros',
            ),
            value: settings.sponsorBlock,
            onChanged: (v) => _update(notifier, settings.copyWith(sponsorBlock: v)),
          ),
          const Divider(height: 1),

          // ── Playback ──
          _SectionHeader(title: 'Playback', icon: Icons.play_circle_outline),
          SwitchListTile(
            title: const Text('Background Playback'),
            subtitle: const Text(
              'Keep audio playing when minimized or screen off',
            ),
            value: settings.backgroundPlayback,
            onChanged: (v) => _update(notifier, settings.copyWith(backgroundPlayback: v)),
          ),
          SwitchListTile(
            title: const Text('Picture-in-Picture'),
            subtitle: const Text(
              'Floating mini-player when you leave the app',
            ),
            value: settings.pictureInPicture,
            onChanged: (v) => _update(notifier, settings.copyWith(pictureInPicture: v)),
          ),
          const Divider(height: 1),

          // ── Privacy ──
          _SectionHeader(title: 'Privacy', icon: Icons.shield),
          SwitchListTile(
            title: const Text('Block Trackers'),
            subtitle: const Text(
              'Block analytics, tracking pixels, and fingerprinting',
            ),
            value: settings.blockTrackers,
            onChanged: (v) => _update(notifier, settings.copyWith(blockTrackers: v)),
          ),
          SwitchListTile(
            title: const Text('Spoof User Agent'),
            subtitle: const Text(
              'Send a generic device identity to websites',
            ),
            value: settings.spoofUserAgent,
            onChanged: (v) => _update(notifier, settings.copyWith(spoofUserAgent: v)),
          ),
          SwitchListTile(
            title: const Text('Clear Cookies on Exit'),
            subtitle: const Text(
              'Wipe all site data when the app closes',
            ),
            value: settings.clearCookiesOnExit,
            onChanged: (v) => _update(notifier, settings.copyWith(clearCookiesOnExit: v)),
          ),
          const Divider(height: 1),

          // ── Account ──
          _SectionHeader(title: 'Account', icon: Icons.person),
          SwitchListTile(
            title: const Text('Allow Sign-In'),
            subtitle: const Text(
              'Let you log into Google/YouTube for personalization',
            ),
            value: settings.allowSignIn,
            onChanged: (v) => _update(notifier, settings.copyWith(allowSignIn: v)),
          ),
          const Divider(height: 1),

          // ── About ──
          _SectionHeader(title: 'About', icon: Icons.info_outline),
          ListTile(
            title: const Text('Vistream'),
            subtitle: const Text('v1.1.0 — Privacy-focused video browser'),
          ),
          ListTile(
            title: const Text('Ad Blocking'),
            subtitle: const Text(
              'Dual layer: domain blocklist + JS injection\n'
              'Pre-load interception + real-time mutation observer',
            ),
            trailing: Icon(Icons.verified_user, color: theme.colorScheme.primary),
          ),
          ListTile(
            title: const Text('SponsorBlock'),
            subtitle: const Text(
              'Community-powered sponsor detection\n'
              'Categories: sponsor, selfpromo, intro, outro',
            ),
            trailing: Icon(Icons.skip_next, color: theme.colorScheme.primary),
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }

  /// Updates both in-memory state (Riverpod) and persistent storage (disk).
  ///
  /// Two things happen:
  /// 1. notifier.state = settings → Riverpod notifies all watchers, triggering
  ///    widget rebuilds (the toggle visually flips).
  /// 2. PrivacyManager.save() → writes to SharedPreferences so the setting
  ///    survives app restarts.
  ///
  /// We don't await save() because the UI should update instantly — the disk
  /// write can happen in the background.
  void _update(StateController<dynamic> notifier, dynamic settings) {
    notifier.state = settings;
    PrivacyManager.save(settings);
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, required this.icon});

  final String title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Row(
        children: [
          Icon(icon, size: 20, color: theme.colorScheme.primary),
          const SizedBox(width: 8),
          Text(
            title,
            style: theme.textTheme.titleSmall?.copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
