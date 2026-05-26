import 'package:freezed_annotation/freezed_annotation.dart';

part 'home_mood_ui_state.freezed.dart';

/// UI state for the mood section on the home screen.
@freezed
class HomeMoodUiState with _$HomeMoodUiState {
  const factory HomeMoodUiState({
    int? todaysMood,
    @Default(false) bool isSaving,
  }) = _HomeMoodUiState;
}
