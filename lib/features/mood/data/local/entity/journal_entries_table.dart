// ═══════════════════════════════════════════════════════════════════
// FILE:     journal_entries_table.dart
// LAYER:    data/local (Drift table definition)
// PURPOSE:  Journal reflection entries.
// ═══════════════════════════════════════════════════════════════════

import 'package:drift/drift.dart';

/// Drift table for journal reflection entries.
class JournalEntriesTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get date => dateTime()();
  TextColumn get content => text()();
  TextColumn get prompt => text()();
  DateTimeColumn get createdAt => dateTime()();
}
