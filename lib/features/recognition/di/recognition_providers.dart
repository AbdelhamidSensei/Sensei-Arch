// ═══════════════════════════════════════════════════════════════════
// FILE:     recognition_providers.dart
// LAYER:    features/recognition/di
// PURPOSE:  Riverpod providers for the recognition feature.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:sensei/core/di/core_providers.dart';
import 'package:sensei/features/recognition/data/local/dao/recognition_dao.dart';
import 'package:sensei/features/recognition/data/remote/api/recognition_api.dart';
import 'package:sensei/features/recognition/data/repository/recognition_repository_impl.dart';
import 'package:sensei/features/recognition/domain/repository/recognition_repository.dart';
import 'package:sensei/features/recognition/domain/usecase/get_top_performers_use_case.dart';
import 'package:sensei/features/recognition/domain/usecase/send_shout_out_use_case.dart';
import 'package:sensei/features/recognition/domain/usecase/watch_shout_outs_use_case.dart';
import 'package:sensei/features/recognition/presentation/recognition_ui_state.dart';
import 'package:sensei/features/recognition/presentation/recognition_view_model.dart';

// ── DAO ──────────────────────────────────────────────────────────
final recognitionDaoProvider = Provider<RecognitionDao>((ref) {
  return RecognitionDao(ref.watch(appDatabaseProvider));
});

// ── API ──────────────────────────────────────────────────────────
final recognitionApiProvider = Provider<RecognitionApi>((ref) {
  return RecognitionApi(dio: ref.watch(dioProvider));
});

// ── Repository ───────────────────────────────────────────────────
final recognitionRepositoryProvider = Provider<RecognitionRepository>((ref) {
  return RecognitionRepositoryImpl(
    api: ref.watch(recognitionApiProvider),
    dao: ref.watch(recognitionDaoProvider),
    logger: ref.watch(appLoggerProvider),
  );
});

// ── Use Cases ────────────────────────────────────────────────────
final getTopPerformersUseCaseProvider = Provider<GetTopPerformersUseCase>((ref) {
  return GetTopPerformersUseCase(
    repository: ref.watch(recognitionRepositoryProvider),
    logger: ref.watch(appLoggerProvider),
  );
});

final watchShoutOutsUseCaseProvider = Provider<WatchShoutOutsUseCase>((ref) {
  return WatchShoutOutsUseCase(
    repository: ref.watch(recognitionRepositoryProvider),
    logger: ref.watch(appLoggerProvider),
  );
});

final sendShoutOutUseCaseProvider = Provider<SendShoutOutUseCase>((ref) {
  return SendShoutOutUseCase(
    repository: ref.watch(recognitionRepositoryProvider),
    logger: ref.watch(appLoggerProvider),
  );
});

// ── ViewModel ────────────────────────────────────────────────────
final recognitionViewModelProvider = StateNotifierProvider.autoDispose<
    RecognitionViewModel, RecognitionUiState>(
  (ref) {
    return RecognitionViewModel(
      getTopPerformersUseCase: ref.watch(getTopPerformersUseCaseProvider),
      watchShoutOutsUseCase: ref.watch(watchShoutOutsUseCaseProvider),
      sendShoutOutUseCase: ref.watch(sendShoutOutUseCaseProvider),
      logger: ref.watch(appLoggerProvider),
    );
  },
);
