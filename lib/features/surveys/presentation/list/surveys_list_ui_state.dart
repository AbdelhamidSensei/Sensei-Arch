// ═══════════════════════════════════════════════════════════════════
// FILE:     surveys_list_ui_state.dart
// LAYER:    presentation (UI state)
// PURPOSE:  Immutable state for the surveys list screen.
//
// PLAIN ENGLISH:
//   Everything the surveys list screen needs to render itself:
//   loading flag, list of surveys, and an optional error message.
// ═══════════════════════════════════════════════════════════════════

import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:sensei/features/surveys/domain/model/survey.dart';

part 'surveys_list_ui_state.freezed.dart';

/// UI state for the surveys list screen.
@freezed
class SurveysListUiState with _$SurveysListUiState {
  const factory SurveysListUiState({
    @Default(false) bool isLoading,
    @Default(<Survey>[]) List<Survey> items,
    String? errorMessage,
  }) = _SurveysListUiState;
}
