// ═══════════════════════════════════════════════════════════════════
// FILE:     events_providers.dart
// LAYER:    features/events/di
// PURPOSE:  Riverpod providers for the events feature.
//
// PLAIN ENGLISH:
//   Wiring diagram for events: API, DAO, Repository, UseCases,
//   ViewModels. Mirrors newsletters_providers.dart exactly.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:sensei/core/di/core_providers.dart';
import 'package:sensei/features/events/data/local/dao/events_dao.dart';
import 'package:sensei/features/events/data/remote/api/events_api.dart';
import 'package:sensei/features/events/data/repository/events_repository_impl.dart';
import 'package:sensei/features/events/domain/repository/events_repository.dart';
import 'package:sensei/features/events/domain/usecase/get_event_by_id_use_case.dart';
import 'package:sensei/features/events/domain/usecase/get_events_use_case.dart';
import 'package:sensei/features/events/domain/usecase/toggle_rsvp_use_case.dart';
import 'package:sensei/features/events/presentation/detail/event_detail_ui_state.dart';
import 'package:sensei/features/events/presentation/detail/event_detail_view_model.dart';
import 'package:sensei/features/events/presentation/list/events_list_ui_state.dart';
import 'package:sensei/features/events/presentation/list/events_list_view_model.dart';

// ── DAO ──────────────────────────────────────────────────────────
final eventsDaoProvider = Provider<EventsDao>((ref) {
  return EventsDao(ref.watch(appDatabaseProvider));
});

// ── API ──────────────────────────────────────────────────────────
final eventsApiProvider = Provider<EventsApi>((ref) {
  return EventsApi(dio: ref.watch(dioProvider));
});

// ── Repository ───────────────────────────────────────────────────
final eventsRepositoryProvider = Provider<EventsRepository>((ref) {
  return EventsRepositoryImpl(
    api: ref.watch(eventsApiProvider),
    dao: ref.watch(eventsDaoProvider),
    logger: ref.watch(appLoggerProvider),
  );
});

// ── Use Cases ────────────────────────────────────────────────────
final getEventsUseCaseProvider = Provider<GetEventsUseCase>((ref) {
  return GetEventsUseCase(
    repository: ref.watch(eventsRepositoryProvider),
    logger: ref.watch(appLoggerProvider),
  );
});

final getEventByIdUseCaseProvider = Provider<GetEventByIdUseCase>((ref) {
  return GetEventByIdUseCase(
    repository: ref.watch(eventsRepositoryProvider),
    logger: ref.watch(appLoggerProvider),
  );
});

final toggleRsvpUseCaseProvider = Provider<ToggleRsvpUseCase>((ref) {
  return ToggleRsvpUseCase(
    repository: ref.watch(eventsRepositoryProvider),
    logger: ref.watch(appLoggerProvider),
  );
});

// ── ViewModels ───────────────────────────────────────────────────
final eventsListViewModelProvider = StateNotifierProvider.autoDispose<
    EventsListViewModel, EventsListUiState>(
  (ref) {
    return EventsListViewModel(
      getEventsUseCase: ref.watch(getEventsUseCaseProvider),
      logger: ref.watch(appLoggerProvider),
    );
  },
);

final eventDetailViewModelProvider = StateNotifierProvider.autoDispose
    .family<EventDetailViewModel, EventDetailUiState, int>(
  (ref, id) {
    return EventDetailViewModel(
      eventId: id,
      getEventByIdUseCase: ref.watch(getEventByIdUseCaseProvider),
      toggleRsvpUseCase: ref.watch(toggleRsvpUseCaseProvider),
      logger: ref.watch(appLoggerProvider),
    );
  },
);
