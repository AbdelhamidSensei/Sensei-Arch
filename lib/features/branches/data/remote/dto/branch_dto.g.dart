// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'branch_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$BranchDtoImpl _$$BranchDtoImplFromJson(Map<String, dynamic> json) =>
    _$BranchDtoImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      region: json['region'] as String,
      manager: json['manager'] as String,
      employeeCount: (json['employeeCount'] as num).toInt(),
      performanceScore: (json['performanceScore'] as num).toInt(),
      trendDirection: json['trendDirection'] as String,
      heroImageUrl: json['heroImageUrl'] as String,
    );

Map<String, dynamic> _$$BranchDtoImplToJson(_$BranchDtoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'region': instance.region,
      'manager': instance.manager,
      'employeeCount': instance.employeeCount,
      'performanceScore': instance.performanceScore,
      'trendDirection': instance.trendDirection,
      'heroImageUrl': instance.heroImageUrl,
    };
