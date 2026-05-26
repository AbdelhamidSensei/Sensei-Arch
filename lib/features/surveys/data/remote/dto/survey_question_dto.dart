// ═══════════════════════════════════════════════════════════════════
// FILE:     survey_question_dto.dart
// LAYER:    data/remote (Data Transfer Object)
// PURPOSE:  Mirrors the JSON shape for a survey question from the API.
//
// PLAIN ENGLISH:
//   The DTO matches what the server would send for a single question.
//   We NEVER use DTOs in the UI — we convert them to domain models
//   first via mappers.
//
// WHO CREATES ME:
//   json_serializable generates fromJson; the API returns these.
//
// WHO USES ME:
//   SurveysRepositoryImpl maps me to SurveyQuestion domain model.
// ═══════════════════════════════════════════════════════════════════

import 'package:freezed_annotation/freezed_annotation.dart';

part 'survey_question_dto.freezed.dart';
part 'survey_question_dto.g.dart';

/// DTO matching the server JSON for a survey question.
@freezed
class SurveyQuestionDto with _$SurveyQuestionDto {
  const factory SurveyQuestionDto({
    required int id,
    required String prompt,
    required String questionType,
    @Default(<String>[]) List<String> options,
    @Default(true) bool isRequired,
  }) = _SurveyQuestionDto;

  factory SurveyQuestionDto.fromJson(Map<String, dynamic> json) =>
      _$SurveyQuestionDtoFromJson(json);
}
