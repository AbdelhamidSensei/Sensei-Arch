// ═══════════════════════════════════════════════════════════════════
// FILE:     survey_question.dart
// LAYER:    domain (pure business model)
// PURPOSE:  The domain model representing a single question in a Survey.
//
// PLAIN ENGLISH:
//   What a "SurveyQuestion" means to our app — not what the server
//   sends (that's the DTO). Immutable via Freezed. The questionType
//   field determines rendering: 'rating' → 5 stars, 'multipleChoice'
//   → radio buttons, 'text' → free-form input.
//
// WHO CREATES ME:
//   Mappers convert DTOs → this model.
//
// WHO USES ME:
//   Survey domain model holds a list of me; the runner screen
//   renders each question based on my type.
// ═══════════════════════════════════════════════════════════════════

import 'package:freezed_annotation/freezed_annotation.dart';

part 'survey_question.freezed.dart';

/// A domain model representing a single question within a survey.
@freezed
class SurveyQuestion with _$SurveyQuestion {
  const factory SurveyQuestion({
    required int id,
    required String prompt,
    required String questionType,
    @Default(<String>[]) List<String> options,
    @Default(true) bool isRequired,
  }) = _SurveyQuestion;
}
