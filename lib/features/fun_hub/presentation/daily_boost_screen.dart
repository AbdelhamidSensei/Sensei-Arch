import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:sensei/core/database/app_database.dart';
import 'package:sensei/core/di/core_providers.dart';
import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/core/widgets/idh_button.dart';
import 'package:sensei/core/widgets/idh_card.dart';
import 'package:sensei/features/gamification/di/gamification_providers.dart';
import 'package:sensei/features/mood/di/mood_providers.dart';

/// Daily Boost — track 4 daily habits.
class DailyBoostScreen extends ConsumerStatefulWidget {
  const DailyBoostScreen({super.key});

  @override
  ConsumerState<DailyBoostScreen> createState() => _DailyBoostScreenState();
}

class _DailyBoostScreenState extends ConsumerState<DailyBoostScreen> {
  int _steps = 0;
  int _cups = 0;
  int _sleep = 7;
  bool _logged = false;

  DateTime get _today {
    final now = DateTime.now();
    return DateTime(now.year, now.month, now.day);
  }

  @override
  void initState() {
    super.initState();
    _loadToday();
  }

  Future<void> _loadToday() async {
    final db = ref.read(appDatabaseProvider);
    final row = await (db.select(db.dailyBoostLogsTable)
          ..where((t) => t.date.equals(_today)))
        .getSingleOrNull();
    if (row != null && mounted) {
      setState(() {
        _steps = row.steps;
        _cups = row.hydrationCups;
        _sleep = row.sleepHours;
      });
    }
    // Check mood
    final todayMood = ref.read(homeMoodViewModelProvider).todaysMood;
    if (todayMood != null && mounted) {
      setState(() => _logged = true);
    }
  }

  Future<void> _save() async {
    final db = ref.read(appDatabaseProvider);
    await db.into(db.dailyBoostLogsTable).insertOnConflictUpdate(
          DailyBoostLogsTableCompanion(
            date: Value(_today),
            steps: Value(_steps),
            hydrationCups: Value(_cups),
            sleepHours: Value(_sleep),
            moodLogged: Value(_logged),
          ),
        );
    await ref.read(gamificationRepositoryProvider).addPoints(20, reason: 'daily_boost');
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Daily Boost logged! +20 pts')),
      );
      Navigator.of(context).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'Daily Boost'),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: [
          // Header
          Container(
            decoration: BoxDecoration(
              gradient: AppColors.brandGradient,
              borderRadius: BorderRadius.circular(AppRadii.card),
            ),
            padding: const EdgeInsets.all(AppSpacing.xxl),
            child: Column(
              children: [
                const Icon(Icons.bolt, color: AppColors.gold, size: 36),
                const SizedBox(height: AppSpacing.sm),
                Text("Today's Daily Boost",
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(color: AppColors.white)),
              ],
            ),
          ).animate().fadeIn(duration: 350.ms),

          const SizedBox(height: AppSpacing.xxl),

          // Steps
          IdhCard(
            child: Column(
              children: [
                Text('Steps', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: AppSpacing.md),
                SizedBox(
                  width: 140,
                  height: 140,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CircularProgressIndicator(
                        value: (_steps / 8000).clamp(0.0, 1.0),
                        strokeWidth: 10,
                        backgroundColor: AppColors.surface,
                        color: AppColors.brandCrimson,
                      ),
                      Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text('$_steps', style: Theme.of(context).textTheme.headlineLarge?.copyWith(fontWeight: FontWeight.w800)),
                          Text('/ 8,000', style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.textMuted)),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    IconButton(
                      onPressed: () => setState(() => _steps = (_steps - 500).clamp(0, 20000)),
                      icon: const Icon(Icons.remove_circle_outline, color: AppColors.brandCrimson),
                    ),
                    const SizedBox(width: AppSpacing.lg),
                    IconButton(
                      onPressed: () => setState(() => _steps = (_steps + 500).clamp(0, 20000)),
                      icon: const Icon(Icons.add_circle_outline, color: AppColors.brandCrimson),
                    ),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          // Hydration
          IdhCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Hydration', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: AppSpacing.md),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: List.generate(8, (i) {
                    final filled = i < _cups;
                    return GestureDetector(
                      onTap: () => setState(() => _cups = filled ? i : i + 1),
                      child: Icon(
                        filled ? Icons.local_drink : Icons.local_drink_outlined,
                        size: 32,
                        color: filled ? AppColors.info : AppColors.textMuted.withValues(alpha: 0.3),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: AppSpacing.xs),
                Center(
                  child: Text('$_cups / 8 glasses', style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.textMuted)),
                ),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          // Sleep
          IdhCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Sleep', style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: AppSpacing.md),
                Row(
                  children: [
                    const Icon(Icons.bedtime, color: AppColors.brandRose),
                    Expanded(
                      child: Slider(
                        value: _sleep.toDouble(),
                        min: 0,
                        max: 12,
                        divisions: 12,
                        activeColor: AppColors.brandCrimson,
                        label: '$_sleep hours',
                        onChanged: (v) => setState(() => _sleep = v.round()),
                      ),
                    ),
                    Text('${_sleep}h', style: Theme.of(context).textTheme.titleMedium),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          // Mood
          IdhCard(
            onTap: _logged ? null : () => context.go('/home'),
            child: Row(
              children: [
                Icon(
                  _logged ? Icons.check_circle : Icons.mood,
                  color: _logged ? AppColors.success : AppColors.brandCrimson,
                ),
                const SizedBox(width: AppSpacing.md),
                Text(
                  _logged ? 'Mood logged today' : 'Tap to log your mood',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.xxl),

          IdhButton.primary(
            label: 'Log Today',
            icon: Icons.check,
            isExpanded: true,
            onPressed: _save,
          ),

          const SizedBox(height: AppSpacing.huge),
        ],
      ),
    );
  }
}
