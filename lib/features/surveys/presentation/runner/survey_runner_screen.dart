// ═══════════════════════════════════════════════════════════════════
// FILE:     survey_runner_screen.dart
// LAYER:    presentation (Screen)
// PURPOSE:  Multi-step survey runner with progress bar and confetti.
//
// PLAIN ENGLISH:
//   A full-screen experience for completing a survey one question at
//   a time. Shows a progress bar at the top, the current question in
//   the center, and Next/Previous/Submit buttons at the bottom.
//
//   Question types:
//   - 'rating'         → 5 tappable stars
//   - 'multipleChoice' → radio-style options
//   - 'text'           → free-form TextField
//
//   On submit: all responses are written to Drift via SubmitSurveyUseCase,
//   a confetti blast plays, and a "+50 pts" badge animates in. After a
//   short delay, the user is popped back to the surveys list.
//
// WHO CREATES ME:
//   GoRouter navigates here from /feedback/surveys/:id.
//
// WHO USES ME:
//   The user completes a survey.
// ═══════════════════════════════════════════════════════════════════

import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/core/widgets/idh_button.dart';
import 'package:sensei/core/widgets/idh_card.dart';
import 'package:sensei/core/widgets/idh_text_field.dart';
import 'package:sensei/core/widgets/points_badge.dart';
import 'package:sensei/core/widgets/progress_pill.dart';
import 'package:sensei/features/surveys/data/remote/mock/mock_surveys.dart';
import 'package:sensei/features/surveys/data/mapper/survey_dto_mapper.dart';
import 'package:sensei/features/surveys/di/surveys_providers.dart';
import 'package:sensei/features/surveys/domain/model/survey.dart';
import 'package:sensei/features/surveys/domain/model/survey_question.dart';

/// Multi-step survey runner screen.
class SurveyRunnerScreen extends ConsumerStatefulWidget {
  const SurveyRunnerScreen({super.key, required this.surveyId});

  /// The ID of the survey to run.
  final int surveyId;

  @override
  ConsumerState<SurveyRunnerScreen> createState() =>
      _SurveyRunnerScreenState();
}

class _SurveyRunnerScreenState extends ConsumerState<SurveyRunnerScreen> {
  late final Survey _survey;
  late final ConfettiController _confettiController;

  /// Map of questionId → user's answer (as string).
  final Map<int, String> _responses = {};

  /// Index of the currently visible question.
  int _currentIndex = 0;

  /// Whether the survey has been submitted.
  bool _isSubmitted = false;

  /// Whether a submission is in progress.
  bool _isSubmitting = false;

  /// Text controller for free-text questions.
  final _textController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _confettiController =
        ConfettiController(duration: const Duration(seconds: 3));

