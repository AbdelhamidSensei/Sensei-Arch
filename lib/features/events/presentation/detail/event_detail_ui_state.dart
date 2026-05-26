import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:sensei/features/events/domain/model/event.dart';

part 'event_detail_ui_state.freezed.dart';

/// UI state for the event detail screen.
@freezed
class EventDetailUiState with _$EventDetailUiState {
  const factory EventDetailUiState({
    @Default(false) bool isLoading,
    Event? event,
    String? errorMessage,
  }) = _EventDetailUiState;
}
