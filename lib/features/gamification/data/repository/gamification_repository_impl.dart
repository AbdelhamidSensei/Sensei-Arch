import 'package:drift/drift.dart';

import 'package:sensei/core/database/app_database.dart';
import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/features/gamification/data/local/dao/gamification_dao.dart';
import 'package:sensei/features/gamification/data/remote/mock/mock_badges.dart';
import 'package:sensei/features/gamification/data/remote/mock/mock_missions.dart';
import 'package:sensei/features/gamification/domain/model/badge_model.dart';
import 'package:sensei/features/gamification/domain/model/mission.dart';
import 'package:sensei/features/gamification/domain/model/points_state.dart';
import 'package:sensei/features/gamification/domain/repository/gamification_repository.dart';

/// Points required per level: level N requires N*100 cumulative points.
int _pointsForLevel(int level) => level * 100;

/// Implementation of the gamification repository.
class GamificationRepositoryImpl implements GamificationRepository {
  GamificationRepositoryImpl({
    required GamificationDao dao,
    required AppLogger logger,
  })  : _dao = dao,
        _logger = logger;

  static const _kName = 'GamificationRepositoryImpl';
  final GamificationDao _dao;
  final AppLogger _logger;

  @override
  Stream<List<Mission>> watchMissions() {
    return _dao.watchAllMissionProgress().map((progressList) {
      final progressMap = {for (final p in progressList) p.missionId: p};
      return MockMissions.all.map((m) {
        final p = progressMap[m.id];
        return m.copyWith(
          currentProgress: p?.currentProgress ?? 0,
          completedAt: p?.completedAt,
        );
      }).toList();
    });
  }

  @override
  Stream<List<BadgeModel>> watchBadges() {
    return _dao.watchEarnedBadges().map((earnedList) {
      final earnedMap = {for (final e in earnedList) e.badgeId: e};
      return MockBadges.all.map((b) {
        final earned = earnedMap[b.id];
        return b.copyWith(
          isEarned: earned != null,
          earnedAt: earned?.earnedAt,
        );
      }).toList();
    });
  }

  @override
  Stream<PointsState> watchPoints() {
    return _dao.watchPoints().map((row) {
      if (row == null) return const PointsState();
      final total = row.totalPoints;
      var level = 1;
      var cumulative = 0;
      while (cumulative + _pointsForLevel(level) <= total) {
        cumulative += _pointsForLevel(level);
        level++;
      }
      final nextLevelPts = _pointsForLevel(level);
      final progress = nextLevelPts > 0
          ? ((total - cumulative) / nextLevelPts).clamp(0.0, 1.0)
          : 0.0;
      return PointsState(
        totalPoints: total,
        level: level,
        levelProgress: progress,
        streakDays: row.streakDays,
      );
    });
  }

  @override
  Future<void> completeMission(int missionId) async {
    _logger.d('completeMission($missionId)', repository: _kName);
    final catalogue = MockMissions.all.firstWhere((m) => m.id == missionId);
    final existing = await _dao.getMissionProgress(missionId);
    final current = (existing?.currentProgress ?? 0) + 1;
    final completed = current >= catalogue.targetProgress;

    await _dao.upsertMissionProgress(
      MissionProgressTableCompanion(
        missionId: Value(missionId),
        currentProgress: Value(current),
        completedAt: completed ? Value(DateTime.now()) : const Value.absent(),
      ),
    );

    if (completed && existing?.completedAt == null) {
      await addPoints(catalogue.rewardPoints, reason: 'mission_complete');
    }
  }

  @override
  Future<int> addPoints(int amount, {required String reason}) async {
    _logger.d('addPoints($amount, reason=$reason)', repository: _kName);
    final current = await _dao.getPoints();
    final oldTotal = current?.totalPoints ?? 0;
    final newTotal = oldTotal + amount;

    // Streak logic
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final lastActive = current?.lastActiveDate;
    int streak = current?.streakDays ?? 0;

    if (lastActive != null) {
      final lastDay = DateTime(lastActive.year, lastActive.month, lastActive.day);
      final diff = today.difference(lastDay).inDays;
      if (diff == 1) {
        streak++;
      } else if (diff > 1) {
        streak = 1;
      }
      // diff == 0 → same day, no change
    } else {
      streak = 1;
    }

    await _dao.upsertPoints(
      PointsTableCompanion(
        totalPoints: Value(newTotal),
        streakDays: Value(streak),
        lastActiveDate: Value(today),
      ),
    );

    await checkAndUnlockBadges();
    return newTotal;
  }

  @override
  Future<void> checkAndUnlockBadges() async {
    final pts = await _dao.getPoints();
    final total = pts?.totalPoints ?? 0;
    final streak = pts?.streakDays ?? 0;

    // Level-based
    var level = 1;
    var cumulative = 0;
    while (cumulative + _pointsForLevel(level) <= total) {
      cumulative += _pointsForLevel(level);
      level++;
    }

    // Check level badges
    if (level >= 3 && !await _dao.hasBadge(16)) await _dao.earnBadge(16);
    if (level >= 10 && !await _dao.hasBadge(24)) await _dao.earnBadge(24);

    // Check streak badges
    if (streak >= 7 && !await _dao.hasBadge(9)) await _dao.earnBadge(9);
    if (streak >= 14 && !await _dao.hasBadge(15)) await _dao.earnBadge(15);
    if (streak >= 30 && !await _dao.hasBadge(22)) await _dao.earnBadge(22);

    // Check point badges
    if (total >= 5000 && !await _dao.hasBadge(23)) await _dao.earnBadge(23);
  }
}
