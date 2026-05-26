// ═══════════════════════════════════════════════════════════════════
// FILE:     tools_hub_screen.dart
// LAYER:    presentation
// PURPOSE:  Hub screen for the Tools & Directories module.
//
// PLAIN ENGLISH:
//   Navigation hub for tools. Shows 6 module tiles linking to
//   employee directory, learning, handbook, policies, referrals,
//   and HRBP contacts.
//
// WHO CREATES ME:
//   GoRouter at /tools.
//
// WHO USES ME:
//   Dashboard's "Tools & Directories" tile navigates here.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/core/widgets/module_tile.dart';

/// The Tools & Directories hub screen.
class ToolsHubScreen extends StatelessWidget {
  const ToolsHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'Tools & Directories'),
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
                  const Icon(Icons.folder_special,
                      color: AppColors.white, size: 40),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Everything you need',
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(color: AppColors.white),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Find colleagues, access learning resources, browse '
                    'policies, refer candidates, and connect with your HRBP.',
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
                  icon: Icons.people,
                  title: 'Directory',
                  accentColor: AppColors.brandCrimson,
                  onTap: () => context.push('/tools/directory'),
                ),
                ModuleTile(
                  icon: Icons.school,
                  title: 'Learning',
                  accentColor: AppColors.info,
                  onTap: () => context.push('/tools/learning'),
                ),
                ModuleTile(
                  icon: Icons.menu_book,
                  title: 'Handbook',
                  accentColor: AppColors.success,
                  onTap: () => context.push('/tools/handbook'),
                ),
                ModuleTile(
                  icon: Icons.policy,
                  title: 'Policies',
                  accentColor: AppColors.warning,
                  onTap: () => context.push('/tools/policies'),
                ),
                ModuleTile(
                  icon: Icons.person_add,
                  title: 'Referrals',
                  accentColor: AppColors.brandRose,
                  onTap: () => context.push('/tools/referrals'),
                ),
                ModuleTile(
                  icon: Icons.headset_mic,
                  title: 'HRBP',
                  accentColor: AppColors.brandWine,
                  onTap: () => context.push('/tools/hrbp'),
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
