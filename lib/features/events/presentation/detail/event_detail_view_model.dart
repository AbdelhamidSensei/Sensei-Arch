import 'dart:async';

import 'package:sensei/core/base/base_view_model.dart';
import 'package:sensei/core/domain/domain_error_messages.dart';
import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/events/domain/usecase/get_event_by_id_use_case.dart';
import 'package:sensei/features/events/domain/usecase/toggle_rsvp_use_case.dart';
import 'package:sensei/features/events/presentation/detail/event_detail_ui_state.dart';

/// ViewModel for the event detail screen.
class EventDetailViewModel extends BaseViewModel<EventDetailUiState> {
  EventDetailViewModel({
    required int eventId,
    required GetEventByIdUseCase getEventByIdUseCase,
    required ToggleRsvpUseCase toggleRsvpUseCase,
    required AppLogger logger,
  })  : _eventId = eventId,
        _getEventByIdUseCase = getEventByIdUseCase,
        _toggleRsvpUseCase = toggleRsvpUseCase,
        super(const EventDetailUiState(), logger: logger) {
    _load();
  }

  final int _eventId;
  final GetEventByIdUseCase _getEventByIdUseCase;
  final ToggleRsvpUseCase _toggleRsvpUseCase;
  StreamSubscription<Resource<dynamic>>? _subscription;

  void _load() {
    logger.d('load event $_eventId', viewModel: 'EventDetailViewModel');
    _subscription?.cancel();

    _subscription = _getEventByIdUseCase.call(_eventId).listen(
      (resource) {
        switch (resource) {
          case ResourceLoading():
            emit(state.copyWith(isLoading: true, errorMessage: null), reason: 'Loading');
          case ResourceSuccess(data: final event):
            emit(state.copyWith(isLoading: false, event: event), reason: 'Loaded');
          case ResourceError(error: final e):
            emit(
              state.copyWith(isLoading: false, errorMessage: DomainErrorMessages.messageFor(e)),
              reason: 'Error',
            );
        }
      },
    );
  }

  /// Toggles RSVP and reloads the event to pick up the Drift change.
  Future<void> toggleRsvp() async {
    final event = state.event;
    if (event == null) return;

    final newRsvp = !event.isRsvpd;
    logger.d('toggleRsvp(id=$_eventId, newValue=$newRsvp)', viewModel: 'EventDetailViewModel');

    await _toggleRsvpUseCase.call(_eventId, isRsvpd: newRsvp);

    // Optimistic update
    emit(
      state.copyWith(event: event.copyWith(isRsvpd: newRsvp)),
      reason: 'RSVP toggled',
    );
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}
