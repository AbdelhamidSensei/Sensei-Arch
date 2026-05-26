import 'package:drift/drift.dart';

import 'package:sensei/core/database/app_database.dart';

/// DAO for mission progress, earned badges, and points tables.
class GamificationDao {
  GamificationDao(this._db);
  final AppDatabase _db;

  // ── Mission Progress ─────────────────────────────────────

  Stream<List<MissionProgressTableData>> watchAllMissionProgress() {
    return _db.select(_db.missionProgressTable).watch();
  }

  Future<MissionProgressTableData?> getMissionProgress(int missionId) {
    return (_db.select(_db.missionProgressTable)
          ..where((t) => t.missionId.equals(missionId)))
        .getSingleOrNull();
  }

  Future<void> upsertMissionProgress(MissionProgressTableCompanion entry) {
    return _db.into(_db.missionProgressTable).insertOnConflictUpdate(entry);
  }

  // ── Earned Badges ────────────────────────────────────────

  Stream<List<EarnedBadgesTableData>> watchEarnedBadges() {
    return (_db.select(_db.earnedBadgesTable)
          ..orderBy([(t) => OrderingTerm.desc(t.earnedAt)]))
        .watch();
  }

  Future<void> earnBadge(int badgeId) {
    return _db.into(_db.earnedBadgesTable).insertOnConflictUpdate(
          EarnedBadgesTableCompanion(
            badgeId: Value(badgeId),
            earnedAt: Value(DateTime.now()),
          ),
        );
  }

  Future<bool> hasBadge(int badgeId) async {
    final row = await (_db.select(_db.earnedBadgesTable)
          ..where((t) => t.badgeId.equals(badgeId)))
        .getSingleOrNull();
    return row != null;
  }

  // ── Points (singleton) ───────────────────────────────────

  Stream<PointsTableData?> watchPoints() {
    return (_db.select(_db.pointsTable)
          ..where((t) => t.id.equals(1)))
        .watchSingleOrNull();
  }

  Future<PointsTableData?> getPoints() {
    return (_db.select(_db.pointsTable)
          ..where((t) => t.id.equals(1)))
        .getSingleOrNull();
  }

  Future<void> upsertPoints(PointsTableCompanion entry) {
    return _db.into(_db.pointsTable).insertOnConflictUpdate(
          entry.copyWith(id: const Value(1)),
        );
  }
}
