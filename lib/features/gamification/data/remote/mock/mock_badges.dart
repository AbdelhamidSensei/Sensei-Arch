import 'package:sensei/features/gamification/domain/model/badge_model.dart';

/// Static catalogue of 24 badges across bronze/silver/gold tiers.
abstract final class MockBadges {
  static List<BadgeModel> get all => const [
    // ── Bronze (8) ────────────────────────────────────────
    BadgeModel(id: 1, name: 'First Steps', description: 'Logged your very first mood.', iconName: 'footprint', tier: 'bronze', unlockRule: 'Log mood 1 time'),
    BadgeModel(id: 2, name: 'Storyteller', description: 'Wrote your first journal entry.', iconName: 'edit_note', tier: 'bronze', unlockRule: 'Write 1 journal entry'),
    BadgeModel(id: 3, name: 'Team Player', description: 'Sent your first shout-out.', iconName: 'handshake', tier: 'bronze', unlockRule: 'Send 1 shout-out'),
    BadgeModel(id: 4, name: 'News Reader', description: 'Read your first newsletter.', iconName: 'article', tier: 'bronze', unlockRule: 'Read 1 newsletter'),
    BadgeModel(id: 5, name: 'Event Goer', description: 'RSVP\'d to your first event.', iconName: 'event', tier: 'bronze', unlockRule: 'RSVP to 1 event'),
    BadgeModel(id: 6, name: 'Survey Star', description: 'Completed your first survey.', iconName: 'poll', tier: 'bronze', unlockRule: 'Complete 1 survey'),
    BadgeModel(id: 7, name: 'Early Bird', description: 'Logged mood before 9 AM.', iconName: 'wb_sunny', tier: 'bronze', unlockRule: 'Log mood before 9 AM'),
    BadgeModel(id: 8, name: 'Explorer', description: 'Visited every section of the app.', iconName: 'explore', tier: 'bronze', unlockRule: 'Open all 6 dashboard modules'),

    // ── Silver (8) ────────────────────────────────────────
    BadgeModel(id: 9, name: 'Mindful Week', description: 'Logged mood 7 days in a row.', iconName: 'self_improvement', tier: 'silver', unlockRule: 'Log mood 7 consecutive days'),
    BadgeModel(id: 10, name: 'Thoughtful Writer', description: 'Wrote 10 journal entries.', iconName: 'menu_book', tier: 'silver', unlockRule: 'Write 10 journal entries'),
    BadgeModel(id: 11, name: 'Recognition Hero', description: 'Sent 10 shout-outs.', iconName: 'volunteer_activism', tier: 'silver', unlockRule: 'Send 10 shout-outs'),
    BadgeModel(id: 12, name: 'Informed Employee', description: 'Read 20 newsletters.', iconName: 'library_books', tier: 'silver', unlockRule: 'Read 20 newsletters'),
    BadgeModel(id: 13, name: 'Social Butterfly', description: 'Attended 5 events.', iconName: 'groups', tier: 'silver', unlockRule: 'RSVP to 5 events'),
    BadgeModel(id: 14, name: 'Voice of IDH', description: 'Completed 5 surveys.', iconName: 'record_voice_over', tier: 'silver', unlockRule: 'Complete 5 surveys'),
    BadgeModel(id: 15, name: 'Streak Master', description: 'Maintained a 14-day streak.', iconName: 'local_fire_department', tier: 'silver', unlockRule: '14-day activity streak'),
    BadgeModel(id: 16, name: 'Rising Star', description: 'Reached Level 3.', iconName: 'star', tier: 'silver', unlockRule: 'Reach Level 3'),

    // ── Gold (8) ──────────────────────────────────────────
    BadgeModel(id: 17, name: 'Mindful Month', description: 'Logged mood 30 days in a row.', iconName: 'spa', tier: 'gold', unlockRule: 'Log mood 30 consecutive days'),
    BadgeModel(id: 18, name: 'Author', description: 'Wrote 50 journal entries.', iconName: 'auto_stories', tier: 'gold', unlockRule: 'Write 50 journal entries'),
    BadgeModel(id: 19, name: 'Recognition Champion', description: 'Sent 50 shout-outs.', iconName: 'military_tech', tier: 'gold', unlockRule: 'Send 50 shout-outs'),
    BadgeModel(id: 20, name: 'IDH Ambassador', description: 'Read every newsletter for 3 months.', iconName: 'workspace_premium', tier: 'gold', unlockRule: 'Read 50 newsletters'),
    BadgeModel(id: 21, name: 'Community Leader', description: 'Attended 15 events.', iconName: 'diversity_3', tier: 'gold', unlockRule: 'RSVP to 15 events'),
    BadgeModel(id: 22, name: 'Streak Legend', description: 'Maintained a 30-day streak.', iconName: 'whatshot', tier: 'gold', unlockRule: '30-day activity streak'),
    BadgeModel(id: 23, name: 'Point Master', description: 'Earned 5,000 total points.', iconName: 'emoji_events', tier: 'gold', unlockRule: 'Earn 5,000 points'),
    BadgeModel(id: 24, name: 'IDH Legend', description: 'Reached Level 10.', iconName: 'diamond', tier: 'gold', unlockRule: 'Reach Level 10'),
  ];
}
