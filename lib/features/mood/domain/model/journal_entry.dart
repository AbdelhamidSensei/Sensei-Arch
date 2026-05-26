// ═══════════════════════════════════════════════════════════════════
// FILE:     journal_entry.dart
// LAYER:    domain (pure business model)
// PURPOSE:  Represents a single journal/reflection entry.
// ═══════════════════════════════════════════════════════════════════

import 'package:freezed_annotation/freezed_annotation.dart';

part 'journal_entry.freezed.dart';

/// A domain model for a journal reflection entry.
@freezed
class JournalEntry with _$JournalEntry {
  const factory JournalEntry({
    required int id,
    required DateTime date,
    required String text,
    required String prompt,
    required DateTime createdAt,
  }) = _JournalEntry;
}
