import 'package:drift/drift.dart';

import 'package:sensei/core/database/app_database.dart';

/// DAO for the policies cache table.
class PoliciesDao {
  PoliciesDao(this._db);
  final AppDatabase _db;

  Stream<List<PoliciesTableData>> watchAll() {
    return (_db.select(_db.policiesTable)
          ..orderBy([(t) => OrderingTerm.asc(t.category), (t) => OrderingTerm.asc(t.title)]))
        .watch();
  }

  Future<PoliciesTableData?> getById(int id) {
    return (_db.select(_db.policiesTable)..where((t) => t.id.equals(id))).getSingleOrNull();
  }

  Future<void> upsertAll(List<PoliciesTableCompanion> items) async {
    await _db.batch((batch) {
      batch.insertAllOnConflictUpdate(_db.policiesTable, items);
    });
  }
}
