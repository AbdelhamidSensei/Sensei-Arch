// ═══════════════════════════════════════════════════════════════════
// FILE:     events_repository.dart
// LAYER:    domain (repository interface)
// PURPOSE:  Contract for accessing event data from any source.
//
// WHO USES ME:
//   Use cases depend on this interface (not the implementation).
// ═══════════════════════════════════════════════════════════════════

import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/events/domain/model/event.dart';

/// Contract for accessing event data.
abstract class EventsRepository {
  /// Fetches events. Emits loading -> cache -> network result.
  Stream<Resource<List<Event>>> getEvents({int page = 1, int limit = 20});

  /// Fetches a single event by [id].
  Stream<Resource<Event>> getEventById(int id);

  /// Toggles RSVP for the given event.
  Future<void> toggleRsvp(int id, {required bool isRsvpd});
}
