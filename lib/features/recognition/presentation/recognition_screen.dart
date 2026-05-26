import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/core/widgets/idh_button.dart';
import 'package:sensei/core/widgets/idh_card.dart';
import 'package:sensei/core/widgets/points_badge.dart';
import 'package:sensei/core/widgets/section_header.dart';
import 'package:sensei/core/widgets/shimmer_box.dart';
import 'package:sensei/features/employees/di/employees_providers.dart';
import 'package:sensei/features/gamification/di/gamification_providers.dart';
import 'package:sensei/features/recognition/di/recognition_providers.dart';
import 'package:sensei/features/recognition/domain/model/top_performer.dart';

/// The recognition screen — employee of the month, top performers, shout-outs.
class RecognitionScreen extends ConsumerWidget {
  const RecognitionScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final uiState = ref.watch(recognitionViewModelProvider);

    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'Recognition'),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showShoutOutSheet(context, ref),
        backgroundColor: AppColors.brandCrimson,
        foregroundColor: AppColors.white,
        icon: const Icon(Icons.celebration),
        label: const Text('Send Shout-out'),
      ),
      body: uiState.isLoading && uiState.performers.isEmpty
          ? ListView(
              padding: const EdgeInsets.all(AppSpacing.lg),
              children: List.generate(
                4,
                (_) => Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: ShimmerBox(height: 120, borderRadius: AppRadii.card),
                ),
              ),
            )
          : RefreshIndicator(
              onRefresh: () async {
                ref.read(recognitionViewModelProvider.notifier).refresh();
                await Future<void>.delayed(const Duration(milliseconds: 500));
              },
              child: ListView(
                padding: const EdgeInsets.only(bottom: 100),
                children: [
                  // ─── Employee of the Month Hero ──────────────
                  if (uiState.performers.isNotEmpty)
                    _EmployeeOfTheMonthCard(performer: uiState.performers.first),

                  const SizedBox(height: AppSpacing.xxl),

                  // ─── Top Performers Grid ──────────────────────
                  if (uiState.performers.length > 1) ...[
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                      child: SectionHeader(title: 'Top Performers This Week'),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                      child: GridView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: AppSpacing.md,
                          crossAxisSpacing: AppSpacing.md,
                          childAspectRatio: 0.85,
                        ),
                        itemCount: uiState.performers.length - 1,
                        itemBuilder: (context, index) {
                          final performer = uiState.performers[index + 1];
                          return _PerformerCard(
                            performer: performer,
                            rank: index + 2,
                          ).animate().fadeIn(
                                duration: 350.ms,
                                delay: (60 * index).ms,
                              );
                        },
                      ),
                    ),
                  ],

                  const SizedBox(height: AppSpacing.xxl),

                  // ─── Recent Shout-outs ────────────────────────
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                    child: SectionHeader(title: 'Recent Shout-outs'),
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  if (uiState.shoutOuts.isEmpty)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                      child: IdhCard(
                        child: Center(
                          child: Text(
                            'No shout-outs yet. Be the first to recognize a colleague!',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: AppColors.textMuted,
                                ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      ),
                    )
                  else
                    ...uiState.shoutOuts.asMap().entries.map((entry) {
                      final shoutOut = entry.value;
                      final timeAgo = _formatTimeAgo(shoutOut.sentAt);
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: AppSpacing.lg,
                          vertical: AppSpacing.xs,
                        ),
                        child: IdhCard(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(Icons.celebration, size: 18, color: AppColors.brandRose),
                                  const SizedBox(width: AppSpacing.sm),
                                  Expanded(
                                    child: Text.rich(
                                      TextSpan(
                                        children: [
                                          TextSpan(
                                            text: shoutOut.fromName,
                                            style: Theme.of(context).textTheme.labelLarge,
                                          ),
                                          TextSpan(
                                            text: ' recognized ',
                                            style: Theme.of(context).textTheme.bodyMedium,
                                          ),
                                          TextSpan(
                                            text: shoutOut.toName,
                                            style: Theme.of(context).textTheme.labelLarge,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: AppSpacing.sm),
                              Text(
                                '"${shoutOut.message}"',
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      fontStyle: FontStyle.italic,
                                      color: AppColors.textSecondary,
                                    ),
                              ),
                              const SizedBox(height: AppSpacing.xs),
                              Text(
                                timeAgo,
                                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                      color: AppColors.textMuted,
                                    ),
                              ),
                            ],
                          ),
                        ),
                      ).animate().fadeIn(duration: 350.ms, delay: (60 * entry.key).ms);
                    }),
                ],
              ),
            ),
    );
  }

  void _showShoutOutSheet(BuildContext context, WidgetRef ref) {
    String? selectedName;
    int? selectedId;
    final messageController = TextEditingController();

    // Read employees from the real provider.
    final employees = ref.read(employeesListViewModelProvider).employees;
    final employeeNames = employees.map((e) => e.name).toList();

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(AppRadii.card)),
      ),
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.xxl,
                AppSpacing.xxl,
                AppSpacing.xxl,
                AppSpacing.xxl + MediaQuery.of(context).viewInsets.bottom,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Send a Shout-out',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Autocomplete<String>(
                    optionsBuilder: (textEditingValue) {
                      if (textEditingValue.text.isEmpty) return employeeNames;
                      return employeeNames.where(
                        (name) => name.toLowerCase().contains(
                              textEditingValue.text.toLowerCase(),
                            ),
                      );
                    },
                    onSelected: (name) {
                      setSheetState(() {
                        selectedName = name;
                        final match = employees.where((e) => e.name == name);
                        selectedId = match.isNotEmpty ? match.first.id : 1;
                      });
                    },
                    fieldViewBuilder: (context, controller, focusNode, onSubmitted) {
                      return TextField(
                        controller: controller,
                        focusNode: focusNode,
                        decoration: const InputDecoration(
                          labelText: 'Select Employee',
                          border: OutlineInputBorder(),
                          prefixIcon: Icon(Icons.person_search),
                        ),
                        onChanged: (val) => setSheetState(() => selectedName = val),
                      );
                    },
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  TextField(
                    controller: messageController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: 'Your message',
                      hintText: 'Tell them why they\'re awesome...',
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.lg),
                  Row(
                    children: [
                      Expanded(
                        child: IdhButton.primary(
                          label: 'Send',
                          icon: Icons.send,
                          onPressed: selectedName != null &&
                                  selectedName!.isNotEmpty &&
                                  messageController.text.isNotEmpty
                              ? () async {
                                  await ref
                                      .read(recognitionViewModelProvider.notifier)
                                      .sendShoutOut(
                                        toEmployeeId: selectedId ?? 1,
                                        toName: selectedName!,
                                        message: messageController.text,
                                      );
                                  await ref.read(gamificationRepositoryProvider).addPoints(25, reason: 'shout_out_sent');
                                  if (sheetContext.mounted) Navigator.of(sheetContext).pop();
                                  if (context.mounted) {
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text('Shout-out sent! +25 pts'),
                                      ),
                                    );
                                  }
                                }
                              : null,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      const PointsBadge(points: 25),
                    ],
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}

