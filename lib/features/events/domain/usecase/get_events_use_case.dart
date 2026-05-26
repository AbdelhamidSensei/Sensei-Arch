// ═══════════════════════════════════════════════════════════════════
// FILE:     get_events_use_case.dart
// LAYER:    domain (business logic)
// PURPOSE:  Fetches the paginated list of events.
//
// WHO CREATES ME:
//   Riverpod provider in events_providers.dart.
//
// WHO USES ME:
//   EventsListViewModel calls this.
// ═══════════════════════════════════════════════════════════════════

import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/events/domain/model/event.dart';
import 'package:sensei/features/events/domain/repository/events_repository.dart';

/// Fetches paginated events.
class GetEventsUseCase {
  GetEventsUseCase({
    required EventsRepository repository,
    required AppLogger logger,
  })  : _repository = repository,
        _logger = logger;

  final EventsRepository _repository;
  final AppLogger _logger;

  Stream<Resource<List<Event>>> call({int page = 1, int limit = 20}) {
    _logger.d('GetEventsUseCase invoked (page=$page)', useCase: 'GetEventsUseCase');
    return _repository.getEvents(page: page, limit: limit);
  }
}
