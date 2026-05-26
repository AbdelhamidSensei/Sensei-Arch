import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:sensei/core/di/core_providers.dart';
import 'package:sensei/features/gamification/data/local/dao/gamification_dao.dart';
import 'package:sensei/features/gamification/data/repository/gamification_repository_impl.dart';
import 'package:sensei/features/gamification/domain/model/badge_model.dart';
import 'package:sensei/features/gamification/domain/model/mission.dart';
import 'package:sensei/features/gamification/domain/model/points_state.dart';
import 'package:sensei/features/gamification/domain/repository/gamification_repository.dart';

// ── DAO ──────────────────────────────────────────────────────────
final gamificationDaoProvider = Provider<GamificationDao>((ref) {
  return GamificationDao(ref.watch(appDatabaseProvider));
});

// ── Repository ───────────────────────────────────────────────────
final gamificationRepositoryProvider = Provider<GamificationRepository>((ref) {
  return GamificationRepositoryImpl(
    dao: ref.watch(gamificationDaoProvider),
    logger: ref.watch(appLoggerProvider),
  );
});

// ── Stream Providers ─────────────────────────────────────────────
final missionsStreamProvider = StreamProvider.autoDispose<List<Mission>>((ref) {
  return ref.watch(gamificationRepositoryProvider).watchMissions();
});

final badgesStreamProvider = StreamProvider.autoDispose<List<BadgeModel>>((ref) {
  return ref.watch(gamificationRepositoryProvider).watchBadges();
});

final pointsStreamProvider = StreamProvider.autoDispose<PointsState>((ref) {
  return ref.watch(gamificationRepositoryProvider).watchPoints();
});
