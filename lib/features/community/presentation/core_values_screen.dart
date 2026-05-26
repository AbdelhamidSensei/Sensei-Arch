// ═══════════════════════════════════════════════════════════════════
// FILE:     core_values_screen.dart
// LAYER:    presentation
// PURPOSE:  IDH core values showcase with expandable descriptions
//           and a values quiz that awards gamification points.
//
// PLAIN ENGLISH:
//   Shows 5 core values (We Care, Integrity, Excellence, Teamwork,
//   Innovation) as IdhCards with icon, name, and 2-paragraph
//   description. A "Take the Values Quiz" button at the bottom
//   opens an inline QuizRunner for +30 pts.
//
// WHO CREATES ME:
//   GoRouter at /community/core-values.
//
// WHO USES ME:
//   Community hub's "Core Values" tile navigates here.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/core/widgets/idh_button.dart';
import 'package:sensei/core/widgets/idh_card.dart';
import 'package:sensei/core/widgets/quiz_runner.dart';
import 'package:sensei/features/gamification/di/gamification_providers.dart';

/// Core Values screen — IDH values with descriptions and quiz.
class CoreValuesScreen extends ConsumerWidget {
  const CoreValuesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'Our Core Values'),
      body: ListView(
        padding: const EdgeInsets.only(bottom: AppSpacing.huge),
        children: [
          // ─── Hero section ─────────────────────────────────────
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
                  const Icon(Icons.favorite,
                      color: AppColors.white, size: 36),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'What we stand for',
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(color: AppColors.white),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Our five core values define who we are and guide every '
                    'decision we make across 87 branches and 5,000 employees.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.white.withValues(alpha: 0.9),
                        ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ).animate().fadeIn(duration: 350.ms).slideY(begin: 0.04, end: 0),

          // ─── Value cards ──────────────────────────────────────
          ..._values.asMap().entries.map((entry) {
            final index = entry.key;
            final value = entry.value;
            return Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.sm,
              ),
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
                            color: value.color.withValues(alpha: 0.12),
                            borderRadius:
                                BorderRadius.circular(AppRadii.md),
                          ),
                          child: Icon(value.icon,
                              color: value.color, size: 24),
                        ),
                        const SizedBox(width: AppSpacing.lg),
                        Text(
                          value.title,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                      ],
                    ),
                    const SizedBox(height: AppSpacing.lg),
                    Text(
                      value.paragraph1,
                      style: Theme.of(context)
                          .textTheme
                          .bodyMedium
                          ?.copyWith(
                            color: AppColors.textSecondary,
                            height: 1.5,
                          ),
                    ),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      value.paragraph2,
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
                  delay: (60 * index).ms,
                );
          }),

          const SizedBox(height: AppSpacing.xxl),

          // ─── Quiz CTA ─────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: IdhButton.primary(
              label: 'Take the Values Quiz (+30 pts)',
              icon: Icons.quiz,
              isExpanded: true,
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => _CoreValuesQuizPage(ref: ref),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

// ── Quiz page (pushed as MaterialPageRoute) ────────────────────

class _CoreValuesQuizPage extends StatelessWidget {
  const _CoreValuesQuizPage({required this.ref});
  final WidgetRef ref;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'Core Values Quiz'),
      body: QuizRunner(
        title: 'Core Values Quiz',
        rewardPoints: 30,
        questions: const [
          QuizQuestion(
            prompt: 'Which core value emphasizes putting patients and '
                'colleagues first in every decision?',
            options: ['Innovation', 'We Care', 'Excellence', 'Teamwork'],
            correctIndex: 1,
          ),
          QuizQuestion(
            prompt: 'What does Integrity mean at IDH?',
            options: [
              'Always meeting deadlines',
              'Being transparent, honest, and ethical in all actions',
              'Using the latest technology',
              'Working overtime when needed',
            ],
            correctIndex: 1,
          ),
          QuizQuestion(
            prompt: 'Excellence at IDH is best described as:',
            options: [
              'Having the most employees',
              'Accepting good enough results',
              'Continuously raising the bar for quality and accuracy',
              'Finishing tasks quickly',
            ],
            correctIndex: 2,
          ),
          QuizQuestion(
            prompt: 'How does IDH define Teamwork?',
            options: [
              'Working alone to avoid conflict',
              'Collaborating across branches and departments toward shared goals',
              'Competing with colleagues for recognition',
              'Only helping your direct team',
            ],
            correctIndex: 1,
          ),
          QuizQuestion(
            prompt: 'Innovation at IDH means:',
            options: [
              'Replacing all staff with robots',
              'Embracing new ideas and technology to improve patient outcomes',
              'Copying competitor strategies',
              'Avoiding change to maintain stability',
            ],
            correctIndex: 1,
          ),
        ],
        onComplete: () {
          ref
              .read(gamificationRepositoryProvider)
              .addPoints(30, reason: 'core_values_quiz');
        },
      ),
    );
  }
}

