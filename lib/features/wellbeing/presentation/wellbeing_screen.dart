import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/core/widgets/idh_button.dart';
import 'package:sensei/core/widgets/idh_card.dart';
import 'package:sensei/features/gamification/di/gamification_providers.dart';

const _topics = [
  _WellbeingTopic(
    icon: Icons.psychology,
    title: 'Mental Health',
    color: AppColors.info,
    content: 'Mental health is just as important as physical health. At IDH, we believe that a healthy mind leads to better patient care and stronger teams.\n\nOur Employee Assistance Program (EAP) offers 8 free confidential counseling sessions per year. You can book through HR or directly via the Benefits portal. Sessions are available in person at HQ or virtually from any location.\n\nSimple daily practices that help: take 5-minute breaks between tasks, practice deep breathing during your commute, and set clear boundaries between work and personal time. Remember — asking for help is a sign of strength.',
  ),
  _WellbeingTopic(
    icon: Icons.fitness_center,
    title: 'Physical Wellness',
    color: AppColors.success,
    content: 'Working in healthcare means long hours on your feet, repetitive motions, and sometimes high-stress situations. Taking care of your body isn\'t optional — it\'s essential.\n\nIDH partners with Gold\'s Gym to offer discounted memberships at 15% off for all employees. Our HQ wellness room is open 6 AM–8 PM with basic equipment and yoga mats.\n\nQuick wins: stretch for 2 minutes every hour, take the stairs when possible, and use your lunch break to walk outside. Even 20 minutes of moderate activity per day reduces stress hormones by 30%.',
  ),
  _WellbeingTopic(
    icon: Icons.restaurant,
    title: 'Nutrition',
    color: AppColors.warning,
    content: 'Fueling your body right makes all the difference — especially during long shifts. Skipping meals leads to fatigue, poor concentration, and irritability.\n\nOur on-site cafeteria at HQ now offers a "Healthy Plate" option at every meal, designed by a certified nutritionist. Look for the green leaf icon on the menu. For branch staff, we publish weekly meal-prep guides in the Wellbeing section of the app.\n\nKey principles: eat breakfast within 1 hour of waking, stay hydrated (aim for 8 glasses), choose whole grains over refined, and keep healthy snacks at your workstation. Small changes add up to big results.',
  ),
  _WellbeingTopic(
    icon: Icons.bedtime,
    title: 'Sleep',
    color: AppColors.brandRose,
    content: 'Quality sleep is the foundation of everything — mood, focus, immune function, and patience with patients and colleagues.\n\nFor night-shift workers: maintain a consistent sleep schedule even on days off, use blackout curtains, and avoid screens 1 hour before bed. IDH provides sleep masks and earplugs in every branch break room.\n\nThe 10-3-2-1 rule: no caffeine 10 hours before bed, no food 3 hours before, no work 2 hours before, no screens 1 hour before. Track your sleep in the Daily Boost feature to spot patterns.',
  ),
];

/// Wellbeing screen — hero card + 4 topic articles.
class WellbeingScreen extends StatelessWidget {
  const WellbeingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'Wellbeing'),
      body: ListView(
        padding: const EdgeInsets.only(bottom: AppSpacing.huge),
        children: [
          // Hero card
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
                  const Icon(Icons.spa, color: AppColors.white, size: 40),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Take care of yourself',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(color: AppColors.white),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Your wellbeing is the foundation of everything you do. Explore resources below.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AppColors.white.withValues(alpha: 0.9)),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ).animate().fadeIn(duration: 350.ms).slideY(begin: 0.04, end: 0),

          // Topic cards
          ..._topics.asMap().entries.map((entry) {
            final topic = entry.value;
            return Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.xs,
              ),
              child: IdhCard(
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => _WellbeingArticleScreen(topic: topic),
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: topic.color.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(AppRadii.md),
                      ),
                      child: Icon(topic.icon, color: topic.color),
                    ),
                    const SizedBox(width: AppSpacing.lg),
                    Expanded(
                      child: Text(topic.title, style: Theme.of(context).textTheme.titleMedium),
                    ),
                    const Icon(Icons.chevron_right, color: AppColors.textMuted),
                  ],
                ),
              ),
            ).animate().fadeIn(duration: 350.ms, delay: (80 * entry.key).ms);
          }),
        ],
      ),
    );
  }
}

class _WellbeingArticleScreen extends ConsumerStatefulWidget {
  const _WellbeingArticleScreen({required this.topic});
  final _WellbeingTopic topic;

  @override
  ConsumerState<_WellbeingArticleScreen> createState() => _WellbeingArticleScreenState();
}

class _WellbeingArticleScreenState extends ConsumerState<_WellbeingArticleScreen> {
  bool _markedRead = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: IdhAppBar.surface(title: widget.topic.title),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.xl),
        children: [
          Icon(widget.topic.icon, size: 48, color: widget.topic.color),
          const SizedBox(height: AppSpacing.lg),
          ...widget.topic.content.split('\n\n').map(
            (p) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.lg),
              child: Text(p, style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.6)),
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          if (!_markedRead)
            IdhButton.primary(
              label: 'Mark as Read (+10 pts)',
              icon: Icons.check,
              isExpanded: true,
              onPressed: () async {
                final messenger = ScaffoldMessenger.of(context);
                await ref.read(gamificationRepositoryProvider).addPoints(10, reason: 'wellbeing_read');
                if (!mounted) return;
                setState(() => _markedRead = true);
                messenger.showSnackBar(
                  const SnackBar(content: Text('Article read! +10 pts')),
                );
              },
            )
          else
            Center(
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.check_circle, color: AppColors.success),
                  const SizedBox(width: AppSpacing.sm),
                  Text('Read', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppColors.success)),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _WellbeingTopic {
  const _WellbeingTopic({required this.icon, required this.title, required this.color, required this.content});
  final IconData icon;
  final String title;
  final Color color;
  final String content;
}
