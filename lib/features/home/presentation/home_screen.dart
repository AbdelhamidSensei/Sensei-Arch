// ═══════════════════════════════════════════════════════════════════
// FILE:     home_screen.dart
// LAYER:    presentation
// PURPOSE:  The Home tab — mood logging, journal reflection, daily
//           mission, and quick stats.
//
// PLAIN ENGLISH:
//   The personal "daily hub" for the employee. Contains the mood
//   selector, a journal prompt, today's mission card, and quick stats.
//   Data is hardcoded now — wired to real providers in Phases 7-8.
//
// WHO CREATES ME:
//   StatefulShellRoute (bottom nav, branch 0).
//
// WHO USES ME:
//   Employees check in here daily.
//
// WHAT I TALK TO:
//   Design system widgets, GoRouter.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/core/widgets/idh_button.dart';
import 'package:sensei/core/widgets/idh_card.dart';
import 'package:sensei/core/widgets/idh_chip.dart';
import 'package:sensei/core/widgets/mood_selector.dart';
import 'package:sensei/core/widgets/points_badge.dart';
import 'package:sensei/core/widgets/progress_pill.dart';
import 'package:sensei/core/widgets/section_header.dart';
import 'package:sensei/features/gamification/di/gamification_providers.dart';
import 'package:sensei/features/mood/di/mood_providers.dart';

/// Daily journal prompts — rotates based on day of year.
const _journalPrompts = [
  'Name 5 things you\'re grateful for',
  'What made you smile today?',
  '5 things you love about your job',
  'What\'s one thing you learned this week?',
  'Describe your perfect workday',
  'What colleague inspires you and why?',
  'What would you improve about your workplace?',
];

