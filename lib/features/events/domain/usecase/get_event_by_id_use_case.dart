// ═══════════════════════════════════════════════════════════════════
// FILE:     get_event_by_id_use_case.dart
// LAYER:    domain (business logic)
// PURPOSE:  Fetches a single event by ID.
//
// WHO CREATES ME:
//   Riverpod provider in events_providers.dart.
//
// WHO USES ME:
//   EventDetailViewModel calls this.
// ═══════════════════════════════════════════════════════════════════

import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/events/domain/model/event.dart';
import 'package:sensei/features/events/domain/repository/events_repository.dart';

/// Fetches a single event by ID.
class GetEventByIdUseCase {
  GetEventByIdUseCase({
    required EventsRepository repository,
    required AppLogger logger,
  })  : _repository = repository,
        _logger = logger;

  final EventsRepository _repository;
  final AppLogger _logger;

  Stream<Resource<Event>> call(int id) {
    _logger.d('GetEventByIdUseCase invoked (id=$id)', useCase: 'GetEventByIdUseCase');
    return _repository.getEventById(id);
  }
}
