// ═══════════════════════════════════════════════════════════════════
// FILE:     mood_repository.dart
// LAYER:    domain (repository interface)
// PURPOSE:  Contract for mood and journal data — local-only feature.
// ═══════════════════════════════════════════════════════════════════

import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/mood/domain/model/journal_entry.dart';
import 'package:sensei/features/mood/domain/model/mood_entry.dart';

/// Contract for mood and journal data.
abstract class MoodRepository {
  /// Watches all mood entries.
  Stream<Resource<List<MoodEntry>>> watchAllMoodEntries();

  /// Watches mood entries from the last 30 days.
  Stream<Resource<List<MoodEntry>>> watchLast30Days();

  /// Logs a mood for today (upserts — one per day).
  Future<void> logMood({required int value, String? note});

  /// Gets today's mood value (null if not yet logged).
  Future<int?> getTodaysMood();

  /// Gets the average mood value.
  Future<double> getAverageMood();

  /// Watches all journal entries.
  Stream<Resource<List<JournalEntry>>> watchAllJournalEntries();

  /// Adds a new journal entry.
  Future<void> addJournalEntry({required String text, required String prompt});

  /// Seeds 30 days of mock mood data for the demo.
  Future<void> seedMoodHistory();
}
