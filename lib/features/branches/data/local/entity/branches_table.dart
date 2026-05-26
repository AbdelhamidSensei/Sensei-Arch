// ═══════════════════════════════════════════════════════════════════
// FILE:     branches_table.dart
// LAYER:    data/local (Drift table definition)
// PURPOSE:  Defines the schema of the "branches_table" in SQLite.
//
// WHO CREATES ME:
//   Drift code generator reads this; registered in AppDatabase.
//
// WHO USES ME:
//   BranchesDao queries this table.
// ═══════════════════════════════════════════════════════════════════

import 'package:drift/drift.dart';

/// Drift table definition for caching branches locally.
class BranchesTable extends Table {
  IntColumn get id => integer()();
  TextColumn get name => text()();
  TextColumn get region => text()();
  TextColumn get manager => text()();
  IntColumn get employeeCount => integer()();
  IntColumn get performanceScore => integer()();
  TextColumn get trendDirection => text()();
  TextColumn get heroImageUrl => text().withDefault(const Constant(''))();

  @override
  Set<Column> get primaryKey => {id};
}
