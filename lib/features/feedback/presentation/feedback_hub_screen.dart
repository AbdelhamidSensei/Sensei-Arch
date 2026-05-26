// ═══════════════════════════════════════════════════════════════════
// FILE:     feedback_hub_screen.dart
// LAYER:    presentation
// PURPOSE:  Hub screen for the Feedback & Interaction module.
//
// PLAIN ENGLISH:
//   Navigation hub for feedback features. Shows module tiles linking
//   to surveys, mood history, wellbeing, personality test, and
//   SpeakUp. Each tile routes to its respective screen.
//
// WHO CREATES ME:
//   GoRouter at /feedback.
//
// WHO USES ME:
//   Dashboard's "Feedback & Interaction" tile navigates here.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/core/widgets/module_tile.dart';

/// The Feedback & Interaction hub screen.
class FeedbackHubScreen extends StatelessWidget {
  const FeedbackHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'Feedback & Interaction'),
      body: ListView(
        padding: const EdgeInsets.only(bottom: AppSpacing.huge),
        children: [
          // ─── Hero card ────────────────────────────────────────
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
                  const Icon(Icons.forum, color: AppColors.white, size: 40),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Your voice shapes IDH',
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(color: AppColors.white),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Share feedback, track your mood, explore wellbeing '
                    'resources, and speak up about what matters to you.',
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
                  icon: Icons.poll,
                  title: 'Surveys',
                  accentColor: AppColors.brandCrimson,
                  onTap: () => context.push('/feedback/surveys'),
                ),
                ModuleTile(
                  icon: Icons.mood,
                  title: 'Mood History',
                  accentColor: AppColors.brandRose,
                  onTap: () => context.push('/feedback/mood-history'),
                ),
                ModuleTile(
                  icon: Icons.spa,
                  title: 'Wellbeing',
                  accentColor: AppColors.success,
                  onTap: () => context.push('/feedback/wellbeing'),
                ),
                ModuleTile(
                  icon: Icons.psychology,
                  title: 'Personality Test',
                  accentColor: AppColors.info,
                  onTap: () => context.push('/feedback/personality-test'),
                ),
                ModuleTile(
                  icon: Icons.shield,
                  title: 'SpeakUp',
                  accentColor: AppColors.warning,
                  onTap: () => context.push('/feedback/speakup'),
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
