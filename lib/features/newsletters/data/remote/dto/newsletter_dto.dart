// ═══════════════════════════════════════════════════════════════════
// FILE:     newsletter_dto.dart
// LAYER:    data/remote (Data Transfer Object)
// PURPOSE:  Mirrors the JSON shape returned by the newsletters endpoint.
//
// PLAIN ENGLISH:
//   The DTO matches what the server would send. DateTime is an ISO
//   string in JSON. We NEVER use DTOs in the UI — we convert them
//   to domain models first via mappers.
//
// WHO CREATES ME:
//   json_serializable generates fromJson; the API returns these.
//
// WHO USES ME:
//   NewslettersRepositoryImpl maps me to Newsletter domain model.
// ═══════════════════════════════════════════════════════════════════

import 'package:freezed_annotation/freezed_annotation.dart';

part 'newsletter_dto.freezed.dart';
part 'newsletter_dto.g.dart';

/// DTO matching the server JSON for a newsletter article.
@freezed
class NewsletterDto with _$NewsletterDto {
  const factory NewsletterDto({
    required int id,
    required String title,
    required String excerpt,
    required String body,
    required String heroImageUrl,
    required String authorName,
    required String authorAvatarUrl,
    required String publishedAt,
    required String category,
    required int readTimeMinutes,
    required int likes,
  }) = _NewsletterDto;

  factory NewsletterDto.fromJson(Map<String, dynamic> json) =>
      _$NewsletterDtoFromJson(json);
}
