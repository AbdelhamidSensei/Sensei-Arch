// ═══════════════════════════════════════════════════════════════════
// FILE:     mood_providers.dart
// LAYER:    features/mood/di
// PURPOSE:  Riverpod providers for the mood feature.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:sensei/core/di/core_providers.dart';
import 'package:sensei/features/mood/data/local/dao/mood_dao.dart';
import 'package:sensei/features/mood/data/repository/mood_repository_impl.dart';
import 'package:sensei/features/mood/domain/repository/mood_repository.dart';
import 'package:sensei/features/mood/domain/usecase/add_journal_entry_use_case.dart';
import 'package:sensei/features/mood/domain/usecase/log_mood_use_case.dart';
import 'package:sensei/features/mood/domain/usecase/watch_average_mood_use_case.dart';
import 'package:sensei/features/mood/domain/usecase/watch_mood_history_use_case.dart';
import 'package:sensei/features/mood/presentation/history/mood_history_ui_state.dart';
import 'package:sensei/features/mood/presentation/history/mood_history_view_model.dart';
import 'package:sensei/features/mood/presentation/home/home_mood_ui_state.dart';
import 'package:sensei/features/mood/presentation/home/home_mood_view_model.dart';

// ── DAO ──────────────────────────────────────────────────────────
final moodDaoProvider = Provider<MoodDao>((ref) {
  return MoodDao(ref.watch(appDatabaseProvider));
});

// ── Repository ───────────────────────────────────────────────────
final moodRepositoryProvider = Provider<MoodRepository>((ref) {
  return MoodRepositoryImpl(
    dao: ref.watch(moodDaoProvider),
    logger: ref.watch(appLoggerProvider),
  );
});

// ── Use Cases ────────────────────────────────────────────────────
final logMoodUseCaseProvider = Provider<LogMoodUseCase>((ref) {
  return LogMoodUseCase(
    repository: ref.watch(moodRepositoryProvider),
    logger: ref.watch(appLoggerProvider),
  );
});

final watchMoodHistoryUseCaseProvider = Provider<WatchMoodHistoryUseCase>((ref) {
  return WatchMoodHistoryUseCase(
    repository: ref.watch(moodRepositoryProvider),
    logger: ref.watch(appLoggerProvider),
  );
});

final watchAverageMoodUseCaseProvider = Provider<WatchAverageMoodUseCase>((ref) {
  return WatchAverageMoodUseCase(
    repository: ref.watch(moodRepositoryProvider),
    logger: ref.watch(appLoggerProvider),
  );
});

final addJournalEntryUseCaseProvider = Provider<AddJournalEntryUseCase>((ref) {
  return AddJournalEntryUseCase(
    repository: ref.watch(moodRepositoryProvider),
    logger: ref.watch(appLoggerProvider),
  );
});

// ── ViewModels ───────────────────────────────────────────────────
final homeMoodViewModelProvider =
    StateNotifierProvider.autoDispose<HomeMoodViewModel, HomeMoodUiState>(
  (ref) {
    return HomeMoodViewModel(
      logMoodUseCase: ref.watch(logMoodUseCaseProvider),
      addJournalEntryUseCase: ref.watch(addJournalEntryUseCaseProvider),
      moodRepository: ref.watch(moodRepositoryProvider),
      logger: ref.watch(appLoggerProvider),
    );
  },
);

final moodHistoryViewModelProvider =
    StateNotifierProvider.autoDispose<MoodHistoryViewModel, MoodHistoryUiState>(
  (ref) {
    return MoodHistoryViewModel(
      watchMoodHistoryUseCase: ref.watch(watchMoodHistoryUseCaseProvider),
      watchAverageMoodUseCase: ref.watch(watchAverageMoodUseCaseProvider),
      logger: ref.watch(appLoggerProvider),
    );
  },
);
