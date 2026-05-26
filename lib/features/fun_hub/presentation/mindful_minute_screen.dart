import 'dart:async';

import 'package:drift/drift.dart' hide Column;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:sensei/core/database/app_database.dart';
import 'package:sensei/core/di/core_providers.dart';
import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/core/widgets/idh_button.dart';
import 'package:sensei/features/gamification/di/gamification_providers.dart';

/// Mindful Minute — animated breathing exercise (4-7-8 pattern).
class MindfulMinuteScreen extends ConsumerStatefulWidget {
  const MindfulMinuteScreen({super.key});

  @override
  ConsumerState<MindfulMinuteScreen> createState() => _MindfulMinuteScreenState();
}

class _MindfulMinuteScreenState extends ConsumerState<MindfulMinuteScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _breathController;
  Timer? _countdownTimer;
  int _secondsLeft = 60;
  String _phase = 'Ready';
  bool _started = false;
  bool _finished = false;
  int _cycle = 0;

  // 4-7-8 pattern: inhale 4s, hold 7s, exhale 8s = 19s per cycle × 3 = 57s
  static const _inhale = 4;
  static const _hold = 7;
  static const _exhale = 8;
  static const _totalCycles = 3;

  @override
  void initState() {
    super.initState();
    _breathController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: _inhale),
    );
  }

  @override
  void dispose() {
    _countdownTimer?.cancel();
    _breathController.dispose();
    super.dispose();
  }

  void _start() {
    setState(() {
      _started = true;
      _cycle = 0;
    });
    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_secondsLeft <= 1) {
        t.cancel();
        _complete();
      } else {
        setState(() => _secondsLeft--);
      }
    });
    _runCycle();
  }

  Future<void> _runCycle() async {
    if (_cycle >= _totalCycles) {
      _complete();
      return;
    }

    // Inhale
    setState(() => _phase = 'Inhale');
    _breathController.duration = const Duration(seconds: _inhale);
    await _breathController.forward(from: 0);

    if (!mounted) return;

    // Hold
    setState(() => _phase = 'Hold');
    await Future.delayed(const Duration(seconds: _hold));

    if (!mounted) return;

    // Exhale
    setState(() => _phase = 'Exhale');
    _breathController.duration = const Duration(seconds: _exhale);
    await _breathController.reverse(from: 1);

    if (!mounted) return;

    _cycle++;
    if (_cycle < _totalCycles) {
      _runCycle();
    } else {
      _complete();
    }
  }

  Future<void> _complete() async {
    if (_finished) return;
    _countdownTimer?.cancel();

    final db = ref.read(appDatabaseProvider);
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    await db.into(db.mindfulStreaksTable).insertOnConflictUpdate(
          MindfulStreaksTableCompanion(
            date: Value(today),
            completed: const Value(true),
          ),
        );
    await ref.read(gamificationRepositoryProvider).addPoints(15, reason: 'mindful_minute');

    if (mounted) {
      setState(() {
        _finished = true;
        _phase = 'Done';
        _secondsLeft = 0;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_finished) return _buildComplete(context);

    return Scaffold(
      appBar: IdhAppBar.surface(
        title: 'Mindful Minute',
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: AppSpacing.lg),
            child: Center(
              child: Text(
                '${_secondsLeft}s',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.brandCrimson,
                    ),
              ),
            ),
          ),
        ],
      ),
      body: Center(
        child: _started ? _buildBreathing(context) : _buildIntro(context),
      ),
    );
  }

  Widget _buildIntro(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.xxl),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.spa, size: 64, color: AppColors.brandRose),
          const SizedBox(height: AppSpacing.xxl),
          Text('Mindful Minute', style: Theme.of(context).textTheme.headlineLarge),
          const SizedBox(height: AppSpacing.md),
          Text(
            'A guided breathing exercise using the 4-7-8 technique.\n\nInhale for 4 seconds, hold for 7, exhale for 8.\n3 cycles, about 1 minute.',
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: AppColors.textSecondary, height: 1.5),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: AppSpacing.huge),
          IdhButton.primary(
            label: 'Begin',
            icon: Icons.play_arrow,
            isExpanded: true,
            onPressed: _start,
          ),
        ],
      ),
    );
  }

  Widget _buildBreathing(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          _phase,
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                color: AppColors.brandCrimson,
              ),
        ),
        const SizedBox(height: AppSpacing.huge),
        AnimatedBuilder(
          animation: _breathController,
          builder: (context, child) {
            final size = 120 + (_breathController.value * 80);
            return Container(
              width: size,
              height: size,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.brandRose.withValues(alpha: 0.2),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.brandRose.withValues(
                      alpha: 0.1 + (_breathController.value * 0.15),
                    ),
                    blurRadius: 30 + (_breathController.value * 20),
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Center(
                child: Container(
                  width: size * 0.6,
                  height: size * 0.6,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.brandRose.withValues(alpha: 0.4),
                  ),
                ),
              ),
            );
          },
        ),
        const SizedBox(height: AppSpacing.huge),
        Text(
          'Cycle ${_cycle + 1} of $_totalCycles',
          style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.textMuted),
        ),
      ],
    );
  }

  Widget _buildComplete(BuildContext context) {
    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'Mindful Minute'),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xxl),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle, size: 64, color: AppColors.success),
              const SizedBox(height: AppSpacing.xxl),
              Text('Well done!', style: Theme.of(context).textTheme.headlineLarge),
              const SizedBox(height: AppSpacing.md),
              Text('+15 pts earned', style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppColors.success)),
              const SizedBox(height: AppSpacing.huge),
              IdhButton.primary(
                label: 'Done',
                isExpanded: true,
                onPressed: () => Navigator.of(context).pop(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
