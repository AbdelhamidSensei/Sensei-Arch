// ═══════════════════════════════════════════════════════════════════
// FILE:     dashboard_screen.dart
// LAYER:    presentation
// PURPOSE:  The main dashboard — the first thing stakeholders see
//           after sign-in. 6-tile module grid, featured carousel,
//           top performers row.
//
// PLAIN ENGLISH:
//   The app's "home base" with the 6 module tiles, a featured carousel,
//   and a top performers section. Everything is branded and tappable.
//   Module tiles route to hub screens (or ComingSoonCard until built).
//
// WHO CREATES ME:
//   StatefulShellRoute (bottom nav, branch 1).
//
// WHO USES ME:
//   Default landing screen after sign-in.
//
// WHAT I TALK TO:
//   GoRouter (navigation), design system widgets.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/core/widgets/idh_text_field.dart';
import 'package:sensei/core/widgets/module_tile.dart';
import 'package:sensei/core/widgets/section_header.dart';

/// The main dashboard screen with module grid and featured content.
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: IdhAppBar.surface(
        centerTitle: false,
        titleWidget: Row(
          children: [
            Image.asset(
              'assets/images/idh_logo.png',
              width: 32,
              height: 32,
              errorBuilder: (_, _, _) => const Icon(
                Icons.local_hospital,
                size: 28,
                color: AppColors.brandCrimson,
              ),
            ),
            const SizedBox(width: AppSpacing.sm),
            Text(
              'Hello, Ahmed \u{1F44B}',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ],
        ),
        actions: [
          // Notification bell with badge
          IconButton(
            onPressed: () => context.push('/notifications'),
            icon: Badge(
              label: const Text('3'),
              backgroundColor: AppColors.brandCrimson,
              child: const Icon(Icons.notifications_outlined),
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.only(bottom: AppSpacing.huge),
        children: [
          // ─── Search bar (decorative) ─────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.sm,
            ),
            child: GestureDetector(
              onTap: () => ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Search coming soon')),
              ),
              child: const AbsorbPointer(
                child: IdhTextField(
                  hint: 'Search modules, people, events...',
                  prefixIcon: Icons.search,
                ),
              ),
            ),
          ),

          const SizedBox(height: AppSpacing.sm),

          // ─── 2x3 Module Grid ─────────────────────────────────
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
            child: GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: AppSpacing.md,
              crossAxisSpacing: AppSpacing.md,
              childAspectRatio: 1.15,
              children: [
                ModuleTile(
                  icon: Icons.groups,
                  title: 'IDH Community',
                  accentColor: AppColors.brandCrimson,
                  onTap: () => context.push('/community'),
                ),
                ModuleTile(
                  icon: Icons.forum,
                  title: 'Feedback & Interaction',
                  accentColor: AppColors.brandRose,
                  onTap: () => context.push('/feedback'),
                ),
                ModuleTile(
                  icon: Icons.support_agent,
                  title: 'Services & Assistance',
                  accentColor: AppColors.info,
                  onTap: () => context.push('/services'),
                ),
                ModuleTile(
                  icon: Icons.folder_special,
                  title: 'Tools & Directories',
                  accentColor: AppColors.warning,
                  onTap: () => context.push('/tools'),
                ),
                ModuleTile(
                  icon: Icons.sports_esports,
                  title: 'IDH Fun Hub',
                  accentColor: AppColors.success,
                  onTap: () => context.push('/fun-hub'),
                ),
                ModuleTile(
                  icon: Icons.emoji_events,
                  title: 'Missions & Rewards',
                  accentColor: AppColors.gold,
                  onTap: () => context.push('/missions'),
                ),
              ]
                  .animate(interval: 60.ms)
                  .fadeIn(duration: 350.ms)
                  .slideY(begin: 0.04, end: 0),
            ),
          ),

          const SizedBox(height: AppSpacing.xxl),

          // ─── Featured carousel ───────────────────────────────
          SectionHeader(
            title: 'Featured',
            trailing: 'See all',
            onTrailingTap: () => context.push('/community'),
          ),
          const SizedBox(height: AppSpacing.sm),
          SizedBox(
            height: 180,
            child: PageView.builder(
              controller: PageController(viewportFraction: 0.88),
              itemCount: _featuredItems.length,
              itemBuilder: (context, index) {
                final item = _featuredItems[index];
                return Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.xs,
                  ),
                  child: GestureDetector(
                    onTap: () => context.push('/community/newsletters/${index + 1}'),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(AppRadii.card),
                        image: DecorationImage(
                          image: NetworkImage(item.imageUrl),
                          fit: BoxFit.cover,
                        ),
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(AppRadii.card),
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withValues(alpha: 0.7),
                            ],
                          ),
                        ),
                        padding: const EdgeInsets.all(AppSpacing.lg),
                        alignment: Alignment.bottomLeft,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              item.title,
                              style: Theme.of(context)
                                  .textTheme
                                  .titleMedium
                                  ?.copyWith(color: AppColors.white),
                            ),
                            const SizedBox(height: AppSpacing.xs),
                            Text(
                              item.subtitle,
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyMedium
                                  ?.copyWith(
                                    color:
                                        AppColors.white.withValues(alpha: 0.85),
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          const SizedBox(height: AppSpacing.xxl),

          // ─── Top Performers ──────────────────────────────────
          SectionHeader(
            title: 'Top Performers',
            trailing: 'See all',
            onTrailingTap: () => context.push('/community/recognition'),
          ),
          const SizedBox(height: AppSpacing.sm),
          SizedBox(
            height: 110,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding:
                  const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
              itemCount: _topPerformers.length,
              separatorBuilder: (_, _) =>
                  const SizedBox(width: AppSpacing.md),
              itemBuilder: (context, index) {
                final performer = _topPerformers[index];
                return Column(
                  children: [
                    CircleAvatar(
                      radius: 32,
                      backgroundImage:
                          NetworkImage(performer.avatarUrl),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      performer.name,
                      style: Theme.of(context).textTheme.labelSmall,
                    ),
                    Text(
                      performer.branch,
                      style: Theme.of(context)
                          .textTheme
                          .labelSmall
                          ?.copyWith(
                            color: AppColors.textMuted,
                            fontSize: 10,
                          ),
                    ),
                  ],
                );
              },
            ),
          ),
        ]
            .animate()
            .fadeIn(duration: 350.ms)
            .slideY(begin: 0.04, end: 0),
      ),
    );
  }
}

