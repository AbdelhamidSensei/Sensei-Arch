import 'dart:async';

import 'package:sensei/core/base/base_view_model.dart';
import 'package:sensei/core/domain/domain_error_messages.dart';
import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/events/domain/usecase/get_events_use_case.dart';
import 'package:sensei/features/events/presentation/list/events_list_ui_state.dart';

/// ViewModel for the events list screen.
class EventsListViewModel extends BaseViewModel<EventsListUiState> {
  EventsListViewModel({
    required GetEventsUseCase getEventsUseCase,
    required AppLogger logger,
  })  : _getEventsUseCase = getEventsUseCase,
        super(const EventsListUiState(), logger: logger) {
    loadEvents();
  }

  final GetEventsUseCase _getEventsUseCase;
  StreamSubscription<Resource<List<dynamic>>>? _subscription;

  void loadEvents() {
    logger.d('loadEvents()', viewModel: 'EventsListViewModel');
    _subscription?.cancel();

    _subscription = _getEventsUseCase.call().listen(
      (resource) {
        switch (resource) {
          case ResourceLoading():
            emit(
              state.copyWith(isLoading: true, errorMessage: null),
              reason: 'Loading started',
            );
          case ResourceSuccess(data: final items):
            emit(
              state.copyWith(isLoading: false, items: items, errorMessage: null),
              reason: 'Events loaded (${items.length})',
            );
          case ResourceError(error: final domainError):
            emit(
              state.copyWith(
                isLoading: false,
                errorMessage: DomainErrorMessages.messageFor(domainError),
              ),
              reason: 'Error',
            );
        }
      },
    );
  }

  void refresh() {
    logger.d('refresh()', viewModel: 'EventsListViewModel');
    loadEvents();
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}