/// The Home tab screen.
class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  final _journalController = TextEditingController();

  String get _greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  String get _todayPrompt {
    final dayOfYear = DateTime.now().difference(
      DateTime(DateTime.now().year),
    ).inDays;
    return _journalPrompts[dayOfYear % _journalPrompts.length];
  }

  @override
  void dispose() {
    _journalController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final today = DateFormat.yMMMMd().format(DateTime.now());

    return Scaffold(
      appBar: IdhAppBar.surface(
        centerTitle: false,
        titleWidget: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '$_greeting, Ahmed',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            Text(
              today,
              style: Theme.of(context).textTheme.labelSmall,
            ),
          ],
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.only(
          left: AppSpacing.lg,
          right: AppSpacing.lg,
          bottom: AppSpacing.huge,
        ),
        children: [
          const SizedBox(height: AppSpacing.lg),

          // ─── Mood section ────────────────────────────────────
          Text(
            'How are you feeling today?',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: AppSpacing.md),
          MoodSelector(
            selectedValue: ref.watch(homeMoodViewModelProvider).todaysMood,
            onMoodSelected: (value) async {
              await ref.read(homeMoodViewModelProvider.notifier).logMood(value);
              await ref.read(gamificationRepositoryProvider).addPoints(10, reason: 'mood_logged');
              if (context.mounted) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Mood logged! +10 pts')),
                );
              }
            },
          ),

          const SizedBox(height: AppSpacing.xxl),

          // ─── Today's Reflection ──────────────────────────────
          IdhCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.edit_note, color: AppColors.brandCrimson),
                    const SizedBox(width: AppSpacing.sm),
                    Text(
                      'Today\'s Reflection',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  _todayPrompt,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                        fontStyle: FontStyle.italic,
                      ),
                ),
                const SizedBox(height: AppSpacing.md),
                TextField(
                  controller: _journalController,
                  maxLines: 3,
                  decoration: const InputDecoration(
                    hintText: 'Click here to type whatever comes to your mind',
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Row(
                  children: [
                    IdhButton.primary(
                      label: 'Save Entry',
                      icon: Icons.save,
                      onPressed: _journalController.text.isEmpty
                          ? null
                          : () async {
                              await ref
                                  .read(homeMoodViewModelProvider.notifier)
                                  .addJournalEntry(
                                    text: _journalController.text,
                                    prompt: _todayPrompt,
                                  );
                              await ref.read(gamificationRepositoryProvider).addPoints(15, reason: 'journal_added');
                              _journalController.clear();
                              if (context.mounted) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text('Journal saved! +15 pts'),
                                  ),
                                );
                              }
                            },
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    const PointsBadge(points: 15),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          // ─── Today's Mission ─────────────────────────────────
          IdhCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.flag, color: AppColors.gold),
                    const SizedBox(width: AppSpacing.sm),
                    Text(
                      'Today\'s Mission',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const Spacer(),
                    const PointsBadge(points: 25),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  'Send a shout-out to a colleague',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'Recognize someone who made your day better',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textMuted,
                      ),
                ),
                const SizedBox(height: AppSpacing.md),
                const ProgressPill(value: 0.0),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  '0/1 completed',
                  style: Theme.of(context).textTheme.labelSmall,
                ),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.xxl),

          // ─── Quick Stats ─────────────────────────────────────
          SectionHeader(title: 'Your Stats'),
          const SizedBox(height: AppSpacing.sm),
          Builder(builder: (context) {
            final pts = ref.watch(pointsStreamProvider);
            final state = pts.valueOrNull;
            final streak = state?.streakDays ?? 0;
            final total = state?.totalPoints ?? 0;
            final level = state?.level ?? 1;
            return Row(
              children: [
                IdhChip(label: '\u{1F525} $streak day streak', isSelected: true),
                const SizedBox(width: AppSpacing.sm),
                IdhChip(label: '\u{2B50} $total pts', isSelected: true),
                const SizedBox(width: AppSpacing.sm),
                IdhChip(label: '\u{1F3C6} Level $level', isSelected: true),
              ],
            );
          }),

          const SizedBox(height: AppSpacing.xxl),

          // ─── Upcoming Events carousel ──────────────────────
          SectionHeader(
            title: 'Upcoming Events',
            trailing: 'See all',
            onTrailingTap: () => context.push('/community/events'),
          ),
          const SizedBox(height: AppSpacing.sm),
          SizedBox(
            height: 130,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _upcomingEvents.length,
              separatorBuilder: (_, _) => const SizedBox(width: AppSpacing.md),
              itemBuilder: (context, index) {
                final event = _upcomingEvents[index];
                return GestureDetector(
                  onTap: () => context.push('/community/events/${event.id}'),
                  child: Container(
                    width: 240,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppRadii.card),
                      image: DecorationImage(
                        image: NetworkImage(event.imageUrl),
                        fit: BoxFit.cover,
                      ),
                    ),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(AppRadii.card),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withValues(alpha: 0.75),
                          ],
                        ),
                      ),
                      padding: const EdgeInsets.all(AppSpacing.md),
                      alignment: Alignment.bottomLeft,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            event.title,
                            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                  color: AppColors.white,
                                ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            event.date,
                            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                  color: AppColors.white.withValues(alpha: 0.85),
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ]
            .animate(interval: 60.ms)
            .fadeIn(duration: 350.ms)
            .slideY(begin: 0.04, end: 0),
      ),
    );
  }
}

// ── Hardcoded upcoming events (replaced by real providers in Phase 7+) ──

class _UpcomingEvent {
  const _UpcomingEvent(this.id, this.title, this.date, this.imageUrl);
  final int id;
  final String title;
  final String date;
  final String imageUrl;
}

const _upcomingEvents = [
  _UpcomingEvent(
    1,
    'Q1 Town Hall',
    'Jun 15 at 10:00 AM',
    'https://images.unsplash.com/photo-1540575467063-178a50c2df87?w=400',
  ),
  _UpcomingEvent(
    2,
    'Mansoura Branch Opening',
    'Jun 20 at 9:00 AM',
    'https://images.unsplash.com/photo-1519494026892-80bbd2d6fd0d?w=400',
  ),
  _UpcomingEvent(
    5,
    'Lab Safety Training',
    'Jun 5 at 9:00 AM',
    'https://images.unsplash.com/photo-1582719471384-894fbb16e074?w=400',
  ),
  _UpcomingEvent(
    3,
    'Health Awareness Day',
    'Jul 10 at 8:00 AM',
    'https://images.unsplash.com/photo-1576091160399-112ba8d25d1d?w=400',
  ),
];
