// ═══════════════════════════════════════════════════════════════════
// FILE:     notifications_screen.dart
// LAYER:    presentation
// PURPOSE:  Notification list with 15 hardcoded items mixing various
//           types: newsletters, missions, recognition, surveys, etc.
//
// PLAIN ENGLISH:
//   Shows a list of 15 notification items. Each has an icon, title,
//   subtitle, time-ago string, and read/unread state. Tapping marks
//   as read and navigates to the relevant route. Pull-to-refresh
//   adds a 500ms delay and resets unread state.
//
// WHO CREATES ME:
//   GoRouter at /notifications.
//
// WHO USES ME:
//   Dashboard notification bell navigates here.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';

/// Notifications screen — list of mixed notification types.
class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key});

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  late final List<bool> _read;

  @override
  void initState() {
    super.initState();
    _read = List.generate(
      _notifications.length,
      (i) => _notifications[i].initiallyRead,
    );
  }

  Future<void> _refresh() async {
    await Future<void>.delayed(const Duration(milliseconds: 500));
    setState(() {
      for (int i = 0; i < _read.length; i++) {
        _read[i] = _notifications[i].initiallyRead;
      }
    });
  }

  void _onTap(int index) {
    setState(() => _read[index] = true);
    final route = _notifications[index].route;
    if (route != null) {
      context.push(route);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: IdhAppBar.surface(
        title: 'Notifications',
        actions: [
          TextButton(
            onPressed: () => setState(() {
              for (int i = 0; i < _read.length; i++) {
                _read[i] = true;
              }
            }),
            child: Text(
              'Mark all read',
              style: Theme.of(context)
                  .textTheme
                  .labelLarge
                  ?.copyWith(color: AppColors.brandCrimson),
            ),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        color: AppColors.brandCrimson,
        child: ListView.builder(
          padding: const EdgeInsets.only(bottom: AppSpacing.huge),
          itemCount: _notifications.length,
          itemBuilder: (context, index) {
            final notif = _notifications[index];
            final isRead = _read[index];

            return InkWell(
              onTap: () => _onTap(index),
              child: Container(
                color: isRead
                    ? Colors.transparent
                    : AppColors.accentSoftBg.withValues(alpha: 0.5),
                padding: const EdgeInsets.symmetric(
                  horizontal: AppSpacing.lg,
                  vertical: AppSpacing.md,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Icon
                    Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: notif.color.withValues(alpha: 0.12),
                        borderRadius:
                            BorderRadius.circular(AppRadii.sm),
                      ),
                      child:
                          Icon(notif.icon, color: notif.color, size: 20),
                    ),
                    const SizedBox(width: AppSpacing.md),

                    // Content
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            notif.title,
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(
                                  fontWeight: isRead
                                      ? FontWeight.w500
                                      : FontWeight.w700,
                                ),
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            notif.subtitle,
                            style: Theme.of(context)
                                .textTheme
                                .bodyMedium
                                ?.copyWith(
                                    color: AppColors.textSecondary),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            notif.timeAgo,
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall
                                ?.copyWith(color: AppColors.textMuted),
                          ),
                        ],
                      ),
                    ),

                    // Unread dot
                    if (!isRead)
                      Container(
                        width: 10,
                        height: 10,
                        margin:
                            const EdgeInsets.only(top: AppSpacing.xs),
                        decoration: const BoxDecoration(
                          color: AppColors.brandCrimson,
                          shape: BoxShape.circle,
                        ),
                      ),
                  ],
                ),
              ),
            ).animate().fadeIn(
                  duration: 350.ms,
                  delay: (40 * index).ms,
                );
          },
        ),
      ),
    );
  }
}

// ── Notification data ───────────────────────────────────────────

class _NotificationItem {
  const _NotificationItem({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.timeAgo,
    required this.color,
    this.route,
    this.initiallyRead = false,
  });
  final IconData icon;
  final String title;
  final String subtitle;
  final String timeAgo;
  final Color color;
  final String? route;
  final bool initiallyRead;
}

