import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:sensei/features/mood/domain/model/mood_entry.dart';

part 'mood_history_ui_state.freezed.dart';

/// UI state for the mood history screen.
@freezed
class MoodHistoryUiState with _$MoodHistoryUiState {
  const factory MoodHistoryUiState({
    @Default(false) bool isLoading,
    @Default(<MoodEntry>[]) List<MoodEntry> entries,
    @Default(0.0) double averageMood,
    String? errorMessage,
  }) = _MoodHistoryUiState;
}
