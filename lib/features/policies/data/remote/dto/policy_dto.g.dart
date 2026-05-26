// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'policy_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$PolicyDtoImpl _$$PolicyDtoImplFromJson(Map<String, dynamic> json) =>
    _$PolicyDtoImpl(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      category: json['category'] as String,
      body: json['body'] as String,
      lastUpdated: json['lastUpdated'] as String,
    );

Map<String, dynamic> _$$PolicyDtoImplToJson(_$PolicyDtoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'category': instance.category,
      'body': instance.body,
      'lastUpdated': instance.lastUpdated,
    };
