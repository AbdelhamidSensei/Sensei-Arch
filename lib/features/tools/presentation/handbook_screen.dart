// ═══════════════════════════════════════════════════════════════════
// FILE:     handbook_screen.dart
// LAYER:    presentation
// PURPOSE:  Employee handbook with 8 collapsible sections containing
//           hardcoded content.
//
// PLAIN ENGLISH:
//   Shows 8 ExpansionTile sections covering the employee handbook:
//   Welcome, Culture, Code of Conduct, Benefits, Leave Policy, IT
//   Security, Health & Safety, Contact Directory. Each expands to
//   2-3 paragraphs of realistic IDH-flavored content.
//
// WHO CREATES ME:
//   GoRouter at /tools/handbook.
//
// WHO USES ME:
//   Tools hub's "Handbook" tile navigates here.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/core/widgets/idh_card.dart';

/// Handbook screen — 8 collapsible sections of employee handbook.
class HandbookScreen extends StatelessWidget {
  const HandbookScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'Employee Handbook'),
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
                  const Icon(Icons.menu_book,
                      color: AppColors.white, size: 36),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'IDH Employee Handbook',
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(color: AppColors.white),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Your complete guide to working at IDH. Updated January 2026.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.white.withValues(alpha: 0.9),
                        ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ).animate().fadeIn(duration: 350.ms).slideY(begin: 0.04, end: 0),

          // ─── Sections ─────────────────────────────────────────
          ..._sections.asMap().entries.map((entry) {
            final section = entry.value;
            return Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.xs,
              ),
              child: IdhCard(
                padding: EdgeInsets.zero,
                child: ExpansionTile(
                  tilePadding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.lg,
                    vertical: AppSpacing.xs,
                  ),
                  childrenPadding: const EdgeInsets.only(
                    left: AppSpacing.lg,
                    right: AppSpacing.lg,
                    bottom: AppSpacing.lg,
                  ),
                  leading: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: section.color.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(AppRadii.sm),
                    ),
                    child: Icon(section.icon,
                        color: section.color, size: 20),
                  ),
                  title: Text(
                    section.title,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  children: section.paragraphs
                      .map((p) => Padding(
                            padding: const EdgeInsets.only(
                                bottom: AppSpacing.md),
                            child: Text(
                              p,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color: AppColors.textSecondary,
                                    height: 1.6,
                                  ),
                            ),
                          ))
                      .toList(),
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

// ── Handbook sections data ──────────────────────────────────────

class _HandbookSection {
  const _HandbookSection({
    required this.icon,
    required this.title,
    required this.color,
    required this.paragraphs,
  });
  final IconData icon;
  final String title;
  final Color color;
  final List<String> paragraphs;
}

const _sections = [
  _HandbookSection(
    icon: Icons.waving_hand,
    title: 'Welcome to IDH',
    color: AppColors.brandCrimson,
    paragraphs: [
      'Welcome to Integrated Diagnostics Holdings (IDH), the largest private-sector diagnostics company in the Middle East and Africa. With over 5,000 employees across 87 branches in Egypt, you are joining a team that touches millions of lives every year.',
      'This handbook is your guide to policies, benefits, culture, and expectations at IDH. Please read it carefully and keep it accessible. If you have questions, your HRBP or direct manager is always available to help.',
      'We are glad to have you on the team. Your contributions matter, and we are committed to helping you thrive.',
    ],
  ),
  _HandbookSection(
    icon: Icons.diversity_3,
    title: 'Our Culture',
    color: AppColors.brandRose,
    paragraphs: [
      'IDH culture is built on five core values: We Care, Integrity, Excellence, Teamwork, and Innovation. These are not just words on a wall — they guide every decision, every patient interaction, and every team collaboration.',
      'We celebrate diversity and believe that different perspectives make us stronger. Our workforce spans doctors, lab technicians, IT professionals, customer service representatives, and administrative staff — all united by a common mission: improving healthcare outcomes through accurate diagnostics.',
    ],
  ),
  _HandbookSection(
    icon: Icons.rule,
    title: 'Code of Conduct',
    color: AppColors.info,
    paragraphs: [
      'Every IDH employee is expected to act with integrity, respect colleagues and patients, and comply with all applicable laws and internal policies. Discrimination, harassment, and retaliation are strictly prohibited and will result in disciplinary action up to and including termination.',
      'Confidentiality is paramount. Patient data, financial information, and proprietary processes must never be shared outside authorized channels. All employees sign a Non-Disclosure Agreement upon joining.',
      'If you witness a violation of this code, report it through the SpeakUp channel or directly to the Compliance team. All reports are investigated confidentially.',
    ],
  ),
  _HandbookSection(
    icon: Icons.card_giftcard,
    title: 'Benefits Overview',
    color: AppColors.success,
    paragraphs: [
      'IDH offers a comprehensive benefits package including health, dental, and vision insurance for you and your dependents. Additional benefits include meal allowance, transport subsidy, education reimbursement, and gym discounts.',
      'Performance bonuses are paid quarterly based on individual and company performance. 92% of eligible employees earned their bonus last quarter. Full details are available in the Benefits section of this app.',
    ],
  ),
  _HandbookSection(
    icon: Icons.event_available,
    title: 'Leave Policy',
    color: AppColors.warning,
    paragraphs: [
      'Annual Leave: 21 working days per year for employees with less than 10 years of service; 30 days for those with 10+ years. Leave must be requested at least 7 days in advance through the HR portal.',
      'Sick Leave: Up to 90 days per year with a valid medical certificate. The first 30 days are at full pay, days 31-60 at 85%, and days 61-90 at 75%.',
      'Parental Leave: 120 days of maternity leave (full pay) and 7 days of paternity leave. Adoption leave follows the same policy. Flexible return-to-work arrangements are available upon request.',
    ],
  ),
  _HandbookSection(
    icon: Icons.security,
    title: 'IT Security',
    color: AppColors.brandWine,
    paragraphs: [
      'Protecting patient data and company systems is everyone\'s responsibility. Use strong passwords (12+ characters, mixed case, numbers, and symbols) and enable two-factor authentication on all work accounts.',
      'Never share your credentials, install unapproved software, or connect personal USB drives to company equipment. Report suspicious emails to security@idh.com.eg immediately. Phishing attempts are the number one security threat — when in doubt, do not click.',
    ],
  ),
  _HandbookSection(
    icon: Icons.local_hospital,
    title: 'Health & Safety',
    color: AppColors.brandCrimson,
    paragraphs: [
      'IDH complies with all Egyptian occupational health and safety regulations. Every branch has a designated Safety Officer, fire extinguishers, first aid kits, and emergency evacuation plans posted at each exit.',
      'Lab staff must wear appropriate PPE at all times. Biosafety protocols are reviewed quarterly. Report any workplace injury immediately to your supervisor and the Safety Officer — even minor incidents must be documented.',
      'Mental health is equally important. Our Employee Assistance Program (EAP) offers 8 free confidential counseling sessions per year. Book through HR or the Wellbeing section of this app.',
    ],
  ),
  _HandbookSection(
    icon: Icons.contacts,
    title: 'Contact Directory',
    color: AppColors.gold,
    paragraphs: [
      'HR General Inquiries: hr@idh.com.eg | Extension 2000. HRBP Team: See the HRBP section in Tools. IT Helpdesk: it-support@idh.com.eg | Extension 5555. Legal: legal@idh.com.eg | Extension 3000.',
      'For urgent after-hours issues, call the 24/7 Operations Center at +20-2-2461-5000. For workplace emergencies (fire, medical, security), call 122 (national emergency) first, then the Operations Center.',
    ],
  ),
];
