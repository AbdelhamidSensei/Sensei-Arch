import 'package:sensei/features/gamification/domain/model/mission.dart';

/// Static catalogue of 15 missions.
abstract final class MockMissions {
  static List<Mission> get all => const [
    // ── Daily ─────────────────────────────────────────────
    Mission(id: 1, title: 'Log Your Mood', description: 'Check in with how you\'re feeling today.', category: 'daily', targetProgress: 1, rewardPoints: 10, iconName: 'mood'),
    Mission(id: 2, title: 'Write a Reflection', description: 'Journal one thought or gratitude.', category: 'daily', targetProgress: 1, rewardPoints: 15, iconName: 'edit_note'),
    Mission(id: 3, title: 'Read a Newsletter', description: 'Stay informed — open any newsletter article.', category: 'daily', targetProgress: 1, rewardPoints: 5, iconName: 'article'),
    Mission(id: 4, title: 'Send a Shout-out', description: 'Recognize a colleague who made your day better.', category: 'daily', targetProgress: 1, rewardPoints: 25, iconName: 'celebration'),
    Mission(id: 5, title: 'Hydration Check', description: 'Log that you drank 8 glasses of water.', category: 'daily', targetProgress: 1, rewardPoints: 5, iconName: 'water_drop'),

    // ── Weekly ────────────────────────────────────────────
    Mission(id: 6, title: 'Log Mood 7 Days', description: 'Build a habit — log your mood every day this week.', category: 'weekly', targetProgress: 7, rewardPoints: 50, iconName: 'calendar_month'),
    Mission(id: 7, title: 'Read 5 Newsletters', description: 'Stay on top of IDH news.', category: 'weekly', targetProgress: 5, rewardPoints: 30, iconName: 'library_books'),
    Mission(id: 8, title: 'RSVP to an Event', description: 'Sign up for an upcoming company event.', category: 'weekly', targetProgress: 1, rewardPoints: 10, iconName: 'event_available'),
    Mission(id: 9, title: 'Send 3 Shout-outs', description: 'Spread positivity across the team.', category: 'weekly', targetProgress: 3, rewardPoints: 50, iconName: 'volunteer_activism'),
    Mission(id: 10, title: 'Complete a Survey', description: 'Your voice matters — finish one feedback survey.', category: 'weekly', targetProgress: 1, rewardPoints: 50, iconName: 'poll'),

    // ── All-Time ──────────────────────────────────────────
    Mission(id: 11, title: 'First Mood Log', description: 'Log your very first mood entry.', category: 'all-time', targetProgress: 1, rewardPoints: 20, iconName: 'emoji_emotions'),
    Mission(id: 12, title: 'Journal 10 Reflections', description: 'Write 10 journal entries over time.', category: 'all-time', targetProgress: 10, rewardPoints: 100, iconName: 'menu_book'),
    Mission(id: 13, title: 'Send 25 Shout-outs', description: 'Become a recognition champion.', category: 'all-time', targetProgress: 25, rewardPoints: 200, iconName: 'military_tech'),
    Mission(id: 14, title: 'Attend 5 Events', description: 'RSVP to and attend 5 company events.', category: 'all-time', targetProgress: 5, rewardPoints: 150, iconName: 'groups'),
    Mission(id: 15, title: 'Reach Level 5', description: 'Earn enough points to reach Level 5.', category: 'all-time', targetProgress: 1, rewardPoints: 300, iconName: 'workspace_premium'),
  ];
}
