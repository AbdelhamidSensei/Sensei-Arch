// ═══════════════════════════════════════════════════════════════════
// FILE:     newsletters_dao.dart
// LAYER:    data/local (Data Access Object)
// PURPOSE:  Type-safe queries for the newsletters_table in SQLite.
//
// PLAIN ENGLISH:
//   The "doorman" for the newsletters cache table. Provides methods
//   to watch, read, insert, and clear cached newsletters.
//
// WHO CREATES ME:
//   Riverpod provider in newsletters_providers.dart.
//
// WHO USES ME:
//   NewslettersRepositoryImpl calls these to read/write cache.
// ═══════════════════════════════════════════════════════════════════

import 'package:drift/drift.dart';

import 'package:sensei/core/database/app_database.dart';

/// DAO for the newsletters cache table.
class NewslettersDao {
  NewslettersDao(this._db);
  final AppDatabase _db;

  /// Watches all cached newsletters, ordered by publishedAt descending.
  Stream<List<NewslettersTableData>> watchAll() {
    return (_db.select(_db.newslettersTable)
          ..orderBy([
            (t) => OrderingTerm.desc(t.publishedAt),
          ]))
        .watch();
  }

  /// Fetches a single newsletter by [id].
  Future<NewslettersTableData?> getById(int id) {
    return (_db.select(_db.newslettersTable)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  /// Inserts or replaces a list of newsletters.
  Future<void> upsertAll(List<NewslettersTableCompanion> items) async {
    await _db.batch((batch) {
      batch.insertAllOnConflictUpdate(_db.newslettersTable, items);
    });
  }

  /// Deletes all cached newsletters.
  Future<void> clear() {
    return _db.delete(_db.newslettersTable).go();
  }
}
