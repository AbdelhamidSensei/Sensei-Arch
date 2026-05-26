// ═══════════════════════════════════════════════════════════════════
// FILE:     event.dart
// LAYER:    domain (pure business model)
// PURPOSE:  The domain model representing an Event in the app.
//
// PLAIN ENGLISH:
//   What an "Event" means to our app — not what the server sends
//   (that's the DTO), not what the database stores (that's the Entity).
//   Immutable via Freezed. Only contains fields the UI actually needs.
//
// WHO CREATES ME:
//   Mappers convert DTOs/Entities -> this model.
//
// WHO USES ME:
//   UseCases return me; ViewModels display me; UI renders me.
// ═══════════════════════════════════════════════════════════════════

import 'package:freezed_annotation/freezed_annotation.dart';

part 'event.freezed.dart';

/// A domain model representing an event.
@freezed
class Event with _$Event {
  const factory Event({
    required int id,
    required String title,
    required String description,
    required String location,
    required DateTime startsAt,
    required DateTime endsAt,
    required String heroImageUrl,
    required int attendeesCount,
    required int capacity,
    required String category,
    @Default(false) bool isRsvpd,
  }) = _Event;
}
