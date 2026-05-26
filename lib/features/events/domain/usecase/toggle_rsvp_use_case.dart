// ═══════════════════════════════════════════════════════════════════
// FILE:     toggle_rsvp_use_case.dart
// LAYER:    domain (business logic)
// PURPOSE:  Toggles the RSVP status of an event in local cache.
//
// WHO CREATES ME:
//   Riverpod provider in events_providers.dart.
//
// WHO USES ME:
//   EventDetailViewModel calls this when user taps RSVP.
// ═══════════════════════════════════════════════════════════════════

import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/features/events/domain/repository/events_repository.dart';

/// Toggles RSVP status for an event.
class ToggleRsvpUseCase {
  ToggleRsvpUseCase({
    required EventsRepository repository,
    required AppLogger logger,
  })  : _repository = repository,
        _logger = logger;

  final EventsRepository _repository;
  final AppLogger _logger;

  Future<void> call(int eventId, {required bool isRsvpd}) {
    _logger.d('ToggleRsvpUseCase invoked (id=$eventId, rsvp=$isRsvpd)', useCase: 'ToggleRsvpUseCase');
    return _repository.toggleRsvp(eventId, isRsvpd: isRsvpd);
  }
}
