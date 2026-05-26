import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/core/widgets/idh_chip.dart';
import 'package:sensei/features/policies/di/policies_providers.dart';

/// Policy detail screen — full content in a scrollable view.
class PolicyDetailScreen extends ConsumerWidget {
  const PolicyDetailScreen({super.key, required this.policyId});
  final int policyId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final uiState = ref.watch(policyDetailViewModelProvider(policyId));
    final policy = uiState.policy;

    if (uiState.isLoading && policy == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (policy == null) {
      return Scaffold(appBar: AppBar(), body: Center(child: Text(uiState.errorMessage ?? 'Policy not found')));
    }

    return Scaffold(
      appBar: IdhAppBar.surface(title: policy.category),
      body: ListView(
        padding: const EdgeInsets.all(AppSpacing.xl),
        children: [
          IdhChip(label: policy.category, isSelected: true),
          const SizedBox(height: AppSpacing.lg),
          Text(policy.title, style: Theme.of(context).textTheme.headlineLarge),
          const SizedBox(height: AppSpacing.sm),
          Text(
            'Last updated ${DateFormat.yMMMd().format(policy.lastUpdated)}',
            style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.textMuted),
          ),
          const SizedBox(height: AppSpacing.xxl),
          ...policy.body.split('\n\n').map(
            (p) => Padding(
              padding: const EdgeInsets.only(bottom: AppSpacing.lg),
              child: Text(p, style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.6)),
            ),
          ),
        ],
      ),
    );
  }
}
