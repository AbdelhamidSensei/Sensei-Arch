// ═══════════════════════════════════════════════════════════════════
// FILE:     surveys_providers.dart
// LAYER:    features/surveys/di
// PURPOSE:  Riverpod providers for the surveys feature.
//
// PLAIN ENGLISH:
//   Wiring diagram for surveys: API, DAO, Repository, UseCases,
//   ViewModels. Mirrors newsletters_providers.dart exactly.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:sensei/core/di/core_providers.dart';
import 'package:sensei/features/surveys/data/local/dao/surveys_dao.dart';
import 'package:sensei/features/surveys/data/remote/api/surveys_api.dart';
import 'package:sensei/features/surveys/data/repository/surveys_repository_impl.dart';
import 'package:sensei/features/surveys/domain/repository/surveys_repository.dart';
import 'package:sensei/features/surveys/domain/usecase/get_surveys_use_case.dart';
import 'package:sensei/features/surveys/domain/usecase/submit_survey_use_case.dart';
import 'package:sensei/features/surveys/presentation/list/surveys_list_ui_state.dart';
import 'package:sensei/features/surveys/presentation/list/surveys_list_view_model.dart';

// ── DAO ──────────────────────────────────────────────────────────
final surveysDaoProvider = Provider<SurveysDao>((ref) {
  return SurveysDao(ref.watch(appDatabaseProvider));
});

// ── API ──────────────────────────────────────────────────────────
final surveysApiProvider = Provider<SurveysApi>((ref) {
  return SurveysApi(dio: ref.watch(dioProvider));
});

// ── Repository ───────────────────────────────────────────────────
final surveysRepositoryProvider = Provider<SurveysRepository>((ref) {
  return SurveysRepositoryImpl(
    api: ref.watch(surveysApiProvider),
    dao: ref.watch(surveysDaoProvider),
    logger: ref.watch(appLoggerProvider),
  );
});

// ── Use Cases ────────────────────────────────────────────────────
final getSurveysUseCaseProvider = Provider<GetSurveysUseCase>((ref) {
  return GetSurveysUseCase(
    repository: ref.watch(surveysRepositoryProvider),
    logger: ref.watch(appLoggerProvider),
  );
});

final submitSurveyUseCaseProvider = Provider<SubmitSurveyUseCase>((ref) {
  return SubmitSurveyUseCase(
    repository: ref.watch(surveysRepositoryProvider),
    logger: ref.watch(appLoggerProvider),
  );
});

// ── ViewModels ───────────────────────────────────────────────────
final surveysListViewModelProvider = StateNotifierProvider.autoDispose<
    SurveysListViewModel, SurveysListUiState>(
  (ref) {
    return SurveysListViewModel(
      getSurveysUseCase: ref.watch(getSurveysUseCaseProvider),
      logger: ref.watch(appLoggerProvider),
    );
  },
);
