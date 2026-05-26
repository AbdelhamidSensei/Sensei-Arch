// ═══════════════════════════════════════════════════════════════════
// FILE:     surveys_repository.dart
// LAYER:    domain (repository interface)
// PURPOSE:  Contract for accessing survey data from any source.
//
// PLAIN ENGLISH:
//   Defines what the surveys feature needs from its data layer.
//   The implementation combines remote survey definitions with local
//   response storage — but use cases don't know or care about that.
//
// WHO USES ME:
//   Use cases depend on this interface (not the implementation).
// ═══════════════════════════════════════════════════════════════════

import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/surveys/domain/model/survey.dart';

/// Contract for accessing survey data.
abstract class SurveysRepository {
  /// Fetches all available surveys. Emits loading → success/error.
  /// Surveys that have local responses are marked as completed.
  Stream<Resource<List<Survey>>> getSurveys();

  /// Submits a single response for a question in a survey.
  Future<void> submitResponse({
    required int surveyId,
    required int questionId,
    required String value,
  });

  /// Marks a survey as completed by ensuring all responses are stored.
  /// This is a no-op convenience — completion is inferred from having
  /// responses, but callers can use this for explicit intent.
  Future<void> markSurveyCompleted(int surveyId);
}
