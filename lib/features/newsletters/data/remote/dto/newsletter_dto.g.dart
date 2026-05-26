// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'newsletter_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_$NewsletterDtoImpl _$$NewsletterDtoImplFromJson(Map<String, dynamic> json) =>
    _$NewsletterDtoImpl(
      id: (json['id'] as num).toInt(),
      title: json['title'] as String,
      excerpt: json['excerpt'] as String,
      body: json['body'] as String,
      heroImageUrl: json['heroImageUrl'] as String,
      authorName: json['authorName'] as String,
      authorAvatarUrl: json['authorAvatarUrl'] as String,
      publishedAt: json['publishedAt'] as String,
      category: json['category'] as String,
      readTimeMinutes: (json['readTimeMinutes'] as num).toInt(),
      likes: (json['likes'] as num).toInt(),
    );

Map<String, dynamic> _$$NewsletterDtoImplToJson(_$NewsletterDtoImpl instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'excerpt': instance.excerpt,
      'body': instance.body,
      'heroImageUrl': instance.heroImageUrl,
      'authorName': instance.authorName,
      'authorAvatarUrl': instance.authorAvatarUrl,
      'publishedAt': instance.publishedAt,
      'category': instance.category,
      'readTimeMinutes': instance.readTimeMinutes,
      'likes': instance.likes,
    };
