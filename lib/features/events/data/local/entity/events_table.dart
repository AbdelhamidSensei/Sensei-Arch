// ═══════════════════════════════════════════════════════════════════
// FILE:     events_table.dart
// LAYER:    data/local (Drift table definition)
// PURPOSE:  Defines the schema of the "events_table" in SQLite.
//
// PLAIN ENGLISH:
//   Drift table for caching events locally. The description defaults
//   to empty string since it may be large and is not always needed
//   in list views.
//
// WHO CREATES ME:
//   Drift code generator reads this; registered in AppDatabase.
//
// WHO USES ME:
//   EventsDao queries this table.
// ═══════════════════════════════════════════════════════════════════

import 'package:drift/drift.dart';

/// Drift table definition for caching events locally.
class EventsTable extends Table {
  IntColumn get id => integer()();
  TextColumn get title => text()();
  TextColumn get description => text().withDefault(const Constant(''))();
  TextColumn get location => text()();
  DateTimeColumn get startsAt => dateTime()();
  DateTimeColumn get endsAt => dateTime()();
  TextColumn get heroImageUrl => text().withDefault(const Constant(''))();
  IntColumn get attendeesCount => integer()();
  IntColumn get capacity => integer()();
  TextColumn get category => text()();
  BoolColumn get isRsvpd => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {id};
}
