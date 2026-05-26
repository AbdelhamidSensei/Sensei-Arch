import 'package:sensei/features/gamification/domain/model/badge_model.dart';
import 'package:sensei/features/gamification/domain/model/mission.dart';
import 'package:sensei/features/gamification/domain/model/points_state.dart';

/// Contract for gamification data.
abstract class GamificationRepository {
  /// Watches missions merged with progress data.
  Stream<List<Mission>> watchMissions();

  /// Watches badges merged with earned status.
  Stream<List<BadgeModel>> watchBadges();

  /// Watches the current points/level/streak state.
  Stream<PointsState> watchPoints();

  /// Completes a mission step, awards points, checks badges.
  Future<void> completeMission(int missionId);

  /// Adds points and updates streak. Returns new total.
  Future<int> addPoints(int amount, {required String reason});

  /// Checks and unlocks any badges that meet their conditions.
  Future<void> checkAndUnlockBadges();
}
