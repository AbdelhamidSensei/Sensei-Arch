// ═══════════════════════════════════════════════════════════════════
// FILE:     survey.dart
// LAYER:    domain (pure business model)
// PURPOSE:  The domain model representing a Survey in the app.
//
// PLAIN ENGLISH:
//   What a "Survey" means to our app — not what the server sends
//   (that's the DTO), not what the database stores (that's the Entity).
//   Immutable via Freezed. Contains the survey metadata and its list
//   of questions.
//
// WHO CREATES ME:
//   Mappers convert DTOs → this model.
//
// WHO USES ME:
//   UseCases return me; ViewModels display me; UI renders me.
// ═══════════════════════════════════════════════════════════════════

import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:sensei/features/surveys/domain/model/survey_question.dart';

part 'survey.freezed.dart';

/// A domain model representing a survey with its questions.
@freezed
class Survey with _$Survey {
  const factory Survey({
    required int id,
    required String title,
    required String description,
    required List<SurveyQuestion> questions,
    required int estimatedMinutes,
    required DateTime deadline,
    @Default(false) bool isCompleted,
  }) = _Survey;
}
