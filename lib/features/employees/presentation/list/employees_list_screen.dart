import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/empty_state.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/core/widgets/idh_card.dart';
import 'package:sensei/core/widgets/idh_text_field.dart';
import 'package:sensei/core/widgets/shimmer_box.dart';
import 'package:sensei/features/employees/di/employees_providers.dart';
import 'package:sensei/features/employees/domain/model/employee.dart';

/// The employees directory list screen with search.
class EmployeesListScreen extends ConsumerWidget {
  const EmployeesListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final uiState = ref.watch(employeesListViewModelProvider);
    final query = uiState.searchQuery.toLowerCase();

    final filtered = query.isEmpty
        ? uiState.employees
        : uiState.employees.where((e) {
            return e.name.toLowerCase().contains(query) ||
                e.role.toLowerCase().contains(query) ||
                e.branch.toLowerCase().contains(query) ||
                e.department.toLowerCase().contains(query);
          }).toList();

    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'Employee Directory'),
      body: Column(
        children: [
          // Search bar
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.sm,
            ),
            child: IdhTextField(
              hint: 'Search by name, role, branch...',
              prefixIcon: Icons.search,
              onChanged: (val) =>
                  ref.read(employeesListViewModelProvider.notifier).search(val),
            ),
          ),

          // Body
          Expanded(child: _buildBody(context, ref, uiState, filtered)),
        ],
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    WidgetRef ref,
    dynamic uiState,
    List<Employee> filtered,
  ) {
    if (uiState.isLoading && uiState.employees.isEmpty) {
      return ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
        itemCount: 8,
        itemBuilder: (_, _) => Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.xs,
          ),
          child: ShimmerBox(height: 72, borderRadius: 12),
        ),
      );
    }

    if (uiState.errorMessage != null && uiState.employees.isEmpty) {
      return EmptyState(
        icon: Icons.error_outline,
        title: 'Failed to load employees',
        subtitle: uiState.errorMessage,
        actionLabel: 'Retry',
        onAction: () =>
            ref.read(employeesListViewModelProvider.notifier).refresh(),
      );
    }

    if (filtered.isEmpty) {
      return const EmptyState(
        icon: Icons.person_search,
        title: 'No employees found',
        subtitle: 'Try a different search term.',
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        ref.read(employeesListViewModelProvider.notifier).refresh();
        await Future<void>.delayed(const Duration(milliseconds: 500));
      },
      child: ListView.builder(
        itemCount: filtered.length,
        itemBuilder: (context, index) {
          final employee = filtered[index];
          return _EmployeeListTile(
            employee: employee,
            onTap: () => context.push('/tools/directory/${employee.id}'),
          ).animate().fadeIn(
                duration: 350.ms,
                delay: (60 * (index > 10 ? 10 : index)).ms,
              );
        },
      ),
    );
  }
}

class _EmployeeListTile extends StatelessWidget {
  const _EmployeeListTile({required this.employee, required this.onTap});
  final Employee employee;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xs,
      ),
      child: IdhCard(
        onTap: onTap,
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundImage: CachedNetworkImageProvider(employee.avatarUrl),
            ),
            const SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          employee.name,
                          style: Theme.of(context).textTheme.titleMedium,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (employee.isHrbp)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppSpacing.sm,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: AppColors.brandCrimson.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            'HRBP',
                            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                  color: AppColors.brandCrimson,
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    employee.role,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                  ),
                  Text(
                    employee.branch,
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                          color: AppColors.textMuted,
                        ),
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: AppColors.textMuted),
          ],
        ),
      ),
    );
  }
}
