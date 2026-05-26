// ═══════════════════════════════════════════════════════════════════
// FILE:     mood_entry.dart
// LAYER:    domain (pure business model)
// PURPOSE:  Represents a single daily mood log entry.
// ═══════════════════════════════════════════════════════════════════

import 'package:freezed_annotation/freezed_annotation.dart';

part 'mood_entry.freezed.dart';

/// A domain model for a daily mood entry (1-5 scale).
@freezed
class MoodEntry with _$MoodEntry {
  const factory MoodEntry({
    required int id,
    required DateTime date,
    required int value,
    String? note,
    required DateTime createdAt,
  }) = _MoodEntry;
}