// ── Core values data ────────────────────────────────────────────

class _CoreValue {
  const _CoreValue({
    required this.icon,
    required this.title,
    required this.color,
    required this.paragraph1,
    required this.paragraph2,
  });
  final IconData icon;
  final String title;
  final Color color;
  final String paragraph1;
  final String paragraph2;
}

const _values = [
  _CoreValue(
    icon: Icons.volunteer_activism,
    title: 'We Care',
    color: AppColors.brandCrimson,
    paragraph1:
        'At IDH, caring is not just a sentiment — it is an action. We care '
        'about every patient who walks through our doors, every colleague '
        'who shows up to make a difference, and every community we serve '
        'across Egypt. Our commitment to compassion drives us to go beyond '
        'the standard and deliver diagnostics with empathy.',
    paragraph2:
        'We Care means checking in on a colleague having a tough day, '
        'explaining a test result patiently to an anxious patient, and '
        'volunteering for community health drives. It is the foundation '
        'upon which all other values rest.',
  ),
  _CoreValue(
    icon: Icons.handshake,
    title: 'Integrity',
    color: AppColors.info,
    paragraph1:
        'Integrity is the backbone of healthcare. When a patient trusts us '
        'with their sample, they trust us with their health. We honor that '
        'trust by being transparent, honest, and ethical in every action — '
        'from calibrating equipment to reporting results to handling '
        'sensitive data.',
    paragraph2:
        'Integrity also means owning our mistakes. When something goes '
        'wrong, we report it immediately, learn from it, and fix the root '
        'cause. There is no place for shortcuts when lives are at stake. '
        'Our accreditation record speaks for itself: 100% compliance in '
        'the last 3 external audits.',
  ),
  _CoreValue(
    icon: Icons.star,
    title: 'Excellence',
    color: AppColors.gold,
    paragraph1:
        'Good enough is never enough at IDH. We continuously raise the '
        'bar — faster turnaround times, higher accuracy rates, better '
        'patient experiences. Our investment in state-of-the-art equipment '
        'and continuous training ensures that every result we deliver '
        'meets international quality standards.',
    paragraph2:
        'Excellence is a daily practice, not a destination. It shows in '
        'the lab technician who double-checks a result at 2 AM, the '
        'receptionist who greets every patient by name, and the IT team '
        'that keeps systems running at 99.9% uptime. We celebrate '
        'excellence through our monthly recognition program.',
  ),
  _CoreValue(
    icon: Icons.groups,
    title: 'Teamwork',
    color: AppColors.success,
    paragraph1:
        'No single person delivers a diagnostic result. It takes '
        'receptionists, phlebotomists, lab technicians, pathologists, IT, '
        'logistics, and support staff working in concert. At IDH, we '
        'break down silos and collaborate across 87 branches and 12 '
        'departments to deliver the best outcomes.',
    paragraph2:
        'Teamwork means helping a colleague at a neighboring branch '
        'during a rush, sharing knowledge in cross-departmental meetings, '
        'and celebrating wins together. Our Shout-Out program recognizes '
        'employees who exemplify collaboration. Last year, over 4,200 '
        'shout-outs were shared.',
  ),
  _CoreValue(
    icon: Icons.lightbulb,
    title: 'Innovation',
    color: AppColors.warning,
    paragraph1:
        'Healthcare is evolving faster than ever, and IDH is leading the '
        'charge. We embrace new technologies — from AI-assisted diagnostics '
        'to digital patient portals — to improve accuracy, speed, and '
        'accessibility. Every employee is encouraged to propose new ideas '
        'through our Innovation Fund program.',
    paragraph2:
        'Innovation is not limited to technology. It includes new ways '
        'of scheduling shifts, creative approaches to patient education, '
        'and rethinking workflows to eliminate waste. Last year, 23 '
        'employee-submitted ideas were implemented across the network, '
        'saving over EGP 1.2 million in operational costs.',
  ),
];
