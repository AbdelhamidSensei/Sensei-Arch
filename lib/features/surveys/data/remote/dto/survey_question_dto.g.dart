// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'survey_question_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SurveyQuestionDtoImpl _$$SurveyQuestionDtoImplFromJson(
  Map<String, dynamic> json,
) => _$SurveyQuestionDtoImpl(
  id: (json['id'] as num).toInt(),
  prompt: json['prompt'] as String,
  questionType: json['questionType'] as String,
  options:
      (json['options'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const <String>[],
  isRequired: json['isRequired'] as bool? ?? true,
);

Map<String, dynamic> _$$SurveyQuestionDtoImplToJson(
  _$SurveyQuestionDtoImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'prompt': instance.prompt,
  'questionType': instance.questionType,
  'options': instance.options,
  'isRequired': instance.isRequired,
};
