import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:sensei/features/events/domain/model/event.dart';

part 'events_list_ui_state.freezed.dart';

/// UI state for the events list screen.
@freezed
class EventsListUiState with _$EventsListUiState {
  const factory EventsListUiState({
    @Default(false) bool isLoading,
    @Default(<Event>[]) List<Event> items,
    String? errorMessage,
    @Default(false) bool isRefreshing,
  }) = _EventsListUiState;
}
