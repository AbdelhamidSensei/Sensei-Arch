// ═══════════════════════════════════════════════════════════════════
// FILE:     newsletters_table.dart
// LAYER:    data/local (Drift table definition)
// PURPOSE:  Defines the schema of the "newsletters_table" in SQLite.
//
// PLAIN ENGLISH:
//   Drift table for caching newsletters locally. The body and
//   heroImageUrl default to empty strings since they may be large
//   and are not always needed in list views.
//
// WHO CREATES ME:
//   Drift code generator reads this; registered in AppDatabase.
//
// WHO USES ME:
//   NewslettersDao queries this table.
// ═══════════════════════════════════════════════════════════════════

import 'package:drift/drift.dart';

/// Drift table definition for caching newsletters locally.
class NewslettersTable extends Table {
  IntColumn get id => integer()();
  TextColumn get title => text()();
  TextColumn get excerpt => text()();
  TextColumn get body => text().withDefault(const Constant(''))();
  TextColumn get heroImageUrl => text().withDefault(const Constant(''))();
  TextColumn get authorName => text()();
  TextColumn get authorAvatarUrl => text()();
  DateTimeColumn get publishedAt => dateTime()();
  TextColumn get category => text()();
  IntColumn get readTimeMinutes => integer()();
  IntColumn get likes => integer()();

  @override
  Set<Column> get primaryKey => {id};
}
