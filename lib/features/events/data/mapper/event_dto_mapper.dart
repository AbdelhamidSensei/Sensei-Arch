// ═══════════════════════════════════════════════════════════════════
// FILE:     event_dto_mapper.dart
// LAYER:    data/mapper
// PURPOSE:  Converts EventDto -> Event domain model.
//
// WHO USES ME:
//   EventsRepositoryImpl after fetching from API.
// ═══════════════════════════════════════════════════════════════════

import 'package:sensei/features/events/data/remote/dto/event_dto.dart';
import 'package:sensei/features/events/domain/model/event.dart';

/// Converts a single [EventDto] to a domain [Event].
extension EventDtoMapper on EventDto {
  Event toDomain() {
    return Event(
      id: id,
      title: title,
      description: description,
      location: location,
      startsAt: DateTime.parse(startsAt),
      endsAt: DateTime.parse(endsAt),
      heroImageUrl: heroImageUrl,
      attendeesCount: attendeesCount,
      capacity: capacity,
      category: category,
      isRsvpd: isRsvpd,
    );
  }
}

/// Converts a list of [EventDto]s to domain models.
extension EventDtoListMapper on List<EventDto> {
  List<Event> toDomain() => map((dto) => dto.toDomain()).toList();
}
