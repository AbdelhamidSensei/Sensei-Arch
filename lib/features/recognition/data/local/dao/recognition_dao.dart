// ═══════════════════════════════════════════════════════════════════
// FILE:     recognition_dao.dart
// LAYER:    data/local (Data Access Object)
// PURPOSE:  Queries for both recognitions_table and shout_outs_table.
//
// WHO USES ME:
//   RecognitionRepositoryImpl calls these to read/write cache.
// ═══════════════════════════════════════════════════════════════════

import 'package:drift/drift.dart';

import 'package:sensei/core/database/app_database.dart';

/// DAO for recognition and shout-out tables.
class RecognitionDao {
  RecognitionDao(this._db);
  final AppDatabase _db;

  /// Watches all cached top performers, ordered by monthlyPoints descending.
  Stream<List<RecognitionsTableData>> watchTopPerformers() {
    return (_db.select(_db.recognitionsTable)
          ..orderBy([
            (t) => OrderingTerm.desc(t.monthlyPoints),
          ]))
        .watch();
  }

  /// Inserts or replaces top performers.
  Future<void> upsertAllPerformers(List<RecognitionsTableCompanion> items) async {
    await _db.batch((batch) {
      batch.insertAllOnConflictUpdate(_db.recognitionsTable, items);
    });
  }

  /// Watches all shout-outs, ordered by sentAt descending.
  Stream<List<ShoutOutsTableData>> watchShoutOuts() {
    return (_db.select(_db.shoutOutsTable)
          ..orderBy([
            (t) => OrderingTerm.desc(t.sentAt),
          ]))
        .watch();
  }

  /// Inserts a new shout-out.
  Future<void> insertShoutOut(ShoutOutsTableCompanion shoutOut) {
    return _db.into(_db.shoutOutsTable).insert(shoutOut);
  }
}
