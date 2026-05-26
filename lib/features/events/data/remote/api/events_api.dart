// ═══════════════════════════════════════════════════════════════════
// FILE:     events_api.dart
// LAYER:    data/remote (API)
// PURPOSE:  HTTP endpoints for the events feature.
//
// PLAIN ENGLISH:
//   Returns mock event data after a 400ms delay. Dio is injected but
//   unused — when real backends arrive, swap the body and the rest
//   of the stack is unaffected.
//
// WHO CREATES ME:
//   Riverpod provider in events_providers.dart.
//
// WHO USES ME:
//   EventsRepositoryImpl calls these to fetch remote data.
// ═══════════════════════════════════════════════════════════════════

import 'package:dio/dio.dart';

import 'package:sensei/features/events/data/remote/dto/event_dto.dart';
import 'package:sensei/features/events/data/remote/mock/mock_events.dart';

/// API for the events endpoints.
class EventsApi {
  EventsApi({required this.dio});
  final Dio dio;

  /// GET /events — fetches paginated events.
  ///
  /// TODO(backend): replace with `final r = await dio.get('/events', ...);`
  Future<List<EventDto>> getEvents({
    int page = 1,
    int limit = 20,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return MockEvents.all.skip((page - 1) * limit).take(limit).toList();
  }

  /// GET /events/{id} — fetches a single event.
  Future<EventDto> getEventById(int id) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return MockEvents.all.firstWhere((e) => e.id == id);
  }
}
