// ═══════════════════════════════════════════════════════════════════
// FILE:     home_screen.dart
// LAYER:    features / home / presentation
// PURPOSE:  The app's landing screen — shows platform tiles (YouTube,
//           YouTube Music, Custom URL) that launch the browser.
//
// NAVIGATION PATTERN — GoRouter extra params:
//   When the user taps a tile, we navigate with:
//     context.push('/browser', extra: 'https://m.youtube.com')
//
//   The `extra` parameter lets us pass arbitrary data to the destination
//   route WITHOUT putting it in the URL. This is cleaner than URL query
//   params for complex data. The receiving route (see router.dart) reads
//   it with `state.extra as String`.
//
//   NOTE: `extra` is NOT preserved across browser refresh on web or
//   deep links. For this app (mobile-only), that's fine.
//
// WIDGET COMPOSITION:
//   _PlatformTile is a private widget (prefixed with _) that encapsulates
//   the tile's visual design. Making it a separate widget keeps HomeScreen's
//   build() method clean and makes each tile reusable. The underscore means
//   it's only visible within this file.
//
// WHO CREATES ME: GoRouter's '/' route (see router.dart).
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// Home screen with platform tiles for launching video browsers.
///
/// This is a plain StatelessWidget (no state, no Riverpod) because it
/// only displays static tiles and navigates on tap — no reactive data needed.
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Vistream'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            tooltip: 'Settings',
            // context.push() is GoRouter's navigation method.
            // push() adds to the stack (user can go back), vs go() which replaces.
            onPressed: () => context.push('/settings'),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header ──
            Text(
              'Browse Privately',
              style: theme.textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'Ad-free, tracker-free video browsing',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 24),

            // ── Platform Tiles ──
            Text(
              'Platforms',
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 12),
            // Each tile passes a different URL via GoRouter's `extra` parameter.
            // The BrowserScreen receives this URL as widget.initialUrl.
            // We use m.youtube.com (mobile site) because it works better in
            // a mobile WebView than the desktop site.
            _PlatformTile(
              icon: Icons.play_circle_filled,
              name: 'YouTube',
              subtitle: 'Videos, Shorts, Music',
              color: Colors.red,
              onTap: () => context.push(
                '/browser',
                extra: 'https://m.youtube.com',
              ),
            ),
            const SizedBox(height: 12),
            _PlatformTile(
              icon: Icons.music_note,
              name: 'YouTube Music',
              subtitle: 'Ad-free music streaming',
              color: Colors.redAccent,
              onTap: () => context.push(
                '/browser',
                extra: 'https://music.youtube.com',
              ),
            ),
            const SizedBox(height: 12),
            _PlatformTile(
              icon: Icons.language,
              name: 'Custom URL',
              subtitle: 'Enter any video site',
              color: theme.colorScheme.primary,
              onTap: () => _showUrlDialog(context),
            ),
          ],
        ),
      ),
    );
  }

  void _showUrlDialog(BuildContext context) {
    final controller = TextEditingController();

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Enter URL'),
        content: TextField(
          controller: controller,
          autofocus: true,
          keyboardType: TextInputType.url,
          decoration: const InputDecoration(
            hintText: 'https://example.com',
            prefixIcon: Icon(Icons.link),
          ),
          onSubmitted: (value) {
            Navigator.pop(ctx);
            _navigateToUrl(context, value);
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(ctx);
              _navigateToUrl(context, controller.text);
            },
            child: const Text('Go'),
          ),
        ],
      ),
    );
  }

  void _navigateToUrl(BuildContext context, String url) {
    var formatted = url.trim();
    if (formatted.isEmpty) return;
    if (!formatted.startsWith('http')) {
      formatted = 'https://$formatted';
    }
    context.push('/browser', extra: formatted);
  }
}

/// A private helper widget for the platform selection tiles.
///
/// The underscore prefix (_PlatformTile) makes this class file-private
/// in Dart — it can only be used within home_screen.dart. This is good
/// practice for widgets that are only relevant to one screen.
///
/// VoidCallback is a Dart typedef for `void Function()` — a function
/// that takes no arguments and returns nothing. Perfect for onTap handlers.
class _PlatformTile extends StatelessWidget {
  const _PlatformTile({
    required this.icon,
    required this.name,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  final IconData icon;
  final String name;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(
          color: theme.colorScheme.outlineVariant,
          width: 1,
        ),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: color.withAlpha(30),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(icon, color: color, size: 28),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                size: 16,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
