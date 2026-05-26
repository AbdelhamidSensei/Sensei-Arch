// ═══════════════════════════════════════════════════════════════════
// FILE:     recognitions_table.dart
// LAYER:    data/local (Drift table definition)
// PURPOSE:  Defines the schema for top performers cache in SQLite.
//
// WHO USES ME:
//   RecognitionDao queries this table.
// ═══════════════════════════════════════════════════════════════════

import 'package:drift/drift.dart';

/// Drift table for caching top performers locally.
class RecognitionsTable extends Table {
  IntColumn get id => integer()();
  TextColumn get employeeName => text()();
  TextColumn get role => text()();
  TextColumn get branch => text()();
  TextColumn get photoUrl => text()();
  IntColumn get monthlyPoints => integer()();
  TextColumn get achievement => text()();

  @override
  Set<Column> get primaryKey => {id};
}
