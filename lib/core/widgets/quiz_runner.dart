import 'dart:async';

import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_button.dart';
import 'package:sensei/core/widgets/idh_card.dart';
import 'package:sensei/core/widgets/progress_pill.dart';

/// A single quiz question with options and a correct answer index.
class QuizQuestion {
  const QuizQuestion({
    required this.prompt,
    required this.options,
    required this.correctIndex,
  });
  final String prompt;
  final List<String> options;
  final int correctIndex;
}

/// Self-contained quiz widget with progress, timer, scoring, and confetti.
class QuizRunner extends StatefulWidget {
  const QuizRunner({
    super.key,
    required this.questions,
    required this.title,
    required this.rewardPoints,
    required this.onComplete,
    this.withTimer = false,
  });

  final List<QuizQuestion> questions;
  final String title;
  final int rewardPoints;
  final VoidCallback onComplete;
  final bool withTimer;

  @override
  State<QuizRunner> createState() => _QuizRunnerState();
}

class _QuizRunnerState extends State<QuizRunner> {
  int _current = 0;
  int _score = 0;
  int? _selected;
  bool _answered = false;
  bool _finished = false;
  int _timeLeft = 15;
  Timer? _timer;
  late final ConfettiController _confetti;

  @override
  void initState() {
    super.initState();
    _confetti = ConfettiController(duration: const Duration(seconds: 3));
    if (widget.withTimer) _startTimer();
  }

  @override
  void dispose() {
    _timer?.cancel();
    _confetti.dispose();
    super.dispose();
  }

  void _startTimer() {
    _timer?.cancel();
    _timeLeft = 15;
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_timeLeft <= 1) {
        t.cancel();
        _autoAdvance();
      } else {
        setState(() => _timeLeft--);
      }
    });
  }

  void _autoAdvance() {
    if (!_answered) {
      setState(() {
        _answered = true;
        _selected = -1; // No selection — wrong
      });
      Future.delayed(const Duration(milliseconds: 800), _next);
    }
  }

  void _selectAnswer(int index) {
    if (_answered) return;
    _timer?.cancel();
    final correct = widget.questions[_current].correctIndex == index;
    setState(() {
      _selected = index;
      _answered = true;
      if (correct) _score++;
    });
    Future.delayed(const Duration(milliseconds: 800), _next);
  }

  void _next() {
    if (_current < widget.questions.length - 1) {
      setState(() {
        _current++;
        _selected = null;
        _answered = false;
      });
      if (widget.withTimer) _startTimer();
    } else {
      setState(() => _finished = true);
      _confetti.play();
      widget.onComplete();
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_finished) return _buildResult(context);
    return _buildQuestion(context);
  }

  Widget _buildQuestion(BuildContext context) {
    final q = widget.questions[_current];
    return Stack(
      children: [
        Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Progress + timer
              Row(
                children: [
                  Expanded(
                    child: ProgressPill(
                      value: (_current + 1) / widget.questions.length,
                    ),
                  ),
                  if (widget.withTimer) ...[
                    const SizedBox(width: AppSpacing.md),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: AppSpacing.xs,
                      ),
                      decoration: BoxDecoration(
                        color: _timeLeft <= 5
                            ? AppColors.danger.withValues(alpha: 0.1)
                            : AppColors.surface,
                        borderRadius: BorderRadius.circular(AppRadii.sm),
                      ),
                      child: Text(
                        '${_timeLeft}s',
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              color: _timeLeft <= 5
                                  ? AppColors.danger
                                  : AppColors.textSecondary,
                            ),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                '${_current + 1} of ${widget.questions.length}',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppColors.textMuted,
                    ),
              ),
              const SizedBox(height: AppSpacing.xxl),

              // Question
              Text(q.prompt, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: AppSpacing.xxl),

              // Options
              ...q.options.asMap().entries.map((entry) {
                final isCorrect = entry.key == q.correctIndex;
                final isSelected = entry.key == _selected;
                Color? cardColor;
                if (_answered && isSelected) {
                  cardColor = isCorrect
                      ? AppColors.success.withValues(alpha: 0.1)
                      : AppColors.danger.withValues(alpha: 0.1);
                } else if (_answered && isCorrect) {
                  cardColor = AppColors.success.withValues(alpha: 0.05);
                }

                return Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: IdhCard(
                    onTap: _answered ? null : () => _selectAnswer(entry.key),
                    color: cardColor,
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            entry.value,
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                        ),
                        if (_answered && isSelected && isCorrect)
                          const Icon(Icons.check_circle,
                              color: AppColors.success, size: 20),
                        if (_answered && isSelected && !isCorrect)
                          const Icon(Icons.cancel,
                              color: AppColors.danger, size: 20),
                        if (_answered && !isSelected && isCorrect)
                          const Icon(Icons.check_circle_outline,
                              color: AppColors.success, size: 20),
                      ],
                    ),
                  ),
                ).animate().fadeIn(
                      duration: 300.ms,
                      delay: (60 * entry.key).ms,
                    );
              }),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildResult(BuildContext context) {
    final total = widget.questions.length;
    final pct = (_score / total * 100).round();

    return Stack(
      children: [
        Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.xxl),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  pct >= 70 ? Icons.emoji_events : Icons.sentiment_satisfied,
                  size: 64,
                  color: pct >= 70 ? AppColors.gold : AppColors.brandCrimson,
                ),
                const SizedBox(height: AppSpacing.xxl),
                Text(
                  '$_score / $total',
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                        fontWeight: FontWeight.w800,
                        color: AppColors.brandCrimson,
                      ),
                ),
                Text(
                  '$pct% correct',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  '+${widget.rewardPoints} pts earned!',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppColors.success,
                      ),
                ),
                const SizedBox(height: AppSpacing.huge),
                IdhButton.primary(
                  label: 'Done',
                  isExpanded: true,
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ).animate().fadeIn(duration: 500.ms).scale(
                  begin: const Offset(0.95, 0.95),
                  end: const Offset(1, 1),
                ),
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
    );
  }
}