const _notifications = [
  _NotificationItem(
    icon: Icons.article,
    title: 'New Newsletter Published',
    subtitle:
        'Health Awareness Campaign 2026 — free checkups for all employees this month.',
    timeAgo: '12 minutes ago',
    color: AppColors.brandCrimson,
    route: '/community/newsletters',
  ),
  _NotificationItem(
    icon: Icons.emoji_events,
    title: 'Mission Completed!',
    subtitle: 'You completed "Log your mood 5 days in a row". +50 pts earned!',
    timeAgo: '1 hour ago',
    color: AppColors.gold,
    route: '/missions',
  ),
  _NotificationItem(
    icon: Icons.star,
    title: 'You received a Shout-Out!',
    subtitle:
        'Mariam Adel recognized you: "Amazing teamwork on the Mansoura launch!"',
    timeAgo: '2 hours ago',
    color: AppColors.brandRose,
    route: '/community/recognition',
  ),
  _NotificationItem(
    icon: Icons.poll,
    title: 'New Survey Available',
    subtitle:
        'Q2 Employee Satisfaction Survey — your feedback shapes IDH policies.',
    timeAgo: '3 hours ago',
    color: AppColors.info,
    route: '/feedback/surveys',
    initiallyRead: true,
  ),
  _NotificationItem(
    icon: Icons.mood,
    title: 'Mood Reminder',
    subtitle: 'How are you feeling today? Log your mood to maintain your streak.',
    timeAgo: '5 hours ago',
    color: AppColors.moodGood,
    route: '/home',
  ),
  _NotificationItem(
    icon: Icons.military_tech,
    title: 'Badge Unlocked!',
    subtitle: 'You earned the "Community Champion" badge for 10 shout-outs sent.',
    timeAgo: '8 hours ago',
    color: AppColors.gold,
    route: '/badges',
  ),
  _NotificationItem(
    icon: Icons.event,
    title: 'Event Tomorrow',
    subtitle:
        'Quarterly Town Hall at HQ Auditorium — 10:00 AM. Do not forget to RSVP!',
    timeAgo: '1 day ago',
    color: AppColors.info,
    route: '/community/events',
    initiallyRead: true,
  ),
  _NotificationItem(
    icon: Icons.article,
    title: 'Newsletter: Q4 Results',
    subtitle: 'IDH hits record revenue of EGP 2.8 billion. Read the full story.',
    timeAgo: '1 day ago',
    color: AppColors.brandCrimson,
    route: '/community/newsletters',
    initiallyRead: true,
  ),
  _NotificationItem(
    icon: Icons.bolt,
    title: 'Daily Boost Streak!',
    subtitle: 'You have maintained a 7-day Daily Boost streak. Keep it going!',
    timeAgo: '2 days ago',
    color: AppColors.warning,
    route: '/fun-hub/daily-boost',
    initiallyRead: true,
  ),
  _NotificationItem(
    icon: Icons.person_add,
    title: 'Referral Status Update',
    subtitle:
        'Your referral for Youssef Ibrahim (Lab Technician) is under review.',
    timeAgo: '2 days ago',
    color: AppColors.success,
    route: '/tools/referrals',
    initiallyRead: true,
  ),
  _NotificationItem(
    icon: Icons.school,
    title: 'New Course Available',
    subtitle: 'Digital Transformation in Healthcare — enroll now in the Learning hub.',
    timeAgo: '3 days ago',
    color: AppColors.info,
    route: '/tools/learning',
    initiallyRead: true,
  ),
  _NotificationItem(
    icon: Icons.record_voice_over,
    title: 'CEO Message',
    subtitle:
        'Mohamed El-Rashidi shared a new message about the 2026 expansion plan.',
    timeAgo: '3 days ago',
    color: AppColors.brandWine,
    route: '/community/management-voice',
    initiallyRead: true,
  ),
  _NotificationItem(
    icon: Icons.quiz,
    title: 'Trivia Challenge',
    subtitle:
        'New weekly trivia is live! Test your knowledge and earn up to 40 pts.',
    timeAgo: '4 days ago',
    color: AppColors.success,
    route: '/fun-hub/trivia',
    initiallyRead: true,
  ),
  _NotificationItem(
    icon: Icons.favorite,
    title: 'Core Values Week',
    subtitle: 'Take the Core Values Quiz and earn 30 bonus points this week.',
    timeAgo: '5 days ago',
    color: AppColors.brandCrimson,
    route: '/community/core-values',
    initiallyRead: true,
  ),
  _NotificationItem(
    icon: Icons.spa,
    title: 'Wellbeing Tip',
    subtitle:
        'New article: Sleep Quality for Night-Shift Workers. Read it in Wellbeing.',
    timeAgo: '1 week ago',
    color: AppColors.brandRose,
    route: '/feedback/wellbeing',
    initiallyRead: true,
  ),
];
