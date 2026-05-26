// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'survey_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$SurveyDtoImpl _$$SurveyDtoImplFromJson(Map<String, dynamic> json) =>
    _$SurveyDtoImpl(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      description: json['description'] as String,
      questions: (json['questions'] as List<dynamic>)
          .map((e) => SurveyQuestionDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      estimatedMinutes: (json['estimatedMinutes'] as num).toInt(),
      deadline: json['deadline'] as String,
      isCompleted: json['isCompleted'] as bool? ?? false,
    );

Map<String, dynamic> _$$SurveyDtoImplToJson(_$SurveyDtoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'questions': instance.questions,
      'estimatedMinutes': instance.estimatedMinutes,
      'deadline': instance.deadline,
      'isCompleted': instance.isCompleted,
    };
