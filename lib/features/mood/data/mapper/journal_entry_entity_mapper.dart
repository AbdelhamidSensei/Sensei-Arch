// ═══════════════════════════════════════════════════════════════════
// FILE:     journal_entry_entity_mapper.dart
// LAYER:    data/mapper
// PURPOSE:  Converts between Drift entities and domain JournalEntry.
// ═══════════════════════════════════════════════════════════════════

import 'package:drift/drift.dart';

import 'package:sensei/core/database/app_database.dart';
import 'package:sensei/features/mood/domain/model/journal_entry.dart';

/// Converts a Drift row to a domain [JournalEntry].
extension JournalEntryEntityMapper on JournalEntriesTableData {
  JournalEntry toDomain() {
    return JournalEntry(
      id: id,
      date: date,
      text: content,
      prompt: prompt,
      createdAt: createdAt,
    );
  }
}

/// Converts a list of Drift rows to domain models.
extension JournalEntryEntityListMapper on List<JournalEntriesTableData> {
  List<JournalEntry> toDomain() => map((e) => e.toDomain()).toList();
}

/// Converts a domain [JournalEntry] to a Drift companion for insertion.
extension JournalEntryToEntityMapper on JournalEntry {
  JournalEntriesTableCompanion toEntity() {
    return JournalEntriesTableCompanion(
      date: Value(date),
      content: Value(text),
      prompt: Value(prompt),
      createdAt: Value(createdAt),
    );
  }
}
