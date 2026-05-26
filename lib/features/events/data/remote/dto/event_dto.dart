// ═══════════════════════════════════════════════════════════════════
// FILE:     event_dto.dart
// LAYER:    data/remote (Data Transfer Object)
// PURPOSE:  Mirrors the JSON shape returned by the events endpoint.
//
// PLAIN ENGLISH:
//   The DTO matches what the server would send. DateTime fields are
//   ISO strings in JSON. We NEVER use DTOs in the UI — we convert
//   them to domain models first via mappers.
//
// WHO CREATES ME:
//   json_serializable generates fromJson; the API returns these.
//
// WHO USES ME:
//   EventsRepositoryImpl maps me to Event domain model.
// ═══════════════════════════════════════════════════════════════════

import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_dto.freezed.dart';
part 'event_dto.g.dart';

/// DTO matching the server JSON for an event.
@freezed
class EventDto with _$EventDto {
  const factory EventDto({
    required int id,
    required String title,
    required String description,
    required String location,
    required String startsAt,
    required String endsAt,
    required String heroImageUrl,
    required int attendeesCount,
    required int capacity,
    required String category,
    @Default(false) bool isRsvpd,
  }) = _EventDto;

  factory EventDto.fromJson(Map<String, dynamic> json) =>
      _$EventDtoFromJson(json);
}
