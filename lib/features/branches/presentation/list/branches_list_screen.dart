import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/empty_state.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/core/widgets/idh_card.dart';
import 'package:sensei/core/widgets/shimmer_box.dart';
import 'package:sensei/features/branches/di/branches_providers.dart';
import 'package:sensei/features/branches/domain/model/branch.dart';

/// The branches list screen with top 5 performers section.
class BranchesListScreen extends ConsumerWidget {
  const BranchesListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final uiState = ref.watch(branchesListViewModelProvider);

    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'Branches'),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.read(branchesListViewModelProvider.notifier).refresh();
          await Future<void>.delayed(const Duration(milliseconds: 500));
        },
        child: _buildBody(context, ref, uiState),
      ),
    );
  }

  Widget _buildBody(BuildContext context, WidgetRef ref, dynamic uiState) {
    if (uiState.isLoading && uiState.items.isEmpty) {
      return ListView(
        padding: const EdgeInsets.all(AppSpacing.lg),
        children: List.generate(
          6,
          (_) => Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.md),
            child: ShimmerBox(height: 100, borderRadius: AppRadii.card),
          ),
        ),
      );
    }

    if (uiState.errorMessage != null && uiState.items.isEmpty) {
      return EmptyState(
        icon: Icons.error_outline,
        title: 'Failed to load branches',
        subtitle: uiState.errorMessage,
        actionLabel: 'Retry',
        onAction: () =>
            ref.read(branchesListViewModelProvider.notifier).refresh(),
      );
    }

    if (uiState.items.isEmpty) {
      return const EmptyState(
        icon: Icons.business_outlined,
        title: 'No branches yet',
        subtitle: 'Check back later.',
      );
    }

    final top5 = uiState.items.take(5).toList();
    final remaining = uiState.items.skip(5).toList();

    return ListView(
      padding: const EdgeInsets.only(bottom: AppSpacing.huge),
      children: [
        // ─── Top 5 section ─────────────────────────────────────
        Padding(
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.lg,
            AppSpacing.lg,
            AppSpacing.sm,
          ),
          child: Text(
            'Top 5 Performers This Week',
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
        ...top5.asMap().entries.map((entry) {
          final index = entry.key;
          final branch = entry.value;
          return _TopBranchCard(branch: branch, rank: index + 1)
              .animate()
              .fadeIn(duration: 350.ms, delay: (60 * index).ms);
        }),

        const SizedBox(height: AppSpacing.xxl),

        // ─── Full list section ─────────────────────────────────
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
          child: Text(
            'All Branches',
            style: Theme.of(context).textTheme.titleLarge,
          ),
        ),
        const SizedBox(height: AppSpacing.sm),
        ...remaining.asMap().entries.map((entry) {
          final index = entry.key;
          final branch = entry.value;
          return _BranchListTile(branch: branch)
              .animate()
              .fadeIn(duration: 350.ms, delay: (60 * (index + 5)).ms);
        }),
      ],
    );
  }
}

/// A gradient card for top-5 branch performers.
class _TopBranchCard extends StatelessWidget {
  const _TopBranchCard({required this.branch, required this.rank});
  final Branch branch;
  final int rank;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xs,
      ),
      child: Container(
        decoration: BoxDecoration(
          gradient: AppColors.brandGradient,
          borderRadius: BorderRadius.circular(AppRadii.card),
        ),
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Row(
          children: [
            // Rank badge
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: AppColors.white.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                '#$rank',
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: AppColors.white,
                      fontWeight: FontWeight.w800,
                    ),
              ),
            ),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    branch.name,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: AppColors.white,
                        ),
                  ),
                  Text(
                    '${branch.region} — ${branch.manager}',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.white.withValues(alpha: 0.85),
                        ),
                  ),
                ],
              ),
            ),
            Column(
              children: [
                Text(
                  '${branch.performanceScore}',
                  style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                        color: AppColors.white,
                        fontWeight: FontWeight.w800,
                      ),
                ),
                Icon(
                  _trendIcon(branch.trendDirection),
                  color: AppColors.white.withValues(alpha: 0.85),
                  size: 18,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// A simple list tile for branches outside the top 5.
class _BranchListTile extends StatelessWidget {
  const _BranchListTile({required this.branch});
  final Branch branch;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xs,
      ),
      child: IdhCard(
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    branch.name,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    '${branch.region} — ${branch.employeeCount} employees',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                  ),
                  Text(
                    'Manager: ${branch.manager}',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.textMuted,
                        ),
                  ),
                ],
              ),
            ),
            Column(
              children: [
                Text(
                  '${branch.performanceScore}',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: _scoreColor(branch.performanceScore),
                      ),
                ),
                Icon(
                  _trendIcon(branch.trendDirection),
                  color: _trendColor(branch.trendDirection),
                  size: 16,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

IconData _trendIcon(String direction) {
  return switch (direction) {
    'up' => Icons.trending_up,
    'down' => Icons.trending_down,
    _ => Icons.trending_flat,
  };
}

Color _trendColor(String direction) {
  return switch (direction) {
    'up' => AppColors.success,
    'down' => AppColors.danger,
    _ => AppColors.textMuted,
  };
}

Color _scoreColor(int score) {
  if (score >= 90) return AppColors.success;
  if (score >= 80) return AppColors.warning;
  return AppColors.danger;
}
