// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'event_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$EventDtoImpl _$$EventDtoImplFromJson(Map<String, dynamic> json) =>
    _$EventDtoImpl(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      description: json['description'] as String,
      location: json['location'] as String,
      startsAt: json['startsAt'] as String,
      endsAt: json['endsAt'] as String,
      heroImageUrl: json['heroImageUrl'] as String,
      attendeesCount: (json['attendeesCount'] as num).toInt(),
      capacity: (json['capacity'] as num).toInt(),
      category: json['category'] as String,
      isRsvpd: json['isRsvpd'] as bool? ?? false,
    );

Map<String, dynamic> _$$EventDtoImplToJson(_$EventDtoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'location': instance.location,
      'startsAt': instance.startsAt,
      'endsAt': instance.endsAt,
      'heroImageUrl': instance.heroImageUrl,
      'attendeesCount': instance.attendeesCount,
      'capacity': instance.capacity,
      'category': instance.category,
      'isRsvpd': instance.isRsvpd,
    };
