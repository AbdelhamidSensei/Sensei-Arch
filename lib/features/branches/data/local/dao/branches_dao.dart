// ═══════════════════════════════════════════════════════════════════
// FILE:     branches_dao.dart
// LAYER:    data/local (Data Access Object)
// PURPOSE:  Type-safe queries for the branches_table in SQLite.
//
// WHO CREATES ME:
//   Riverpod provider in branches_providers.dart.
//
// WHO USES ME:
//   BranchesRepositoryImpl calls these to read/write cache.
// ═══════════════════════════════════════════════════════════════════

import 'package:drift/drift.dart';

import 'package:sensei/core/database/app_database.dart';

/// DAO for the branches cache table.
class BranchesDao {
  BranchesDao(this._db);
  final AppDatabase _db;

  /// Watches all cached branches, ordered by performanceScore descending.
  Stream<List<BranchesTableData>> watchAll() {
    return (_db.select(_db.branchesTable)
          ..orderBy([
            (t) => OrderingTerm.desc(t.performanceScore),
          ]))
        .watch();
  }

  /// Inserts or replaces a list of branches.
  Future<void> upsertAll(List<BranchesTableCompanion> items) async {
    await _db.batch((batch) {
      batch.insertAllOnConflictUpdate(_db.branchesTable, items);
    });
  }

  /// Deletes all cached branches.
  Future<void> clear() {
    return _db.delete(_db.branchesTable).go();
  }
}