// ── Hardcoded data (replaced by real providers in later phases) ──

class _FeaturedItem {
  const _FeaturedItem(this.title, this.subtitle, this.imageUrl);
  final String title;
  final String subtitle;
  final String imageUrl;
}

const _featuredItems = [
  _FeaturedItem(
    'New Branch Opening in Mansoura',
    'Join the celebration on Jan 15th',
    'https://images.unsplash.com/photo-1519494026892-80bbd2d6fd0d?w=600',
  ),
  _FeaturedItem(
    'Health Awareness Campaign',
    'Free checkups for all employees this month',
    'https://images.unsplash.com/photo-1576091160399-112ba8d25d1d?w=600',
  ),
  _FeaturedItem(
    'Q4 Results Celebration',
    'IDH hits record revenue — thank you!',
    'https://images.unsplash.com/photo-1552664730-d307ca884978?w=600',
  ),
  _FeaturedItem(
    'Leadership Development Program',
    'Applications open for the 2026 cohort',
    'https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?w=600',
  ),
];

class _Performer {
  const _Performer(this.name, this.branch, this.avatarUrl);
  final String name;
  final String branch;
  final String avatarUrl;
}

const _topPerformers = [
  _Performer('Mariam Adel', 'Maadi', 'https://i.pravatar.cc/300?img=5'),
  _Performer('Youssef Ibrahim', 'Heliopolis', 'https://i.pravatar.cc/300?img=8'),
  _Performer('Nour El-Sayed', 'Nasr City', 'https://i.pravatar.cc/300?img=9'),
  _Performer('Omar Khalil', '6th Oct', 'https://i.pravatar.cc/300?img=11'),
  _Performer('Salma Abdel', 'New Cairo', 'https://i.pravatar.cc/300?img=16'),
];
