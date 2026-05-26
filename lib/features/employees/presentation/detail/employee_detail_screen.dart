import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_button.dart';
import 'package:sensei/core/widgets/idh_card.dart';
import 'package:sensei/core/widgets/section_header.dart';
import 'package:sensei/features/employees/di/employees_providers.dart';
import 'package:sensei/features/employees/domain/model/employee.dart';

/// The employee detail/profile screen.
class EmployeeDetailScreen extends ConsumerWidget {
  const EmployeeDetailScreen({super.key, required this.employeeId});

  final int employeeId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final uiState = ref.watch(employeeDetailViewModelProvider(employeeId));
    final employee = uiState.employee;

    if (uiState.isLoading && employee == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (employee == null) {
      return Scaffold(
        appBar: AppBar(),
        body: Center(
          child: Text(uiState.errorMessage ?? 'Employee not found'),
        ),
      );
    }

    // Load all employees for "Reports To" / "Direct Reports"
    final allEmployeesState = ref.watch(employeesListViewModelProvider);
    final allEmployees = allEmployeesState.employees;

    final reportsTo = employee.reportsToId != null
        ? allEmployees.where((e) => e.id == employee.reportsToId).firstOrNull
        : null;
    final directReports =
        allEmployees.where((e) => e.reportsToId == employee.id).toList();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Branded gradient SliverAppBar
          SliverAppBar(
            expandedHeight: 200,
            pinned: true,
            backgroundColor: AppColors.brandWine,
            foregroundColor: AppColors.white,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: const BoxDecoration(
                  gradient: AppColors.brandGradient,
                ),
                child: SafeArea(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 24),
                      CircleAvatar(
                        radius: 44,
                        backgroundImage:
                            CachedNetworkImageProvider(employee.avatarUrl),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Text(
                        employee.name,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                              color: AppColors.white,
                            ),
                      ),
                      Text(
                        '${employee.role} — ${employee.branch}',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.white.withValues(alpha: 0.85),
                            ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ─── Action row ────────────────────────────────
                  Row(
                    children: [
                      Expanded(
                        child: IdhButton.primary(
                          label: 'Call',
                          icon: Icons.phone,
                          onPressed: () => _launchUrl('tel:${employee.phone}'),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: IdhButton.secondary(
                          label: 'Email',
                          icon: Icons.email,
                          onPressed: () =>
                              _launchUrl('mailto:${employee.email}'),
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Expanded(
                        child: IdhButton.ghost(
                          label: 'Teams',
                          icon: Icons.chat,
                          onPressed: () =>
                              ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text('Teams chat coming soon')),
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: AppSpacing.xxl),

                  // ─── Info cards ────────────────────────────────
                  _InfoRow(
                      icon: Icons.business,
                      label: 'Department',
                      value: employee.department),
                  const SizedBox(height: AppSpacing.md),
                  _InfoRow(
                      icon: Icons.location_on,
                      label: 'Branch',
                      value: employee.branch),
                  const SizedBox(height: AppSpacing.md),
                  _InfoRow(
                    icon: Icons.calendar_today,
                    label: 'Joined',
                    value: DateFormat.yMMMd().format(employee.joinedDate),
                  ),
                  const SizedBox(height: AppSpacing.md),
                  _InfoRow(
                      icon: Icons.email_outlined,
                      label: 'Email',
                      value: employee.email),
                  const SizedBox(height: AppSpacing.md),
                  _InfoRow(
                      icon: Icons.phone_outlined,
                      label: 'Phone',
                      value: employee.phone),

                  if (employee.isHrbp) ...[
                    const SizedBox(height: AppSpacing.md),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: AppSpacing.sm,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.accentCrimsonBg,
                        borderRadius: BorderRadius.circular(AppRadii.sm),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.verified,
                              size: 16, color: AppColors.brandCrimson),
                          const SizedBox(width: AppSpacing.xs),
                          Text(
                            'HR Business Partner',
                            style: Theme.of(context)
                                .textTheme
                                .labelLarge
                                ?.copyWith(color: AppColors.brandCrimson),
                          ),
                        ],
                      ),
                    ),
                  ],

                  const SizedBox(height: AppSpacing.xxl),

                  // ─── Bio ───────────────────────────────────────
                  const SectionHeader(title: 'About'),
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    employee.bio,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          height: 1.6,
                        ),
                  ),

                  // ─── Reports To ────────────────────────────────
                  if (reportsTo != null) ...[
                    const SizedBox(height: AppSpacing.xxl),
                    const SectionHeader(title: 'Reports To'),
                    const SizedBox(height: AppSpacing.sm),
                    _EmployeeMiniCard(
                      employee: reportsTo,
                      onTap: () =>
                          context.push('/tools/directory/${reportsTo.id}'),
                    ),
                  ],

                  // ─── Direct Reports ────────────────────────────
                  if (directReports.isNotEmpty) ...[
                    const SizedBox(height: AppSpacing.xxl),
                    SectionHeader(
                        title: 'Direct Reports (${directReports.length})'),
                    const SizedBox(height: AppSpacing.sm),
                    ...directReports.map(
                      (dr) => Padding(
                        padding:
                            const EdgeInsets.only(bottom: AppSpacing.xs),
                        child: _EmployeeMiniCard(
                          employee: dr,
                          onTap: () =>
                              context.push('/tools/directory/${dr.id}'),
                        ),
                      ),
                    ),
                  ],

                  const SizedBox(height: AppSpacing.huge),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _launchUrl(String url) async {
    final uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow(
      {required this.icon, required this.label, required this.value});
  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: AppColors.brandCrimson),
        const SizedBox(width: AppSpacing.md),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: Theme.of(context)
                  .textTheme
                  .labelSmall
                  ?.copyWith(color: AppColors.textMuted),
            ),
            Text(value, style: Theme.of(context).textTheme.bodyLarge),
          ],
        ),
      ],
    );
  }
}

class _EmployeeMiniCard extends StatelessWidget {
  const _EmployeeMiniCard({required this.employee, required this.onTap});
  final Employee employee;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return IdhCard(
      onTap: onTap,
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundImage: CachedNetworkImageProvider(employee.avatarUrl),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  employee.name,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Text(
                  '${employee.role} — ${employee.branch}',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ),
              ],
            ),
          ),
          const Icon(Icons.chevron_right, color: AppColors.textMuted, size: 20),
        ],
      ),
    );
  }
}
