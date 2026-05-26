// ═══════════════════════════════════════════════════════════════════
// FILE:     shout_outs_table.dart
// LAYER:    data/local (Drift table definition)
// PURPOSE:  Defines the schema for locally stored shout-outs.
//
// WHO USES ME:
//   RecognitionDao queries this table.
// ═══════════════════════════════════════════════════════════════════

import 'package:drift/drift.dart';

/// Drift table for local shout-out entries.
class ShoutOutsTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get fromName => text()();
  IntColumn get toEmployeeId => integer()();
  TextColumn get toName => text()();
  TextColumn get message => text()();
  DateTimeColumn get sentAt => dateTime()();
}
