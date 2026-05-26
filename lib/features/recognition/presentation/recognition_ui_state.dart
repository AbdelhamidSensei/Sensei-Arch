import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:sensei/features/recognition/domain/model/shout_out.dart';
import 'package:sensei/features/recognition/domain/model/top_performer.dart';

part 'recognition_ui_state.freezed.dart';

/// UI state for the recognition screen.
@freezed
class RecognitionUiState with _$RecognitionUiState {
  const factory RecognitionUiState({
    @Default(false) bool isLoading,
    @Default(<TopPerformer>[]) List<TopPerformer> performers,
    @Default(<ShoutOut>[]) List<ShoutOut> shoutOuts,
    String? errorMessage,
  }) = _RecognitionUiState;
}
