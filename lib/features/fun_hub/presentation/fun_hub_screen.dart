// ═══════════════════════════════════════════════════════════════════
// FILE:     fun_hub_screen.dart
// LAYER:    presentation
// PURPOSE:  Hub screen for the IDH Fun Hub module — games and
//           challenges that earn points.
//
// PLAIN ENGLISH:
//   Navigation hub for fun/gamification features. Shows 4 module
//   tiles (Culture Quest, Trivia, Daily Boost, Mindful Minute) and
//   a "View Leaderboard" button at the bottom.
//
// WHO CREATES ME:
//   GoRouter at /fun-hub.
//
// WHO USES ME:
//   Dashboard's "IDH Fun Hub" tile navigates here.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/core/widgets/idh_button.dart';
import 'package:sensei/core/widgets/module_tile.dart';

/// The IDH Fun Hub screen — games and challenges hub.
class FunHubScreen extends StatelessWidget {
  const FunHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'IDH Fun Hub'),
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
                  const Icon(Icons.sports_esports,
                      color: AppColors.white, size: 40),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Learn, play, earn!',
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(color: AppColors.white),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Challenge yourself with quizzes, build healthy habits, '
                    'and climb the leaderboard. Every action earns points!',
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
                  icon: Icons.castle,
                  title: 'Culture Quest',
                  accentColor: AppColors.brandCrimson,
                  onTap: () => context.push('/fun-hub/culture-quest'),
                ),
                ModuleTile(
                  icon: Icons.quiz,
                  title: 'Trivia',
                  accentColor: AppColors.info,
                  onTap: () => context.push('/fun-hub/trivia'),
                ),
                ModuleTile(
                  icon: Icons.bolt,
                  title: 'Daily Boost',
                  accentColor: AppColors.warning,
                  onTap: () => context.push('/fun-hub/daily-boost'),
                ),
                ModuleTile(
                  icon: Icons.self_improvement,
                  title: 'Mindful Minute',
                  accentColor: AppColors.success,
                  onTap: () => context.push('/fun-hub/mindful-minute'),
                ),
              ]
                  .animate(interval: 60.ms)
                  .fadeIn(duration: 350.ms)
                  .slideY(begin: 0.04, end: 0),
            ),
          ),

          const SizedBox(height: AppSpacing.xxxl),

          // ─── Leaderboard CTA ──────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: IdhButton.primary(
              label: 'View Leaderboard',
              icon: Icons.leaderboard,
              isExpanded: true,
              onPressed: () => context.push('/leaderboard'),
            ),
          ),
        ],
      ),
    );
  }
}
