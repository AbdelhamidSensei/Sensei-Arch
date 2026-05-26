// ═══════════════════════════════════════════════════════════════════
// FILE:     it_support_screen.dart
// LAYER:    presentation
// PURPOSE:  IT Support screen with intro card, ticket button, and
//           FAQ section using ExpansionTiles.
//
// PLAIN ENGLISH:
//   Shows an intro card explaining how to get IT help, a primary
//   button to "open a Freshworks ticket" (SnackBar for now), and
//   8 FAQ items as ExpansionTiles covering common IT questions.
//
// WHO CREATES ME:
//   GoRouter at /services/it.
//
// WHO USES ME:
//   Services hub's "IT Support" tile navigates here.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/core/widgets/idh_button.dart';
import 'package:sensei/core/widgets/idh_card.dart';

/// IT Support screen — intro, ticket CTA, and FAQ.
class ItSupportScreen extends StatelessWidget {
  const ItSupportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'IT Support'),
      body: ListView(
        padding: const EdgeInsets.only(bottom: AppSpacing.huge),
        children: [
          // ─── Intro card ───────────────────────────────────────
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: IdhCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: AppColors.info.withValues(alpha: 0.12),
                          borderRadius:
                              BorderRadius.circular(AppRadii.md),
                        ),
                        child: const Icon(Icons.computer,
                            color: AppColors.info, size: 24),
                      ),
                      const SizedBox(width: AppSpacing.lg),
                      Expanded(
                        child: Text(
                          'Need tech help?',
                          style:
                              Theme.of(context).textTheme.titleLarge,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Our IT team is available 7 days a week from 8 AM to '
                    '10 PM. For urgent issues outside these hours, call the '
                    'emergency IT hotline at ext. 5555. Average response '
                    'time: under 30 minutes.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textSecondary,
                          height: 1.5,
                        ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  IdhButton.primary(
                    label: 'Open IT Ticket',
                    icon: Icons.confirmation_number,
                    isExpanded: true,
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Opening Freshworks...'),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ).animate().fadeIn(duration: 350.ms).slideY(begin: 0.04, end: 0),

          // ─── Contact info ─────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: IdhCard(
              child: Row(
                children: [
                  const Icon(Icons.phone, color: AppColors.brandCrimson),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('IT Helpdesk',
                            style: Theme.of(context).textTheme.titleMedium),
                        Text('Extension 5555 | it-support@idh.com.eg',
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(color: AppColors.textSecondary)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: AppSpacing.xxl),

          // ─── FAQ ──────────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: Text(
              'Frequently Asked Questions',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          const SizedBox(height: AppSpacing.sm),

          ..._faqs.asMap().entries.map((entry) {
            final faq = entry.value;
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
                  ),
                  childrenPadding: const EdgeInsets.only(
                    left: AppSpacing.lg,
                    right: AppSpacing.lg,
                    bottom: AppSpacing.lg,
                  ),
                  title: Text(
                    faq.question,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  children: [
                    Text(
                      faq.answer,
                      style:
                          Theme.of(context).textTheme.bodyMedium?.copyWith(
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

// ── FAQ data ────────────────────────────────────────────────────

class _Faq {
  const _Faq(this.question, this.answer);
  final String question;
  final String answer;
}

const _faqs = [
  _Faq(
    'How do I reset my password?',
    'Go to the IDH login page and click "Forgot Password". Enter your '
        'employee email (firstname.lastname@idh.com.eg) and follow the '
        'instructions. If you do not receive the email within 5 minutes, '
        'check your spam folder or call ext. 5555.',
  ),
  _Faq(
    'My laptop is running slow — what should I do?',
    'First, restart your laptop (a full shutdown, not just close the lid). '
        'If still slow, clear your browser cache and close unnecessary tabs. '
        'If the issue persists, open an IT ticket and we will run remote '
        'diagnostics within 30 minutes.',
  ),
  _Faq(
    'How do I connect to the VPN?',
    'Download the FortiClient app from the Software Center on your laptop. '
        'Use your IDH credentials to log in. If you are at a branch, the VPN '
        'connects automatically. For home use, select "IDH-Remote" from the '
        'server list. Contact IT if you get a certificate error.',
  ),
  _Faq(
    'Can I install software on my work laptop?',
    'All approved software is available in the Software Center. If you '
        'need a tool that is not listed, submit a request through the IT '
        'portal and it will be reviewed within 48 hours. Installing '
        'unapproved software is against IDH policy.',
  ),
  _Faq(
    'How do I set up email on my phone?',
    'Go to your phone settings, add an Exchange account, and enter your '
        'IDH email address. The server is mail.idh.com.eg. Enable two-factor '
        'authentication when prompted. Detailed guides for iOS and Android '
        'are available in the IT Knowledge Base.',
  ),
  _Faq(
    'My printer is not working — who do I contact?',
    'Check that the printer is powered on and has paper. If the issue '
        'is a paper jam, follow the diagram on the printer cover. For '
        'driver or connectivity issues, submit a ticket and specify your '
        'branch and printer location. Average resolution: 2 hours.',
  ),
  _Faq(
    'How do I request a new monitor or keyboard?',
    'Submit a hardware request through the IT portal under "Equipment". '
        'Include your branch, desk location, and reason for the request. '
        'Approvals typically take 3–5 business days. Emergency replacements '
        '(broken screen, etc.) are prioritized same-day.',
  ),
  _Faq(
    'What do I do if I suspect a phishing email?',
    'Do NOT click any links or download attachments. Forward the email '
        'to security@idh.com.eg with the subject line "Suspected Phishing". '
        'The security team will investigate within 1 hour. If you already '
        'clicked a link, disconnect from the network immediately and call '
        'ext. 5555.',
  ),
];