    // Load the survey from mock data by ID.
    final dto = MockSurveys.all.firstWhere((s) => s.id == widget.surveyId);
    _survey = dto.toDomain();
  }

  @override
  void dispose() {
    _confettiController.dispose();
    _textController.dispose();
    super.dispose();
  }

  SurveyQuestion get _currentQuestion => _survey.questions[_currentIndex];

  bool get _isLastQuestion => _currentIndex == _survey.questions.length - 1;

  bool get _canProceed {
    if (!_currentQuestion.isRequired) return true;
    final answer = _responses[_currentQuestion.id];
    return answer != null && answer.isNotEmpty;
  }

  void _onNext() {
    if (_isLastQuestion) return;
    _syncTextController();
    setState(() => _currentIndex++);
    _loadTextController();
  }

  void _onPrevious() {
    if (_currentIndex == 0) return;
    _syncTextController();
    setState(() => _currentIndex--);
    _loadTextController();
  }

  /// Syncs the text controller value into _responses before navigating.
  void _syncTextController() {
    if (_currentQuestion.questionType == 'text') {
      final value = _textController.text.trim();
      if (value.isNotEmpty) {
        _responses[_currentQuestion.id] = value;
      }
    }
  }

  /// Loads the existing response into the text controller if applicable.
  void _loadTextController() {
    if (_currentQuestion.questionType == 'text') {
      _textController.text = _responses[_currentQuestion.id] ?? '';
    }
  }

  Future<void> _onSubmit() async {
    _syncTextController();

    setState(() => _isSubmitting = true);

    try {
      final useCase = ref.read(submitSurveyUseCaseProvider);
      await useCase.call(
        surveyId: _survey.id,
        responses: _responses,
      );

      if (!mounted) return;

      setState(() {
        _isSubmitted = true;
        _isSubmitting = false;
      });

      _confettiController.play();

      // Pop back after celebrating.
      await Future<void>.delayed(const Duration(seconds: 3));
      if (mounted) {
        Navigator.of(context).pop();
      }
    } catch (_) {
      if (mounted) {
        setState(() => _isSubmitting = false);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Failed to submit. Please try again.')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isSubmitted) {
      return _buildSuccessScreen(context);
    }

    return Scaffold(
      appBar: IdhAppBar.surface(title: _survey.title),
      body: Column(
        children: [
          // ── Progress bar ────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.md,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Question ${_currentIndex + 1} of '
                      '${_survey.questions.length}',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: AppColors.textMuted,
                          ),
                    ),
                    Text(
                      '${((_currentIndex + 1) / _survey.questions.length * 100).round()}%',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: AppColors.brandCrimson,
                            fontWeight: FontWeight.w600,
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                ProgressPill(
                  value: (_currentIndex + 1) / _survey.questions.length,
                ),
              ],
            ),
          ),

          // ── Question content ────────────────────────────────────
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: _buildQuestion(context),
            ),
          ),

          // ── Navigation buttons ──────────────────────────────────
          _buildNavigation(context),
        ],
      ),
    );
  }

  Widget _buildQuestion(BuildContext context) {
    final question = _currentQuestion;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Prompt
        Text(
          question.prompt,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                color: AppColors.textPrimary,
                height: 1.4,
              ),
        ).animate().fadeIn(duration: 300.ms).slideX(begin: 0.02, end: 0),

        if (!question.isRequired) ...[
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Optional',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppColors.textMuted,
                  fontStyle: FontStyle.italic,
                ),
          ),
        ],

        const SizedBox(height: AppSpacing.xxl),

        // Answer input based on type
        switch (question.questionType) {
          'rating' => _buildRatingInput(question),
          'multipleChoice' => _buildMultipleChoiceInput(question),
          'text' => _buildTextInput(question),
          _ => const SizedBox.shrink(),
        },
      ],
    );
  }

  /// Five tappable stars for rating questions.
  Widget _buildRatingInput(SurveyQuestion question) {
    final currentRating =
        int.tryParse(_responses[question.id] ?? '') ?? 0;

    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(5, (index) {
            final starValue = index + 1;
            final isSelected = starValue <= currentRating;

            return GestureDetector(
              onTap: () {
                setState(() {
                  _responses[question.id] = starValue.toString();
                });
              },
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
                child: AnimatedScale(
                  scale: isSelected ? 1.15 : 1.0,
                  duration: const Duration(milliseconds: 200),
                  child: Icon(
                    isSelected ? Icons.star_rounded : Icons.star_outline_rounded,
                    size: 48,
                    color: isSelected
                        ? AppColors.gold
                        : AppColors.brandGray,
                  ),
                ),
              ),
            );
          }),
        ),
        const SizedBox(height: AppSpacing.md),
        if (currentRating > 0)
          Text(
            _ratingLabel(currentRating),
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ).animate().fadeIn(duration: 200.ms),
      ],
    );
  }

  String _ratingLabel(int rating) {
    return switch (rating) {
      1 => 'Very Dissatisfied',
      2 => 'Dissatisfied',
      3 => 'Neutral',
      4 => 'Satisfied',
      5 => 'Very Satisfied',
      _ => '',
    };
  }

  /// Radio-style options for multiple choice questions.
  Widget _buildMultipleChoiceInput(SurveyQuestion question) {
    final selected = _responses[question.id];

    return Column(
      children: question.options.asMap().entries.map((entry) {
        final index = entry.key;
        final option = entry.value;
        final isSelected = selected == option;

        return Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.sm),
          child: IdhCard(
            color: isSelected
                ? AppColors.accentSoftBg
                : AppColors.surfaceCard,
            onTap: () {
              setState(() {
                _responses[question.id] = option;
              });
            },
            child: Row(
              children: [
                Container(
                  width: 22,
                  height: 22,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: isSelected
                          ? AppColors.brandCrimson
                          : AppColors.brandGray,
                      width: 2,
                    ),
                    color: isSelected
                        ? AppColors.brandCrimson
                        : Colors.transparent,
                  ),
                  child: isSelected
                      ? const Icon(Icons.check, size: 14, color: AppColors.white)
                      : null,
                ),
                const SizedBox(width: AppSpacing.md),
                Expanded(
                  child: Text(
                    option,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: isSelected
                              ? AppColors.brandCrimson
                              : AppColors.textPrimary,
                          fontWeight:
                              isSelected ? FontWeight.w600 : FontWeight.w400,
                        ),
                  ),
                ),
              ],
            ),
          ),
        ).animate().fadeIn(
              duration: 300.ms,
              delay: (60 * index).ms,
            );
      }).toList(),
    );
  }

  /// Free-text input for text questions.
  Widget _buildTextInput(SurveyQuestion question) {
    return IdhTextField(
      controller: _textController,
      hint: 'Type your answer here...',
      maxLines: 5,
      onChanged: (value) {
        _responses[question.id] = value.trim();
      },
    ).animate().fadeIn(duration: 300.ms);
  }

  /// Bottom navigation with Previous / Next / Submit buttons.
  Widget _buildNavigation(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppSpacing.lg),
      decoration: const BoxDecoration(
        color: AppColors.surfaceCard,
        boxShadow: [
          BoxShadow(
            color: Color(0x0A000000),
            blurRadius: 12,
            offset: Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            // Previous
            if (_currentIndex > 0)
              Expanded(
                child: IdhButton.secondary(
                  label: 'Previous',
                  icon: Icons.arrow_back_ios,
                  onPressed: _onPrevious,
                ),
              )
            else
              const Spacer(),

            const SizedBox(width: AppSpacing.md),

            // Next or Submit
            Expanded(
              child: _isLastQuestion
                  ? IdhButton.primary(
                      label: 'Submit',
                      icon: Icons.check_circle_outline,
                      isLoading: _isSubmitting,
                      onPressed: _canProceed ? _onSubmit : null,
                    )
                  : IdhButton.primary(
                      label: 'Next',
                      icon: Icons.arrow_forward_ios,
                      onPressed: _canProceed ? _onNext : null,
                    ),
            ),
          ],
        ),
      ),
    );
  }

  /// Success screen with confetti and +50 pts badge.
  Widget _buildSuccessScreen(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Content
          Center(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xxxl),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.celebration_rounded,
                    size: 80,
                    color: AppColors.brandCrimson,
                  )
                      .animate()
                      .scale(
                        begin: const Offset(0, 0),
                        end: const Offset(1, 1),
                        duration: 600.ms,
                        curve: Curves.elasticOut,
                      ),
                  const SizedBox(height: AppSpacing.xxl),
                  Text(
                    'Thank You!',
                    style: Theme.of(context).textTheme.displayLarge?.copyWith(
                          color: AppColors.textPrimary,
                        ),
                  ).animate().fadeIn(duration: 400.ms, delay: 200.ms),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Your responses to "${_survey.title}" have been '
                    'submitted successfully.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                  ).animate().fadeIn(duration: 400.ms, delay: 400.ms),
                  const SizedBox(height: AppSpacing.xxl),
                  const PointsBadge(points: 50)
                      .animate()
                      .fadeIn(duration: 400.ms, delay: 600.ms)
                      .slideY(begin: 0.3, end: 0),
                ],
              ),
            ),
          ),

          // Confetti overlay
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: false,
              numberOfParticles: 30,
              maxBlastForce: 20,
              minBlastForce: 8,
              emissionFrequency: 0.05,
              gravity: 0.2,
              colors: const [
                AppColors.brandCrimson,
                AppColors.brandRose,
                AppColors.gold,
                AppColors.brandWine,
                AppColors.success,
              ],
            ),
          ),
        ],
      ),
    );
  }
}
