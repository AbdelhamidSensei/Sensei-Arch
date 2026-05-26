// ═══════════════════════════════════════════════════════════════════
// FILE:     employees_dao.dart
// LAYER:    data/local (Data Access Object)
// PURPOSE:  Type-safe queries for the employees_table in SQLite.
//
// WHO USES ME:
//   EmployeesRepositoryImpl calls these to read/write cache.
// ═══════════════════════════════════════════════════════════════════

import 'package:drift/drift.dart';

import 'package:sensei/core/database/app_database.dart';

/// DAO for the employees cache table.
class EmployeesDao {
  EmployeesDao(this._db);
  final AppDatabase _db;

  /// Watches all cached employees, ordered by name ascending.
  Stream<List<EmployeesTableData>> watchAll() {
    return (_db.select(_db.employeesTable)
          ..orderBy([
            (t) => OrderingTerm.asc(t.name),
          ]))
        .watch();
  }

  /// Fetches a single employee by [id].
  Future<EmployeesTableData?> getById(int id) {
    return (_db.select(_db.employeesTable)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  /// Fetches employees who report to [managerId].
  Future<List<EmployeesTableData>> getDirectReports(int managerId) {
    return (_db.select(_db.employeesTable)
          ..where((t) => t.reportsToId.equals(managerId)))
        .get();
  }

  /// Inserts or replaces a list of employees.
  Future<void> upsertAll(List<EmployeesTableCompanion> items) async {
    await _db.batch((batch) {
      batch.insertAllOnConflictUpdate(_db.employeesTable, items);
    });
  }

  /// Deletes all cached employees.
  Future<void> clear() {
    return _db.delete(_db.employeesTable).go();
  }
}
