import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/core/widgets/idh_card.dart';
import 'package:sensei/features/gamification/di/gamification_providers.dart';

/// Leaderboard screen with top 3 podium and ranked list.
class LeaderboardScreen extends ConsumerWidget {
  const LeaderboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final pointsAsync = ref.watch(pointsStreamProvider);
    final myPoints = pointsAsync.valueOrNull?.totalPoints ?? 0;

    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'Leaderboard'),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 100),
        children: [
          const SizedBox(height: AppSpacing.lg),
          // ─── Top 3 podium ───────────────────────────────
          _Podium(),
          const SizedBox(height: AppSpacing.xxl),
          // ─── Rank 4-10 ──────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: Text('Rankings', style: Theme.of(context).textTheme.titleLarge),
          ),
          const SizedBox(height: AppSpacing.sm),
          ..._leaderboardData.skip(3).toList().asMap().entries.map((e) {
            final entry = e.value;
            return Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.xs,
              ),
              child: IdhCard(
                child: Row(
                  children: [
                    SizedBox(
                      width: 32,
                      child: Text(
                        '#${e.key + 4}',
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              color: AppColors.textMuted,
                            ),
                      ),
                    ),
                    CircleAvatar(
                      radius: 20,
                      backgroundImage: CachedNetworkImageProvider(entry.avatarUrl),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(entry.name, style: Theme.of(context).textTheme.titleMedium),
                          Text(entry.branch, style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.textMuted)),
                        ],
                      ),
                    ),
                    Text(
                      '${entry.points} pts',
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            color: AppColors.brandCrimson,
                          ),
                    ),
                  ],
                ),
              ),
            ).animate().fadeIn(duration: 350.ms, delay: (60 * e.key).ms);
          }),
        ],
      ),
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: AppColors.surfaceCard,
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 8, offset: const Offset(0, -2))],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.emoji_events, color: AppColors.brandCrimson),
            const SizedBox(width: AppSpacing.sm),
            Text(
              'Your rank: #14 · $myPoints pts · Keep going!',
              style: Theme.of(context).textTheme.titleMedium,
            ),
          ],
        ),
      ),
    );
  }
}

class _Podium extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final top3 = _leaderboardData.take(3).toList();
    // Display order: 2nd, 1st, 3rd
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        _PodiumSlot(entry: top3[1], rank: 2, height: 100, color: AppColors.silver),
        const SizedBox(width: AppSpacing.sm),
        _PodiumSlot(entry: top3[0], rank: 1, height: 130, color: AppColors.gold),
        const SizedBox(width: AppSpacing.sm),
        _PodiumSlot(entry: top3[2], rank: 3, height: 80, color: AppColors.bronze),
      ],
    ).animate().fadeIn(duration: 500.ms).slideY(begin: 0.08, end: 0);
  }
}

class _PodiumSlot extends StatelessWidget {
  const _PodiumSlot({required this.entry, required this.rank, required this.height, required this.color});
  final _LeaderEntry entry;
  final int rank;
  final double height;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (rank == 1)
          const Icon(Icons.workspace_premium, color: AppColors.gold, size: 28),
        CircleAvatar(
          radius: rank == 1 ? 36 : 28,
          backgroundImage: CachedNetworkImageProvider(entry.avatarUrl),
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(entry.name.split(' ').first, style: Theme.of(context).textTheme.labelLarge),
        Text('${entry.points} pts', style: Theme.of(context).textTheme.labelSmall?.copyWith(color: AppColors.brandCrimson)),
        const SizedBox(height: AppSpacing.xs),
        Container(
          width: 80,
          height: height,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.2),
            borderRadius: const BorderRadius.vertical(top: Radius.circular(AppRadii.sm)),
          ),
          alignment: Alignment.center,
          child: Text(
            '#$rank',
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w800,
                ),
          ),
        ),
      ],
    );
  }
}

class _LeaderEntry {
  const _LeaderEntry(this.name, this.branch, this.points, this.avatarUrl);
  final String name;
  final String branch;
  final int points;
  final String avatarUrl;
}

const _leaderboardData = [
  _LeaderEntry('Mariam Adel', 'Maadi', 2450, 'https://i.pravatar.cc/300?img=5'),
  _LeaderEntry('Youssef Ibrahim', 'Heliopolis', 2180, 'https://i.pravatar.cc/300?img=8'),
  _LeaderEntry('Nour El-Sayed', 'Alexandria', 2050, 'https://i.pravatar.cc/300?img=9'),
  _LeaderEntry('Karim Mostafa', 'Zagazig', 1920, 'https://i.pravatar.cc/300?img=11'),
  _LeaderEntry('Salma Abdelrahman', 'New Cairo', 1870, 'https://i.pravatar.cc/300?img=16'),
  _LeaderEntry('Ahmed Hassan', 'Maadi', 1650, 'https://i.pravatar.cc/300?img=3'),
  _LeaderEntry('Yara Fahmy', 'HQ', 1520, 'https://i.pravatar.cc/300?img=25'),
  _LeaderEntry('Heba Anwar', 'Mansoura', 1480, 'https://i.pravatar.cc/300?img=20'),
  _LeaderEntry('Omar Khalil', '6th October', 1350, 'https://i.pravatar.cc/300?img=12'),
  _LeaderEntry('Tarek Sobhy', 'HQ', 1200, 'https://i.pravatar.cc/300?img=33'),
];
