// ═══════════════════════════════════════════════════════════════════
// FILE:     submit_survey_use_case.dart
// LAYER:    domain (business logic)
// PURPOSE:  Submits all responses for a completed survey.
//
// PLAIN ENGLISH:
//   Takes a surveyId and a map of questionId → response value strings.
//   Writes each answer to the local database via the repository.
//   After all responses are stored, marks the survey as completed.
//
// WHO CREATES ME:
//   Riverpod provider in surveys_providers.dart.
//
// WHO USES ME:
//   SurveyRunnerScreen calls this when the user taps Submit.
// ═══════════════════════════════════════════════════════════════════

import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/features/surveys/domain/repository/surveys_repository.dart';

/// Submits all responses for a survey.
class SubmitSurveyUseCase {
  SubmitSurveyUseCase({
    required SurveysRepository repository,
    required AppLogger logger,
  })  : _repository = repository,
        _logger = logger;

  final SurveysRepository _repository;
  final AppLogger _logger;

  /// Submits responses for [surveyId].
  ///
  /// [responses] maps questionId → the user's answer as a string.
  /// Rating answers are stored as "1"–"5", multipleChoice as the
  /// selected option text, and text as the raw input.
  Future<void> call({
    required int surveyId,
    required Map<int, String> responses,
  }) async {
    _logger.d(
      'SubmitSurveyUseCase invoked (survey=$surveyId, '
      '${responses.length} answers)',
      useCase: 'SubmitSurveyUseCase',
    );

    for (final entry in responses.entries) {
      await _repository.submitResponse(
        surveyId: surveyId,
        questionId: entry.key,
        value: entry.value,
      );
    }

    await _repository.markSurveyCompleted(surveyId);

    _logger.d(
      'SubmitSurveyUseCase completed for survey=$surveyId',
      useCase: 'SubmitSurveyUseCase',
    );
  }
}