/// Hero card for Employee of the Month.
class _EmployeeOfTheMonthCard extends StatelessWidget {
  const _EmployeeOfTheMonthCard({required this.performer});
  final TopPerformer performer;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Container(
        decoration: BoxDecoration(
          gradient: AppColors.brandGradient,
          borderRadius: BorderRadius.circular(AppRadii.card),
        ),
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          children: [
            Row(
              children: [
                const Icon(Icons.emoji_events, color: AppColors.gold, size: 28),
                const SizedBox(width: AppSpacing.sm),
                Text(
                  'Employee of the Month',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        color: AppColors.white,
                      ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            Row(
              children: [
                CircleAvatar(
                  radius: 36,
                  backgroundImage: CachedNetworkImageProvider(performer.photoUrl),
                ),
                const SizedBox(width: AppSpacing.lg),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        performer.employeeName,
                        style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                              color: AppColors.white,
                              fontSize: 22,
                            ),
                      ),
                      Text(
                        '${performer.role} — ${performer.branch}',
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              color: AppColors.white.withValues(alpha: 0.85),
                            ),
                      ),
                      const SizedBox(height: AppSpacing.xs),
                      Text(
                        '${performer.monthlyPoints} pts this month',
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              color: AppColors.gold,
                            ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(
              performer.achievement,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.white.withValues(alpha: 0.9),
                    height: 1.5,
                  ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 350.ms).slideY(begin: 0.04, end: 0);
  }
}

/// A card for a top performer (ranks 2-5).
class _PerformerCard extends StatelessWidget {
  const _PerformerCard({required this.performer, required this.rank});
  final TopPerformer performer;
  final int rank;

  @override
  Widget build(BuildContext context) {
    return IdhCard(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              CircleAvatar(
                radius: 28,
                backgroundImage: CachedNetworkImageProvider(performer.photoUrl),
              ),
              if (rank <= 3)
                Positioned(
                  top: -6,
                  right: -6,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: AppColors.gold,
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.workspace_premium, size: 14, color: AppColors.white),
                  ),
                ),
            ],
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            performer.employeeName,
            style: Theme.of(context).textTheme.titleMedium,
            textAlign: TextAlign.center,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          Text(
            performer.branch,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppColors.textMuted,
                ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            '${performer.monthlyPoints} pts',
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: AppColors.brandCrimson,
                ),
          ),
        ],
      ),
    );
  }
}

String _formatTimeAgo(DateTime dateTime) {
  final diff = DateTime.now().difference(dateTime);
  if (diff.inMinutes < 1) return 'Just now';
  if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
  if (diff.inHours < 24) return '${diff.inHours}h ago';
  return DateFormat.MMMd().format(dateTime);
}
