// ═══════════════════════════════════════════════════════════════════
// FILE:     services_hub_screen.dart
// LAYER:    presentation
// PURPOSE:  Hub screen for the Services & Assistance module.
//
// PLAIN ENGLISH:
//   Navigation hub for employee services. Shows 4 module tiles
//   linking to IT support, legal, medical partners, and benefits.
//
// WHO CREATES ME:
//   GoRouter at /services.
//
// WHO USES ME:
//   Dashboard's "Services & Assistance" tile navigates here.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/core/widgets/module_tile.dart';

/// The Services & Assistance hub screen.
class ServicesHubScreen extends StatelessWidget {
  const ServicesHubScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'Services & Assistance'),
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
                  const Icon(Icons.support_agent,
                      color: AppColors.white, size: 40),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'We are here to help',
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(color: AppColors.white),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Access IT support, legal resources, medical partner '
                    'networks, and employee benefits all in one place.',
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
                  icon: Icons.computer,
                  title: 'IT Support',
                  accentColor: AppColors.info,
                  onTap: () => context.push('/services/it'),
                ),
                ModuleTile(
                  icon: Icons.gavel,
                  title: 'Legal',
                  accentColor: AppColors.warning,
                  onTap: () => context.push('/services/legal'),
                ),
                ModuleTile(
                  icon: Icons.local_hospital,
                  title: 'Medical Partners',
                  accentColor: AppColors.brandCrimson,
                  onTap: () => context.push('/services/medical'),
                ),
                ModuleTile(
                  icon: Icons.card_giftcard,
                  title: 'Benefits',
                  accentColor: AppColors.success,
                  onTap: () => context.push('/services/benefits'),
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
