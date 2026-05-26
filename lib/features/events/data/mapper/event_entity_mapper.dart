// ═══════════════════════════════════════════════════════════════════
// FILE:     event_entity_mapper.dart
// LAYER:    data/mapper
// PURPOSE:  Converts between Drift entities and domain Event.
//
// WHO USES ME:
//   EventsRepositoryImpl for cache read/write.
// ═══════════════════════════════════════════════════════════════════

import 'package:drift/drift.dart';

import 'package:sensei/core/database/app_database.dart';
import 'package:sensei/features/events/domain/model/event.dart';

/// Converts a Drift row to a domain [Event].
extension EventEntityMapper on EventsTableData {
  Event toDomain() {
    return Event(
      id: id,
      title: title,
      description: description,
      location: location,
      startsAt: startsAt,
      endsAt: endsAt,
      heroImageUrl: heroImageUrl,
      attendeesCount: attendeesCount,
      capacity: capacity,
      category: category,
      isRsvpd: isRsvpd,
    );
  }
}

/// Converts a list of Drift rows to domain models.
extension EventEntityListMapper on List<EventsTableData> {
  List<Event> toDomain() => map((e) => e.toDomain()).toList();
}

/// Converts a domain [Event] to a Drift companion for insertion.
extension EventToEntityMapper on Event {
  EventsTableCompanion toEntity() {
    return EventsTableCompanion(
      id: Value(id),
      title: Value(title),
      description: Value(description),
      location: Value(location),
      startsAt: Value(startsAt),
      endsAt: Value(endsAt),
      heroImageUrl: Value(heroImageUrl),
      attendeesCount: Value(attendeesCount),
      capacity: Value(capacity),
      category: Value(category),
      isRsvpd: Value(isRsvpd),
    );
  }
}
