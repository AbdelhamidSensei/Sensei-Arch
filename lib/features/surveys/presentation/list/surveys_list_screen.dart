// ═══════════════════════════════════════════════════════════════════
// FILE:     surveys_list_screen.dart
// LAYER:    presentation (Screen)
// PURPOSE:  Displays all available surveys with completion status.
//
// PLAIN ENGLISH:
//   Shows a scrollable list of survey cards. Each card shows title,
//   description excerpt, deadline, estimated minutes, and a completion
//   badge. Tapping an incomplete survey navigates to the runner screen.
//   Completed surveys show a green checkmark and are non-interactive.
//   Uses flutter_animate for staggered entrance animations.
//
// WHO CREATES ME:
//   GoRouter navigates here from /feedback/surveys.
//
// WHO USES ME:
//   The user browses available surveys.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/empty_state.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/core/widgets/idh_card.dart';
import 'package:sensei/core/widgets/shimmer_box.dart';
import 'package:sensei/features/surveys/di/surveys_providers.dart';
import 'package:sensei/features/surveys/domain/model/survey.dart';

/// The surveys list screen.
class SurveysListScreen extends ConsumerWidget {
  const SurveysListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final uiState = ref.watch(surveysListViewModelProvider);

    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'Surveys'),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.read(surveysListViewModelProvider.notifier).refresh();
          await Future<void>.delayed(const Duration(milliseconds: 500));
        },
        child: _buildBody(context, ref, uiState),
      ),
    );
  }

  Widget _buildBody(BuildContext context, WidgetRef ref, dynamic uiState) {
    if (uiState.isLoading && uiState.items.isEmpty) {
      return const _SurveysListShimmer();
    }

    if (uiState.errorMessage != null && uiState.items.isEmpty) {
      return EmptyState(
        icon: Icons.error_outline,
        title: 'Failed to load surveys',
        subtitle: uiState.errorMessage,
        actionLabel: 'Retry',
        onAction: () =>
            ref.read(surveysListViewModelProvider.notifier).refresh(),
      );
    }

    if (uiState.items.isEmpty) {
      return const EmptyState(
        icon: Icons.assignment_outlined,
        title: 'No surveys available',
        subtitle: 'Check back later for new surveys.',
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.all(AppSpacing.lg),
      itemCount: uiState.items.length,
      itemBuilder: (context, index) {
        final survey = uiState.items[index] as Survey;
        return Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.md),
          child: _SurveyListItem(
            survey: survey,
            onTap: survey.isCompleted
                ? null
                : () => context.push('/feedback/surveys/${survey.id}'),
          ),
        ).animate().fadeIn(
              duration: 350.ms,
              delay: (60 * index).ms,
            );
      },
    );
  }
}

/// A single survey card in the list.
class _SurveyListItem extends StatelessWidget {
  const _SurveyListItem({
    required this.survey,
    this.onTap,
  });

  final Survey survey;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final deadlineFormatted = DateFormat('MMM d, yyyy').format(survey.deadline);
    final isOverdue = survey.deadline.isBefore(DateTime.now());

    return IdhCard(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Header row: title + completion badge ──────────────────
          Row(
            children: [
              Expanded(
                child: Text(
                  survey.title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: survey.isCompleted
                        ? AppColors.textMuted
                        : AppColors.textPrimary,
                  ),
                ),
              ),
              if (survey.isCompleted)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.md,
                    vertical: AppSpacing.xs,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.success.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(AppRadii.pill),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.check_circle,
                        size: 14,
                        color: AppColors.success,
                      ),
                      const SizedBox(width: AppSpacing.xs),
                      Text(
                        'Done',
                        style: theme.textTheme.labelSmall?.copyWith(
                          color: AppColors.success,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),

          const SizedBox(height: AppSpacing.sm),

          // ── Description excerpt ──────────────────────────────────
          Text(
            survey.description,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: AppColors.textSecondary,
            ),
          ),

          const SizedBox(height: AppSpacing.md),

          // ── Metadata chips ───────────────────────────────────────
          Row(
            children: [
              // Estimated time
              _MetaChip(
                icon: Icons.timer_outlined,
                label: '${survey.estimatedMinutes} min',
              ),
              const SizedBox(width: AppSpacing.sm),

              // Question count
              _MetaChip(
                icon: Icons.quiz_outlined,
                label: '${survey.questions.length} questions',
              ),
              const Spacer(),

              // Deadline
              _MetaChip(
                icon: Icons.calendar_today_outlined,
                label: deadlineFormatted,
                color: isOverdue && !survey.isCompleted
                    ? AppColors.danger
                    : null,
              ),
            ],
          ),

          // ── CTA hint for incomplete surveys ──────────────────────
          if (!survey.isCompleted) ...[
            const SizedBox(height: AppSpacing.md),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  'Take Survey',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: AppColors.brandCrimson,
                  ),
                ),
                const SizedBox(width: AppSpacing.xs),
                const Icon(
                  Icons.arrow_forward_ios,
                  size: 14,
                  color: AppColors.brandCrimson,
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// Small metadata chip with icon + label.
class _MetaChip extends StatelessWidget {
  const _MetaChip({
    required this.icon,
    required this.label,
    this.color,
  });

  final IconData icon;
  final String label;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final effectiveColor = color ?? AppColors.textMuted;
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 14, color: effectiveColor),
        const SizedBox(width: AppSpacing.xs),
        Text(
          label,
          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: effectiveColor,
              ),
        ),
      ],
    );
  }
}

/// Loading shimmer for the surveys list.
class _SurveysListShimmer extends StatelessWidget {
  const _SurveysListShimmer();

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.all(AppSpacing.lg),
      itemCount: 4,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: AppSpacing.md),
          child: IdhCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const ShimmerBox(height: 20, width: 220),
                const SizedBox(height: AppSpacing.md),
                const ShimmerBox(height: 14),
                const SizedBox(height: AppSpacing.sm),
                const ShimmerBox(height: 14, width: 180),
                const SizedBox(height: AppSpacing.md),
                Row(
                  children: [
                    ShimmerBox(
                      height: 14,
                      width: 70,
                      borderRadius: AppRadii.pill,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    ShimmerBox(
                      height: 14,
                      width: 100,
                      borderRadius: AppRadii.pill,
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
