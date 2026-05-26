// ═══════════════════════════════════════════════════════════════════
// FILE:     mood_entry_entity_mapper.dart
// LAYER:    data/mapper
// PURPOSE:  Converts between Drift entities and domain MoodEntry.
// ═══════════════════════════════════════════════════════════════════

import 'package:drift/drift.dart';

import 'package:sensei/core/database/app_database.dart';
import 'package:sensei/features/mood/domain/model/mood_entry.dart';

/// Converts a Drift row to a domain [MoodEntry].
extension MoodEntryEntityMapper on MoodEntriesTableData {
  MoodEntry toDomain() {
    return MoodEntry(
      id: id,
      date: date,
      value: value,
      note: note,
      createdAt: createdAt,
    );
  }
}

/// Converts a list of Drift rows to domain models.
extension MoodEntryEntityListMapper on List<MoodEntriesTableData> {
  List<MoodEntry> toDomain() => map((e) => e.toDomain()).toList();
}

/// Converts a domain [MoodEntry] to a Drift companion for insertion.
extension MoodEntryToEntityMapper on MoodEntry {
  MoodEntriesTableCompanion toEntity() {
    return MoodEntriesTableCompanion(
      date: Value(date),
      value: Value(value),
      note: Value(note),
      createdAt: Value(createdAt),
    );
  }
}
