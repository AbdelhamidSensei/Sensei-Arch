// ═══════════════════════════════════════════════════════════════════
// FILE:     benefits_screen.dart
// LAYER:    presentation
// PURPOSE:  Employee benefits overview — hero card with download
//           button and grouped benefits list.
//
// PLAIN ENGLISH:
//   Shows a hero IdhCard with a "Download PDF" button (SnackBar),
//   followed by 8 benefit category cards: Health Insurance, Dental,
//   Vision, Meal Allowance, Transport, Education, Gym, Bonus. Each
//   is an IdhCard with icon, name, and description.
//
// WHO CREATES ME:
//   GoRouter at /services/benefits.
//
// WHO USES ME:
//   Services hub's "Benefits" tile navigates here.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/core/widgets/idh_button.dart';
import 'package:sensei/core/widgets/idh_card.dart';

/// Benefits screen — employee benefits overview with grouped list.
class BenefitsScreen extends StatelessWidget {
  const BenefitsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'Benefits'),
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
                  const Icon(Icons.card_giftcard,
                      color: AppColors.white, size: 40),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Your IDH Benefits',
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(color: AppColors.white),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'IDH offers a comprehensive benefits package to support '
                    'your health, growth, and financial wellbeing. Below is '
                    'a summary of what you are entitled to.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.white.withValues(alpha: 0.9),
                        ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  IdhButton.secondary(
                    label: 'Download Full PDF',
                    icon: Icons.download,
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content:
                              Text('Downloading benefits handbook...'),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ).animate().fadeIn(duration: 350.ms).slideY(begin: 0.04, end: 0),

          // ─── Benefits list ────────────────────────────────────
          ..._benefits.asMap().entries.map((entry) {
            final benefit = entry.value;
            return Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.xs,
              ),
              child: IdhCard(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: benefit.color.withValues(alpha: 0.12),
                        borderRadius:
                            BorderRadius.circular(AppRadii.md),
                      ),
                      child: Icon(benefit.icon,
                          color: benefit.color, size: 24),
                    ),
                    const SizedBox(width: AppSpacing.lg),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            benefit.title,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium,
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            benefit.description,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                  color: AppColors.textSecondary,
                                  height: 1.5,
                                ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ).animate().fadeIn(
                  duration: 350.ms,
                  delay: (60 * entry.key).ms,
                );
          }),
        ],
      ),
    );
  }
}

// ── Benefits data ───────────────────────────────────────────────

class _Benefit {
  const _Benefit({
    required this.icon,
    required this.title,
    required this.description,
    required this.color,
  });
  final IconData icon;
  final String title;
  final String description;
  final Color color;
}

const _benefits = [
  _Benefit(
    icon: Icons.health_and_safety,
    title: 'Health Insurance',
    description:
        'Comprehensive medical coverage for you and up to 4 dependents. '
        'Covers outpatient visits, hospitalization, lab tests, and '
        'prescription medications with a network of 200+ providers. '
        'Annual limit: EGP 500,000.',
    color: AppColors.brandCrimson,
  ),
  _Benefit(
    icon: Icons.mood,
    title: 'Dental Coverage',
    description:
        'Annual dental plan covering cleanings (2x/year), fillings, '
        'and root canals. Orthodontic coverage available after 2 years '
        'of service. Annual limit: EGP 15,000.',
    color: AppColors.info,
  ),
  _Benefit(
    icon: Icons.visibility,
    title: 'Vision Care',
    description:
        'Annual eye exam plus EGP 3,000 allowance for glasses or '
        'contact lenses. Eligible after 6 months of employment. '
        'LASIK subsidy available for employees with 3+ years tenure.',
    color: AppColors.success,
  ),
  _Benefit(
    icon: Icons.restaurant,
    title: 'Meal Allowance',
    description:
        'Monthly meal allowance of EGP 1,500 loaded to your IDH '
        'benefits card. Valid at the HQ cafeteria and 50+ partner '
        'restaurants near branch locations. Unused balance rolls over '
        'for 3 months.',
    color: AppColors.warning,
  ),
  _Benefit(
    icon: Icons.directions_bus,
    title: 'Transport',
    description:
        'Company shuttle service for HQ employees. Branch staff receive '
        'a monthly transport allowance of EGP 800. Parking is provided '
        'free at all IDH locations.',
    color: AppColors.brandWine,
  ),
  _Benefit(
    icon: Icons.school,
    title: 'Education',
    description:
        'Annual tuition reimbursement of up to EGP 25,000 for '
        'work-related courses, certifications, and graduate degrees. '
        'Approved programs include clinical specializations, MBA, '
        'and technical certifications.',
    color: AppColors.gold,
  ),
  _Benefit(
    icon: Icons.fitness_center,
    title: 'Gym Membership',
    description:
        '15% discount on Gold\'s Gym memberships. HQ wellness room '
        'is available 6 AM - 8 PM with cardio equipment, weights, '
        'and yoga mats. Monthly wellness challenges with prizes.',
    color: AppColors.brandRose,
  ),
  _Benefit(
    icon: Icons.paid,
    title: 'Performance Bonus',
    description:
        'Quarterly performance bonus of up to 15% of base salary. '
        '92% of eligible employees earned the bonus last quarter. '
        'Annual profit-sharing distribution in December based on '
        'company performance.',
    color: AppColors.success,
  ),
];
