// ═══════════════════════════════════════════════════════════════════
// FILE:     survey_dto.dart
// LAYER:    data/remote (Data Transfer Object)
// PURPOSE:  Mirrors the JSON shape returned by the surveys endpoint.
//
// PLAIN ENGLISH:
//   The DTO matches what the server would send. DateTime is an ISO
//   string in JSON. We NEVER use DTOs in the UI — we convert them
//   to domain models first via mappers.
//
// WHO CREATES ME:
//   json_serializable generates fromJson; the API returns these.
//
// WHO USES ME:
//   SurveysRepositoryImpl maps me to Survey domain model.
// ═══════════════════════════════════════════════════════════════════

import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:sensei/features/surveys/data/remote/dto/survey_question_dto.dart';

part 'survey_dto.freezed.dart';
part 'survey_dto.g.dart';

/// DTO matching the server JSON for a survey.
@freezed
class SurveyDto with _$SurveyDto {
  const factory SurveyDto({
    required int id,
    required String title,
    required String description,
    required List<SurveyQuestionDto> questions,
    required int estimatedMinutes,
    required String deadline,
    @Default(false) bool isCompleted,
  }) = _SurveyDto;

  factory SurveyDto.fromJson(Map<String, dynamic> json) =>
      _$SurveyDtoFromJson(json);
}
