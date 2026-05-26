// ═══════════════════════════════════════════════════════════════════
// FILE:     employees_table.dart
// LAYER:    data/local (Drift table definition)
// PURPOSE:  Defines the schema of the "employees_table" in SQLite.
//
// WHO USES ME:
//   EmployeesDao queries this table.
// ═══════════════════════════════════════════════════════════════════

import 'package:drift/drift.dart';

/// Drift table definition for caching employees locally.
class EmployeesTable extends Table {
  IntColumn get id => integer()();
  TextColumn get name => text()();
  TextColumn get role => text()();
  TextColumn get branch => text()();
  TextColumn get avatarUrl => text()();
  TextColumn get email => text()();
  TextColumn get phone => text()();
  DateTimeColumn get joinedDate => dateTime()();
  TextColumn get bio => text().withDefault(const Constant(''))();
  BoolColumn get isHrbp => boolean().withDefault(const Constant(false))();
  TextColumn get department => text()();
  IntColumn get reportsToId => integer().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
