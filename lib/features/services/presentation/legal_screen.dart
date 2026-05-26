// ═══════════════════════════════════════════════════════════════════
// FILE:     legal_screen.dart
// LAYER:    presentation
// PURPOSE:  Legal assistance screen with emergency hotlines and
//           legal advice info cards.
//
// PLAIN ENGLISH:
//   Shows an "Emergency Hotlines" hero card with 3 tappable phone
//   numbers (via url_launcher tel:), followed by legal advice info
//   cards covering common employee legal questions.
//
// WHO CREATES ME:
//   GoRouter at /services/legal.
//
// WHO USES ME:
//   Services hub's "Legal" tile navigates here.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/core/widgets/idh_card.dart';

/// Legal screen — emergency hotlines and legal advice cards.
class LegalScreen extends StatelessWidget {
  const LegalScreen({super.key});

  Future<void> _callNumber(BuildContext context, String number) async {
    final uri = Uri.parse('tel:$number');
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Could not dial $number')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'Legal'),
      body: ListView(
        padding: const EdgeInsets.only(bottom: AppSpacing.huge),
        children: [
          // ─── Emergency hotlines hero ──────────────────────────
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
                  const Icon(Icons.emergency,
                      color: AppColors.white, size: 36),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Emergency Hotlines',
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(color: AppColors.white),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Available 24/7 for urgent legal matters',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.white.withValues(alpha: 0.9),
                        ),
                  ),
                  const SizedBox(height: AppSpacing.xxl),

                  // Hotline numbers
                  ..._hotlines.map((hotline) => Padding(
                        padding:
                            const EdgeInsets.only(bottom: AppSpacing.md),
                        child: InkWell(
                          onTap: () =>
                              _callNumber(context, hotline.number),
                          borderRadius:
                              BorderRadius.circular(AppRadii.md),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppSpacing.lg,
                              vertical: AppSpacing.md,
                            ),
                            decoration: BoxDecoration(
                              color:
                                  AppColors.white.withValues(alpha: 0.15),
                              borderRadius:
                                  BorderRadius.circular(AppRadii.md),
                            ),
                            child: Row(
                              children: [
                                const Icon(Icons.phone,
                                    color: AppColors.white, size: 20),
                                const SizedBox(width: AppSpacing.md),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        hotline.label,
                                        style: Theme.of(context)
                                            .textTheme
                                            .titleMedium
                                            ?.copyWith(
                                                color: AppColors.white),
                                      ),
                                      Text(
                                        hotline.number,
                                        style: Theme.of(context)
                                            .textTheme
                                            .bodyMedium
                                            ?.copyWith(
                                              color: AppColors.white
                                                  .withValues(alpha: 0.8),
                                            ),
                                      ),
                                    ],
                                  ),
                                ),
                                const Icon(Icons.call,
                                    color: AppColors.white),
                              ],
                            ),
                          ),
                        ),
                      )),
                ],
              ),
            ),
          ).animate().fadeIn(duration: 350.ms).slideY(begin: 0.04, end: 0),

          // ─── Legal info cards ─────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: Text(
              'Legal Resources',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),

          ..._legalCards.asMap().entries.map((entry) {
            final card = entry.value;
            return Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.xs,
              ),
              child: IdhCard(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: card.color.withValues(alpha: 0.12),
                            borderRadius:
                                BorderRadius.circular(AppRadii.sm),
                          ),
                          child: Icon(card.icon,
                              color: card.color, size: 20),
                        ),
                        const SizedBox(width: AppSpacing.md),
                        Expanded(
                          child: Text(
                            card.title,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      card.description,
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

// ── Data ────────────────────────────────────────────────────────

class _Hotline {
  const _Hotline(this.label, this.number);
  final String label;
  final String number;
}

const _hotlines = [
  _Hotline('IDH Legal Department', '+20-2-2461-5000'),
  _Hotline('Employee Rights Helpline', '+20-2-2461-5001'),
  _Hotline('Compliance & Ethics Line', '+20-2-2461-5002'),
];

class _LegalCard {
  const _LegalCard({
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

const _legalCards = [
  _LegalCard(
    icon: Icons.description,
    title: 'Employment Contracts',
    description:
        'All employment contracts follow Egyptian Labor Law No. 12/2003. '
        'Your contract details are available in your HR file. For questions '
        'about terms, notice periods, or renewals, schedule a meeting with '
        'the legal team via the HRBP portal.',
    color: AppColors.info,
  ),
  _LegalCard(
    icon: Icons.security,
    title: 'Workplace Safety Rights',
    description:
        'IDH complies with all occupational health and safety regulations. '
        'If you believe your workplace is unsafe, report it through SpeakUp '
        'or contact the Safety Officer directly. All reports are investigated '
        'within 48 hours.',
    color: AppColors.success,
  ),
  _LegalCard(
    icon: Icons.gavel,
    title: 'Grievance Procedures',
    description:
        'Formal grievances can be filed through your HRBP or directly with '
        'the Legal department. The process follows a 3-step resolution: '
        'informal mediation (5 days), formal review (10 days), and appeal '
        'to the Grievance Committee (15 days).',
    color: AppColors.warning,
  ),
  _LegalCard(
    icon: Icons.privacy_tip,
    title: 'Data Privacy',
    description:
        'IDH protects employee personal data in accordance with Egyptian '
        'data protection regulations. Your medical records, financial '
        'information, and personal details are encrypted and accessible '
        'only to authorized HR personnel. Request a data access report '
        'through the legal portal.',
    color: AppColors.brandCrimson,
  ),
  _LegalCard(
    icon: Icons.medical_services,
    title: 'Medical Leave & Insurance',
    description:
        'You are entitled to up to 90 days of paid medical leave per year '
        'with a valid medical certificate. Insurance claims are processed '
        'within 14 business days. For disputes, contact the Benefits team '
        'or submit a legal inquiry through this portal.',
    color: AppColors.brandRose,
  ),
];
