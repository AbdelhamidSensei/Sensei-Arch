// ═══════════════════════════════════════════════════════════════════
// FILE:     mood_entries_table.dart
// LAYER:    data/local (Drift table definition)
// PURPOSE:  One mood per day — date has uniqueness constraint.
// ═══════════════════════════════════════════════════════════════════

import 'package:drift/drift.dart';

/// Drift table for mood log entries. One entry per day.
class MoodEntriesTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get date => dateTime().unique()();
  IntColumn get value => integer()();
  TextColumn get note => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
}
