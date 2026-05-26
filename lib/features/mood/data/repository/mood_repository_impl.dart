// ═══════════════════════════════════════════════════════════════════
// FILE:     mood_repository_impl.dart
// LAYER:    data (repository implementation)
// PURPOSE:  Local-only repository — no network, just Drift.
//
// PLAIN ENGLISH:
//   Mood and journal data is fully local. Streams emit
//   Resource.loading() once, then map DAO streams to
//   Resource.success() for every Drift change.
// ═══════════════════════════════════════════════════════════════════

import 'dart:math';

import 'package:drift/drift.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:sensei/core/database/app_database.dart';
import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/mood/data/local/dao/mood_dao.dart';
import 'package:sensei/features/mood/data/mapper/journal_entry_entity_mapper.dart';
import 'package:sensei/features/mood/data/mapper/mood_entry_entity_mapper.dart';
import 'package:sensei/features/mood/domain/model/journal_entry.dart';
import 'package:sensei/features/mood/domain/model/mood_entry.dart';
import 'package:sensei/features/mood/domain/repository/mood_repository.dart';

/// Local-only repository for mood and journal data.
class MoodRepositoryImpl implements MoodRepository {
  MoodRepositoryImpl({
    required MoodDao dao,
    required AppLogger logger,
  })  : _dao = dao,
        _logger = logger;

  static const _kName = 'MoodRepositoryImpl';
  static const _kSeededKey = 'mood_history_seeded';
  final MoodDao _dao;
  final AppLogger _logger;

  @override
  Stream<Resource<List<MoodEntry>>> watchAllMoodEntries() async* {
    yield Resource.loading();
    yield* _dao.watchAllMoodEntries().map(
          (rows) => Resource.success(rows.toDomain()),
        );
  }

  @override
  Stream<Resource<List<MoodEntry>>> watchLast30Days() async* {
    yield Resource.loading();
    yield* _dao.watchLast30Days().map(
          (rows) => Resource.success(rows.toDomain()),
        );
  }

  @override
  Future<void> logMood({required int value, String? note}) async {
    _logger.d('logMood(value=$value)', repository: _kName);
    final now = DateTime.now();
    final dateOnly = DateTime(now.year, now.month, now.day);
    await _dao.upsertMoodEntry(
      MoodEntriesTableCompanion(
        date: Value(dateOnly),
        value: Value(value),
        note: Value(note),
        createdAt: Value(now),
      ),
    );
  }

  @override
  Future<int?> getTodaysMood() async {
    final entry = await _dao.getTodaysMood();
    return entry?.value;
  }

  @override
  Future<double> getAverageMood() => _dao.getAverageMood();

  @override
  Stream<Resource<List<JournalEntry>>> watchAllJournalEntries() async* {
    yield Resource.loading();
    yield* _dao.watchAllJournalEntries().map(
          (rows) => Resource.success(rows.toDomain()),
        );
  }

  @override
  Future<void> addJournalEntry({
    required String text,
    required String prompt,
  }) async {
    _logger.d('addJournalEntry()', repository: _kName);
    final now = DateTime.now();
    await _dao.insertJournalEntry(
      JournalEntriesTableCompanion(
        date: Value(now),
        content: Value(text),
        prompt: Value(prompt),
        createdAt: Value(now),
      ),
    );
  }

  @override
  Future<void> seedMoodHistory() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool(_kSeededKey) == true) {
      _logger.d('Mood history already seeded — skipping', repository: _kName);
      return;
    }

    _logger.d('Seeding 30 days of mood history', repository: _kName);
    final rng = Random(42); // Fixed seed for reproducible demo data
    final now = DateTime.now();

    for (var i = 30; i >= 1; i--) {
      final date = DateTime(now.year, now.month, now.day).subtract(Duration(days: i));
      // Generate realistic mood patterns: weekends slightly happier
      final isWeekend = date.weekday == DateTime.saturday || date.weekday == DateTime.friday;
      final base = isWeekend ? 4 : 3;
      final value = (base + rng.nextInt(3) - 1).clamp(1, 5);

      await _dao.upsertMoodEntry(
        MoodEntriesTableCompanion(
          date: Value(date),
          value: Value(value),
          note: Value(_moodNotes[rng.nextInt(_moodNotes.length)]),
          createdAt: Value(date.add(Duration(hours: 8 + rng.nextInt(4)))),
        ),
      );
    }

    await prefs.setBool(_kSeededKey, true);
    _logger.d('Seeded 30 mood entries', repository: _kName);
  }
}

const _moodNotes = [
  'Productive day at the lab',
  'Great team meeting',
  'Feeling energized after the town hall',
  'Long commute today',
  'Helped a patient feel at ease',
  'Celebrated a colleague\'s birthday',
  'Stressful deadline but got it done',
  'Morning workout made a difference',
  'Received positive feedback from my manager',
  'Quiet day, caught up on paperwork',
  null,
  null,
  null,
];
