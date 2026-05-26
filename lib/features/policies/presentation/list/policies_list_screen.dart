import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/empty_state.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/core/widgets/idh_card.dart';
import 'package:sensei/features/policies/di/policies_providers.dart';
import 'package:sensei/features/policies/domain/model/policy.dart';

/// Policies list screen grouped by category.
class PoliciesListScreen extends ConsumerWidget {
  const PoliciesListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final uiState = ref.watch(policiesListViewModelProvider);

    if (uiState.isLoading && uiState.items.isEmpty) {
      return const Scaffold(
        appBar: IdhAppBar.surface(title: 'Policies'),
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (uiState.errorMessage != null && uiState.items.isEmpty) {
      return Scaffold(
        appBar: const IdhAppBar.surface(title: 'Policies'),
        body: EmptyState(
          icon: Icons.error_outline,
          title: 'Failed to load policies',
          subtitle: uiState.errorMessage,
          actionLabel: 'Retry',
          onAction: () => ref.read(policiesListViewModelProvider.notifier).refresh(),
        ),
      );
    }

    // Group by category
    final grouped = <String, List<Policy>>{};
    for (final p in uiState.items) {
      grouped.putIfAbsent(p.category, () => []).add(p);
    }

    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'Policies'),
      body: ListView(
        padding: const EdgeInsets.only(bottom: AppSpacing.huge),
        children: [
          for (final entry in grouped.entries) ...[
            Padding(
              padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.xxl, AppSpacing.lg, AppSpacing.sm),
              child: Text(entry.key, style: Theme.of(context).textTheme.titleLarge),
            ),
            ...entry.value.asMap().entries.map((e) {
              final policy = e.value;
              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg, vertical: AppSpacing.xs),
                child: IdhCard(
                  onTap: () => context.push('/tools/policies/${policy.id}'),
                  child: Row(
                    children: [
                      const Icon(Icons.description, color: AppColors.brandCrimson),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(policy.title, style: Theme.of(context).textTheme.titleMedium),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              'Updated ${DateFormat.yMMMd().format(policy.lastUpdated)}',
                              style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.textMuted),
                            ),
                          ],
                        ),
                      ),
                      const Icon(Icons.chevron_right, color: AppColors.textMuted),
                    ],
                  ),
                ),
              ).animate().fadeIn(duration: 350.ms, delay: (60 * e.key).ms);
            }),
          ],
        ],
      ),
    );
  }
}
