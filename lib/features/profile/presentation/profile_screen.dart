// ═══════════════════════════════════════════════════════════════════
// FILE:     profile_screen.dart
// LAYER:    presentation
// PURPOSE:  User profile with stats, badges, activity, and settings.
//
// PLAIN ENGLISH:
//   Shows the employee's avatar, name, role, stats grid, badge
//   collection, recent activity, and settings/logout. Data is
//   hardcoded — wired to real providers in Phases 8-9.
//
// WHO CREATES ME:
//   StatefulShellRoute (bottom nav, branch 2).
//
// WHO USES ME:
//   Employee views their profile and stats.
//
// WHAT I TALK TO:
//   SignOutUseCase (logout), GoRouter, design system widgets.
// ═══════════════════════════════════════════════════════════════════

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/core/widgets/idh_card.dart';
import 'package:sensei/core/widgets/progress_pill.dart';
import 'package:sensei/core/widgets/section_header.dart';
import 'package:sensei/features/auth/di/auth_providers.dart';

/// The Profile tab screen.
class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'Profile'),
      body: ListView(
        padding: const EdgeInsets.only(bottom: AppSpacing.huge),
        children: [
          // ─── Profile header ──────────────────────────────────
          Padding(
            padding: const EdgeInsets.all(AppSpacing.xxl),
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 48,
                  backgroundImage: CachedNetworkImageProvider(
                    'https://i.pravatar.cc/300?img=12',
                  ),
                ),
                const SizedBox(height: AppSpacing.md),
                Text(
                  'Ahmed Hassan',
                  style: Theme.of(context).textTheme.headlineLarge,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  'HR Coordinator \u00B7 Maadi Branch',
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: AppColors.textSecondary,
                      ),
                ),
              ],
            ),
          ),

          // ─── Stats grid ──────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: AppSpacing.md,
              crossAxisSpacing: AppSpacing.md,
              childAspectRatio: 1.8,
              children: const [
                _StatCard(icon: Icons.star, label: 'Total Points', value: '1,247'),
                _StatCard(icon: Icons.trending_up, label: 'Level', value: '5'),
                _StatCard(icon: Icons.local_fire_department, label: 'Streak', value: '12 days'),
                _StatCard(icon: Icons.workspace_premium, label: 'Badges', value: '8/24'),
              ],
            ),
          ),

          const SizedBox(height: AppSpacing.lg),

          // ─── Progress to next level ──────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: IdhCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Progress to Level 6',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  const ProgressPill(value: 0.6),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    '747 / 1,250 XP',
                    style: Theme.of(context).textTheme.labelSmall,
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: AppSpacing.xxl),

          // ─── My Badges ───────────────────────────────────────
          SectionHeader(
            title: 'My Badges',
            trailing: 'See all',
            onTrailingTap: () => context.push('/badges'),
          ),
          const SizedBox(height: AppSpacing.sm),
          SizedBox(
            height: 80,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              itemCount: _badges.length,
              separatorBuilder: (_, _) =>
                  const SizedBox(width: AppSpacing.md),
              itemBuilder: (context, index) {
                final badge = _badges[index];
                return Column(
                  children: [
                    Container(
                      width: 48,
                      height: 48,
                      decoration: BoxDecoration(
                        color: badge.color.withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(badge.icon, color: badge.color, size: 24),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      badge.name,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            fontSize: 10,
                          ),
                    ),
                  ],
                );
              },
            ),
          ),

          const SizedBox(height: AppSpacing.xxl),

          // ─── Recent Activity ─────────────────────────────────
          SectionHeader(title: 'Recent Activity'),
          const SizedBox(height: AppSpacing.sm),
          ...List.generate(_recentActivity.length, (i) {
            final item = _recentActivity[i];
            return Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.xs,
              ),
              child: IdhCard(
                padding: const EdgeInsets.all(AppSpacing.md),
                child: Row(
                  children: [
                    Icon(item.icon, color: AppColors.brandCrimson, size: 20),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(item.title,
                              style: Theme.of(context).textTheme.bodyMedium),
                          Text(
                            item.time,
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall
                                ?.copyWith(color: AppColors.textMuted),
                          ),
                        ],
                      ),
                    ),
                    if (item.points > 0)
                      Text(
                        '+${item.points} pts',
                        style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              color: AppColors.brandCrimson,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                  ],
                ),
              ),
            );
          }),

          const SizedBox(height: AppSpacing.xxl),

          // ─── Settings ────────────────────────────────────────
          SectionHeader(title: 'Settings'),
          const SizedBox(height: AppSpacing.sm),
          ...[
            _SettingsItem(Icons.person_outline, 'Edit Profile'),
            _SettingsItem(Icons.notifications_outlined, 'Notifications'),
            _SettingsItem(Icons.language, 'Language (EN/AR)'),
            _SettingsItem(Icons.palette_outlined, 'Theme'),
          ].map((item) => Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg,
                  vertical: AppSpacing.xs,
                ),
                child: IdhCard(
                  onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('${item.label} coming soon')),
                  ),
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Row(
                    children: [
                      Icon(item.icon, color: AppColors.textSecondary),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Text(item.label,
                            style: Theme.of(context).textTheme.bodyLarge),
                      ),
                      const Icon(Icons.chevron_right,
                          color: AppColors.textMuted),
                    ],
                  ),
                ),
              )),

          // ─── Logout ──────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.xs,
            ),
            child: IdhCard(
              onTap: () async {
                await ref.read(signOutUseCaseProvider).call();
                if (context.mounted) context.go('/welcome');
              },
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Row(
                children: [
                  const Icon(Icons.logout, color: AppColors.danger),
                  const SizedBox(width: AppSpacing.md),
                  Text(
                    'Logout',
                    style: Theme.of(context)
                        .textTheme
                        .bodyLarge
                        ?.copyWith(color: AppColors.danger),
                  ),
                ],
              ),
            ),
          ),
        ]
            .animate(interval: 40.ms)
            .fadeIn(duration: 350.ms)
            .slideY(begin: 0.04, end: 0),
      ),
    );
  }
}

