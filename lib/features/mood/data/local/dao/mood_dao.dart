// ═══════════════════════════════════════════════════════════════════
// FILE:     mood_dao.dart
// LAYER:    data/local (Data Access Object)
// PURPOSE:  Queries for mood_entries_table and journal_entries_table.
// ═══════════════════════════════════════════════════════════════════

import 'package:drift/drift.dart';

import 'package:sensei/core/database/app_database.dart';

/// DAO for mood and journal tables.
class MoodDao {
  MoodDao(this._db);
  final AppDatabase _db;

  // ── Mood Entries ─────────────────────────────────────────────

  /// Watches all mood entries, ordered by date descending.
  Stream<List<MoodEntriesTableData>> watchAllMoodEntries() {
    return (_db.select(_db.moodEntriesTable)
          ..orderBy([(t) => OrderingTerm.desc(t.date)]))
        .watch();
  }

  /// Watches mood entries from the last 30 days.
  Stream<List<MoodEntriesTableData>> watchLast30Days() {
    final cutoff = DateTime.now().subtract(const Duration(days: 30));
    return (_db.select(_db.moodEntriesTable)
          ..where((t) => t.date.isBiggerOrEqualValue(cutoff))
          ..orderBy([(t) => OrderingTerm.asc(t.date)]))
        .watch();
  }

  /// Upserts a mood entry — replaces if the same date exists.
  Future<void> upsertMoodEntry(MoodEntriesTableCompanion entry) async {
    await _db
        .into(_db.moodEntriesTable)
        .insertOnConflictUpdate(entry);
  }

  /// Gets the average mood value across all entries.
  Future<double> getAverageMood() async {
    final entries = await _db.select(_db.moodEntriesTable).get();
    if (entries.isEmpty) return 0;
    final sum = entries.fold<int>(0, (s, e) => s + e.value);
    return sum / entries.length;
  }

  /// Gets today's mood entry if it exists.
  Future<MoodEntriesTableData?> getTodaysMood() async {
    final today = DateTime.now();
    final startOfDay = DateTime(today.year, today.month, today.day);
    final endOfDay = startOfDay.add(const Duration(days: 1));
    return (_db.select(_db.moodEntriesTable)
          ..where((t) =>
              t.date.isBiggerOrEqualValue(startOfDay) &
              t.date.isSmallerThanValue(endOfDay)))
        .getSingleOrNull();
  }

  // ── Journal Entries ──────────────────────────────────────────

  /// Watches all journal entries, ordered by date descending.
  Stream<List<JournalEntriesTableData>> watchAllJournalEntries() {
    return (_db.select(_db.journalEntriesTable)
          ..orderBy([(t) => OrderingTerm.desc(t.date)]))
        .watch();
  }

  /// Inserts a new journal entry.
  Future<void> insertJournalEntry(JournalEntriesTableCompanion entry) {
    return _db.into(_db.journalEntriesTable).insert(entry);
  }
}
