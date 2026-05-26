import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/core/widgets/idh_button.dart';
import 'package:sensei/core/widgets/idh_card.dart';
import 'package:sensei/core/widgets/points_badge.dart';
import 'package:sensei/core/widgets/progress_pill.dart';
import 'package:sensei/features/gamification/di/gamification_providers.dart';
import 'package:sensei/features/gamification/domain/model/mission.dart';

/// Missions screen with Daily / Weekly / All-Time tabs.
class MissionsScreen extends ConsumerStatefulWidget {
  const MissionsScreen({super.key});

  @override
  ConsumerState<MissionsScreen> createState() => _MissionsScreenState();
}

class _MissionsScreenState extends ConsumerState<MissionsScreen> {
  late final ConfettiController _confetti;

  @override
  void initState() {
    super.initState();
    _confetti = ConfettiController(duration: const Duration(seconds: 2));
  }

  @override
  void dispose() {
    _confetti.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final missionsAsync = ref.watch(missionsStreamProvider);

    return DefaultTabController(
      length: 3,
      child: Stack(
        children: [
          Scaffold(
            appBar: IdhAppBar.surface(
              title: 'Missions',
              titleWidget: null,
            ),
            body: Column(
              children: [
                const TabBar(
                  labelColor: AppColors.brandCrimson,
                  unselectedLabelColor: AppColors.textMuted,
                  indicatorColor: AppColors.brandCrimson,
                  tabs: [
                    Tab(text: 'Daily'),
                    Tab(text: 'Weekly'),
                    Tab(text: 'All-Time'),
                  ],
                ),
                Expanded(
                  child: missionsAsync.when(
                    loading: () => const Center(child: CircularProgressIndicator()),
                    error: (_, _) => const Center(child: Text('Failed to load missions')),
                    data: (missions) => TabBarView(
                      children: [
                        _MissionList(
                          missions: missions.where((m) => m.category == 'daily').toList(),
                          onComplete: _onComplete,
                        ),
                        _MissionList(
                          missions: missions.where((m) => m.category == 'weekly').toList(),
                          onComplete: _onComplete,
                        ),
                        _MissionList(
                          missions: missions.where((m) => m.category == 'all-time').toList(),
                          onComplete: _onComplete,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confetti,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: false,
              colors: const [
                AppColors.brandCrimson,
                AppColors.brandRose,
                AppColors.gold,
                AppColors.success,
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _onComplete(Mission mission) async {
    await ref.read(gamificationRepositoryProvider).completeMission(mission.id);
    if (mounted) {
      _confetti.play();
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Mission complete! +${mission.rewardPoints} pts')),
      );
    }
  }
}

class _MissionList extends StatelessWidget {
  const _MissionList({required this.missions, required this.onComplete});
  final List<Mission> missions;
  final Future<void> Function(Mission) onComplete;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.only(top: AppSpacing.sm, bottom: AppSpacing.huge),
      itemCount: missions.length,
      itemBuilder: (context, index) {
        final mission = missions[index];
        return _MissionCard(mission: mission, onComplete: onComplete)
            .animate()
            .fadeIn(duration: 350.ms, delay: (60 * index).ms);
      },
    );
  }
}

class _MissionCard extends StatelessWidget {
  const _MissionCard({required this.mission, required this.onComplete});
  final Mission mission;
  final Future<void> Function(Mission) onComplete;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xs,
      ),
      child: IdhCard(
        onTap: () => _showDetail(context),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: mission.isCompleted
                    ? AppColors.success.withValues(alpha: 0.1)
                    : AppColors.brandCrimson.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                mission.isCompleted ? Icons.check_circle : _iconFor(mission.iconName),
                color: mission.isCompleted ? AppColors.success : AppColors.brandCrimson,
                size: 24,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    mission.title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          decoration: mission.isCompleted ? TextDecoration.lineThrough : null,
                        ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  ProgressPill(value: mission.progressFraction),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    '${mission.currentProgress}/${mission.targetProgress}',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.textMuted,
                        ),
                  ),
                ],
              ),
            ),
            PointsBadge(points: mission.rewardPoints),
          ],
        ),
      ),
    );
  }

  void _showDetail(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(mission.title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: AppSpacing.md),
            Text(mission.description, style: Theme.of(context).textTheme.bodyLarge),
            const SizedBox(height: AppSpacing.lg),
            ProgressPill(value: mission.progressFraction),
            const SizedBox(height: AppSpacing.sm),
            Text(
              '${mission.currentProgress}/${mission.targetProgress} — ${mission.rewardPoints} pts reward',
              style: Theme.of(context).textTheme.labelSmall,
            ),
            const SizedBox(height: AppSpacing.xxl),
            if (!mission.isCompleted)
              IdhButton.primary(
                label: 'Mark Complete',
                icon: Icons.check,
                isExpanded: true,
                onPressed: () {
                  Navigator.of(ctx).pop();
                  onComplete(mission);
                },
              ),
            if (mission.isCompleted)
              Center(
                child: Text(
                  'Completed!',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.success,
                      ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

IconData _iconFor(String name) {
  return switch (name) {
    'mood' => Icons.mood,
    'edit_note' => Icons.edit_note,
    'article' => Icons.article,
    'celebration' => Icons.celebration,
    'water_drop' => Icons.water_drop,
    'calendar_month' => Icons.calendar_month,
    'library_books' => Icons.library_books,
    'event_available' => Icons.event_available,
    'volunteer_activism' => Icons.volunteer_activism,
    'poll' => Icons.poll,
    'emoji_emotions' => Icons.emoji_emotions,
    'menu_book' => Icons.menu_book,
    'military_tech' => Icons.military_tech,
    'groups' => Icons.groups,
    'workspace_premium' => Icons.workspace_premium,
    _ => Icons.flag,
  };
}
