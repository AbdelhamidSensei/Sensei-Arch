// ═══════════════════════════════════════════════════════════════════
// FILE:     survey_dto_mapper.dart
// LAYER:    data/mapper
// PURPOSE:  Converts SurveyDto / SurveyQuestionDto → domain models.
//
// WHO USES ME:
//   SurveysRepositoryImpl after fetching from API.
// ═══════════════════════════════════════════════════════════════════

import 'package:sensei/features/surveys/data/remote/dto/survey_dto.dart';
import 'package:sensei/features/surveys/data/remote/dto/survey_question_dto.dart';
import 'package:sensei/features/surveys/domain/model/survey.dart';
import 'package:sensei/features/surveys/domain/model/survey_question.dart';

/// Converts a single [SurveyQuestionDto] to a domain [SurveyQuestion].
extension SurveyQuestionDtoMapper on SurveyQuestionDto {
  SurveyQuestion toDomain() {
    return SurveyQuestion(
      id: id,
      prompt: prompt,
      questionType: questionType,
      options: options,
      isRequired: isRequired,
    );
  }
}

/// Converts a list of [SurveyQuestionDto]s to domain models.
extension SurveyQuestionDtoListMapper on List<SurveyQuestionDto> {
  List<SurveyQuestion> toDomain() => map((dto) => dto.toDomain()).toList();
}

/// Converts a single [SurveyDto] to a domain [Survey].
extension SurveyDtoMapper on SurveyDto {
  Survey toDomain() {
    return Survey(
      id: id,
      title: title,
      description: description,
      questions: questions.toDomain(),
      estimatedMinutes: estimatedMinutes,
      deadline: DateTime.parse(deadline),
      isCompleted: isCompleted,
    );
  }
}

/// Converts a list of [SurveyDto]s to domain models.
extension SurveyDtoListMapper on List<SurveyDto> {
  List<Survey> toDomain() => map((dto) => dto.toDomain()).toList();
}
