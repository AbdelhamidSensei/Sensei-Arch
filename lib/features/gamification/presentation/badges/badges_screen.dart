import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/features/gamification/di/gamification_providers.dart';
import 'package:sensei/features/gamification/domain/model/badge_model.dart';

/// Badges screen — grid of 24 badges.
class BadgesScreen extends ConsumerWidget {
  const BadgesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final badgesAsync = ref.watch(badgesStreamProvider);

    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'Badges'),
      body: badgesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (_, _) => const Center(child: Text('Failed to load badges')),
        data: (badges) {
          final earned = badges.where((b) => b.isEarned).length;
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(AppSpacing.lg),
                child: Text(
                  '$earned / ${badges.length} earned',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ),
              ),
              Expanded(
                child: GridView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 4,
                    mainAxisSpacing: AppSpacing.md,
                    crossAxisSpacing: AppSpacing.md,
                  ),
                  itemCount: badges.length,
                  itemBuilder: (context, index) {
                    final badge = badges[index];
                    return _BadgeTile(badge: badge)
                        .animate()
                        .fadeIn(duration: 300.ms, delay: (40 * index).ms);
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _BadgeTile extends StatelessWidget {
  const _BadgeTile({required this.badge});
  final BadgeModel badge;

  @override
  Widget build(BuildContext context) {
    final tierColor = switch (badge.tier) {
      'gold' => AppColors.gold,
      'silver' => AppColors.silver,
      'bronze' => AppColors.bronze,
      _ => AppColors.textMuted,
    };

    return GestureDetector(
      onTap: () => _showDetail(context),
      child: Container(
        decoration: BoxDecoration(
          color: badge.isEarned
              ? tierColor.withValues(alpha: 0.1)
              : AppColors.surface,
          borderRadius: BorderRadius.circular(AppRadii.md),
          boxShadow: badge.isEarned
              ? [BoxShadow(color: tierColor.withValues(alpha: 0.2), blurRadius: 8)]
              : null,
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(
              _badgeIcon(badge.iconName),
              size: 32,
              color: badge.isEarned ? tierColor : AppColors.textMuted.withValues(alpha: 0.3),
            ),
            if (!badge.isEarned)
              Positioned(
                bottom: 4,
                right: 4,
                child: Icon(Icons.lock, size: 14, color: AppColors.textMuted.withValues(alpha: 0.5)),
              ),
          ],
        ),
      ),
    );
  }

  void _showDetail(BuildContext context) {
    final tierColor = switch (badge.tier) {
      'gold' => AppColors.gold,
      'silver' => AppColors.silver,
      'bronze' => AppColors.bronze,
      _ => AppColors.textMuted,
    };

    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(_badgeIcon(badge.iconName), size: 48, color: tierColor),
            const SizedBox(height: AppSpacing.md),
            Text(badge.name, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: AppSpacing.xs),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 2),
              decoration: BoxDecoration(
                color: tierColor.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                badge.tier.toUpperCase(),
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: tierColor,
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ),
            const SizedBox(height: AppSpacing.lg),
            Text(badge.description, style: Theme.of(context).textTheme.bodyLarge, textAlign: TextAlign.center),
            const SizedBox(height: AppSpacing.md),
            Text(
              'How to earn: ${badge.unlockRule}',
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.textMuted,
                    fontStyle: FontStyle.italic,
                  ),
              textAlign: TextAlign.center,
            ),
            if (badge.isEarned) ...[
              const SizedBox(height: AppSpacing.md),
              Text(
                'Earned!',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(color: AppColors.success),
              ),
            ],
            const SizedBox(height: AppSpacing.lg),
          ],
        ),
      ),
    );
  }
}

IconData _badgeIcon(String name) {
  return switch (name) {
    'footprint' => Icons.directions_walk,
    'edit_note' => Icons.edit_note,
    'handshake' => Icons.handshake,
    'article' => Icons.article,
    'event' => Icons.event,
    'poll' => Icons.poll,
    'wb_sunny' => Icons.wb_sunny,
    'explore' => Icons.explore,
    'self_improvement' => Icons.self_improvement,
    'menu_book' => Icons.menu_book,
    'volunteer_activism' => Icons.volunteer_activism,
    'library_books' => Icons.library_books,
    'groups' => Icons.groups,
    'record_voice_over' => Icons.record_voice_over,
    'local_fire_department' => Icons.local_fire_department,
    'star' => Icons.star,
    'spa' => Icons.spa,
    'auto_stories' => Icons.auto_stories,
    'military_tech' => Icons.military_tech,
    'workspace_premium' => Icons.workspace_premium,
    'diversity_3' => Icons.diversity_3,
    'whatshot' => Icons.whatshot,
    'emoji_events' => Icons.emoji_events,
    'diamond' => Icons.diamond,
    _ => Icons.shield,
  };
}
