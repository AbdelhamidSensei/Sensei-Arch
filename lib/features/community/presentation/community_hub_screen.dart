// ═══════════════════════════════════════════════════════════════════
// FILE:     community_hub_screen.dart
// LAYER:    presentation
// PURPOSE:  Hub screen for the IDH Community module — links to all
//           community sub-features via ModuleTiles.
//
// PLAIN ENGLISH:
//   The navigation hub for Community. Shows a hero card describing
//   the section and 7 module tiles linking to newsletters, events,
//   recognition, branches, management voice, social media, and
//   core values.
//
// WHO CREATES ME:
//   GoRouter at /community.
//
// WHO USES ME:
//   Dashboard's "IDH Community" tile navigates here.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/core/widgets/module_tile.dart';

/// The Community hub screen — navigation grid for all community features.
class CommunityHubScreen extends StatelessWidget {
  const CommunityHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'IDH Community'),
      body: ListView(
        padding: const EdgeInsets.only(bottom: AppSpacing.huge),
        children: [
          // ─── Hero card ────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Container(
              decoration: BoxDecoration(
                gradient: AppColors.brandGradient,
                borderRadius: BorderRadius.circular(AppRadii.card),
              ),
              padding: const EdgeInsets.all(AppSpacing.xxl),
              child: Column(
                children: [
                  const Icon(Icons.groups, color: AppColors.white, size: 40),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Stay connected with IDH',
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(color: AppColors.white),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Read the latest news, celebrate top performers, '
                    'discover branches, and engage with your colleagues '
                    'across 87 locations nationwide.',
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

          // ─── Module tiles ─────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: AppSpacing.md,
              crossAxisSpacing: AppSpacing.md,
              childAspectRatio: 1.15,
              children: [
                ModuleTile(
                  icon: Icons.article,
                  title: 'Newsletters',
                  accentColor: AppColors.brandCrimson,
                  onTap: () => context.push('/community/newsletters'),
                ),
                ModuleTile(
                  icon: Icons.event,
                  title: 'Events',
                  accentColor: AppColors.info,
                  onTap: () => context.push('/community/events'),
                ),
                ModuleTile(
                  icon: Icons.emoji_events,
                  title: 'Recognition',
                  accentColor: AppColors.gold,
                  onTap: () => context.push('/community/recognition'),
                ),
                ModuleTile(
                  icon: Icons.business,
                  title: 'Branches',
                  accentColor: AppColors.success,
                  onTap: () => context.push('/community/branches'),
                ),
                ModuleTile(
                  icon: Icons.record_voice_over,
                  title: 'Management Voice',
                  accentColor: AppColors.brandRose,
                  onTap: () => context.push('/community/management-voice'),
                ),
                ModuleTile(
                  icon: Icons.share,
                  title: 'Social Media',
                  accentColor: AppColors.warning,
                  onTap: () => context.push('/community/social-media'),
                ),
                ModuleTile(
                  icon: Icons.favorite,
                  title: 'Core Values',
                  accentColor: AppColors.brandWine,
                  onTap: () => context.push('/community/core-values'),
                ),
              ]
                  .animate(interval: 60.ms)
                  .fadeIn(duration: 350.ms)
                  .slideY(begin: 0.04, end: 0),
            ),
          ),
        ],
      ),
    );
  }
}
