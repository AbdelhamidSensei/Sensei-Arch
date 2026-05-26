// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'employee_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EmployeeDtoImpl _$$EmployeeDtoImplFromJson(Map<String, dynamic> json) =>
    _$EmployeeDtoImpl(
      id: (json['id'] as num).toInt(),
      name: json['name'] as String,
      role: json['role'] as String,
      branch: json['branch'] as String,
      avatarUrl: json['avatarUrl'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      joinedDate: json['joinedDate'] as String,
      bio: json['bio'] as String,
      isHrbp: json['isHrbp'] as bool? ?? false,
      department: json['department'] as String,
      reportsToId: (json['reportsToId'] as num?)?.toInt(),
    );

Map<String, dynamic> _$$EmployeeDtoImplToJson(_$EmployeeDtoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'name': instance.name,
      'role': instance.role,
      'branch': instance.branch,
      'avatarUrl': instance.avatarUrl,
      'email': instance.email,
      'phone': instance.phone,
      'joinedDate': instance.joinedDate,
      'bio': instance.bio,
      'isHrbp': instance.isHrbp,
      'department': instance.department,
      'reportsToId': instance.reportsToId,
    };
