// ═══════════════════════════════════════════════════════════════════
// FILE:     social_media_screen.dart
// LAYER:    presentation
// PURPOSE:  Grid of social media platform cards linking to IDH's
//           official accounts via url_launcher.
//
// PLAIN ENGLISH:
//   Shows 6 platform cards (Facebook, Instagram, LinkedIn, X,
//   YouTube, TikTok) in a grid. Tapping opens the respective
//   social media URL in the external browser.
//
// WHO CREATES ME:
//   GoRouter at /community/social-media.
//
// WHO USES ME:
//   Community hub's "Social Media" tile navigates here.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/core/widgets/idh_card.dart';

/// Social Media screen — links to IDH official social accounts.
class SocialMediaScreen extends StatelessWidget {
  const SocialMediaScreen({super.key});

  Future<void> _openUrl(BuildContext context, String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri, mode: LaunchMode.externalApplication);
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not open $url')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'Social Media'),
      body: ListView(
        padding: const EdgeInsets.only(bottom: AppSpacing.huge),
        children: [
          // ─── Hero section ─────────────────────────────────────
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Container(
              decoration: BoxDecoration(
                gradient: AppColors.softGradient,
                borderRadius: BorderRadius.circular(AppRadii.card),
              ),
              padding: const EdgeInsets.all(AppSpacing.xxl),
              child: Column(
                children: [
                  const Icon(Icons.share, color: AppColors.white, size: 36),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Follow IDH everywhere',
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(color: AppColors.white),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Stay up to date with IDH news, events, and behind-the-scenes '
                    'content on our official social channels.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.white.withValues(alpha: 0.9),
                        ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ).animate().fadeIn(duration: 350.ms).slideY(begin: 0.04, end: 0),

          const SizedBox(height: AppSpacing.sm),

          // ─── Platform grid ────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: AppSpacing.md,
              crossAxisSpacing: AppSpacing.md,
              childAspectRatio: 1.3,
              children: _platforms.asMap().entries.map((entry) {
                final index = entry.key;
                final platform = entry.value;
                return IdhCard(
                  onTap: () => _openUrl(context, platform.url),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: platform.color.withValues(alpha: 0.12),
                          borderRadius:
                              BorderRadius.circular(AppRadii.md),
                        ),
                        child: Icon(
                          platform.icon,
                          color: platform.color,
                          size: 24,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        platform.name,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        platform.handle,
                        style: Theme.of(context)
                            .textTheme
                            .labelSmall
                            ?.copyWith(color: AppColors.textMuted),
                      ),
                    ],
                  ),
                ).animate().fadeIn(
                      duration: 350.ms,
                      delay: (80 * index).ms,
                    );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}

// ── Platform data ──────────────────────────────────────────────

class _SocialPlatform {
  const _SocialPlatform({
    required this.name,
    required this.handle,
    required this.icon,
    required this.color,
    required this.url,
  });
  final String name;
  final String handle;
  final IconData icon;
  final Color color;
  final String url;
}

const _platforms = [
  _SocialPlatform(
    name: 'Facebook',
    handle: '@IDHDiagnostics',
    icon: Icons.facebook,
    color: Color(0xFF1877F2),
    url: 'https://facebook.com/IDHDiagnostics',
  ),
  _SocialPlatform(
    name: 'Instagram',
    handle: '@idh_diagnostics',
    icon: Icons.camera_alt,
    color: Color(0xFFE4405F),
    url: 'https://instagram.com/idh_diagnostics',
  ),
  _SocialPlatform(
    name: 'LinkedIn',
    handle: 'IDH Diagnostics',
    icon: Icons.work,
    color: Color(0xFF0A66C2),
    url: 'https://linkedin.com/company/integrated-diagnostics-holdings',
  ),
  _SocialPlatform(
    name: 'X (Twitter)',
    handle: '@IDH_Diagnostics',
    icon: Icons.tag,
    color: Color(0xFF1DA1F2),
    url: 'https://x.com/IDH_Diagnostics',
  ),
  _SocialPlatform(
    name: 'YouTube',
    handle: 'IDH Diagnostics',
    icon: Icons.play_circle_filled,
    color: Color(0xFFFF0000),
    url: 'https://youtube.com/@IDHDiagnostics',
  ),
  _SocialPlatform(
    name: 'TikTok',
    handle: '@idh_diagnostics',
    icon: Icons.music_note,
    color: Color(0xFF000000),
    url: 'https://tiktok.com/@idh_diagnostics',
  ),
];
