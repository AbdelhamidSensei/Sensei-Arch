// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'top_performer_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$TopPerformerDtoImpl _$$TopPerformerDtoImplFromJson(
  Map<String, dynamic> json,
) => _$TopPerformerDtoImpl(
  id: (json['id'] as num).toInt(),
  employeeName: json['employeeName'] as String,
  role: json['role'] as String,
  branch: json['branch'] as String,
  photoUrl: json['photoUrl'] as String,
  monthlyPoints: (json['monthlyPoints'] as num).toInt(),
  achievement: json['achievement'] as String,
);

Map<String, dynamic> _$$TopPerformerDtoImplToJson(
  _$TopPerformerDtoImpl instance,
) => <String, dynamic>{
  'id': instance.id,
  'employeeName': instance.employeeName,
  'role': instance.role,
  'branch': instance.branch,
  'photoUrl': instance.photoUrl,
  'monthlyPoints': instance.monthlyPoints,
  'achievement': instance.achievement,
};