// ── Helper widgets and hardcoded data ───────────────────────────

class _StatCard extends StatelessWidget {
  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
  });
  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return IdhCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: AppColors.brandCrimson, size: 20),
          const SizedBox(height: AppSpacing.xs),
          Text(value, style: Theme.of(context).textTheme.titleLarge),
          Text(
            label,
            style: Theme.of(context)
                .textTheme
                .labelSmall
                ?.copyWith(color: AppColors.textMuted),
          ),
        ],
      ),
    );
  }
}

class _BadgeInfo {
  const _BadgeInfo(this.icon, this.name, this.color);
  final IconData icon;
  final String name;
  final Color color;
}

const _badges = [
  _BadgeInfo(Icons.emoji_emotions, 'Mindful', AppColors.moodGreat),
  _BadgeInfo(Icons.bolt, 'Fast Start', AppColors.gold),
  _BadgeInfo(Icons.favorite, 'Kind Heart', AppColors.brandRose),
  _BadgeInfo(Icons.school, 'Learner', AppColors.info),
  _BadgeInfo(Icons.groups, 'Team Player', AppColors.brandCrimson),
  _BadgeInfo(Icons.star, 'Top 10', AppColors.gold),
  _BadgeInfo(Icons.fitness_center, 'Wellness', AppColors.success),
  _BadgeInfo(Icons.auto_awesome, 'Innovator', AppColors.warning),
];

class _ActivityItem {
  const _ActivityItem(this.icon, this.title, this.time, this.points);
  final IconData icon;
  final String title;
  final String time;
  final int points;
}

const _recentActivity = [
  _ActivityItem(Icons.mood, 'Logged mood: Great', '2 hours ago', 10),
  _ActivityItem(Icons.edit_note, 'Saved journal entry', 'Yesterday', 15),
  _ActivityItem(Icons.emoji_events, 'Completed: Read newsletter', 'Yesterday', 5),
  _ActivityItem(Icons.celebration, 'Earned badge: Mindful Beginner', '3 days ago', 0),
];

class _SettingsItem {
  const _SettingsItem(this.icon, this.label);
  final IconData icon;
  final String label;
}
