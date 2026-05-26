// ═══════════════════════════════════════════════════════════════════
// FILE:     sign_in_ui_state.dart
// LAYER:    presentation (state)
// PURPOSE:  Immutable state for the sign-in screen.
//
// PLAIN ENGLISH:
//   Tracks whether the sign-in request is in progress and whether
//   an error message should be shown. The ViewModel emits new
//   instances of this; the screen reads them to decide what to draw.
//
// WHO CREATES ME:
//   SignInViewModel creates/updates via copyWith.
//
// WHO USES ME:
//   SignInScreen reads to render loading spinner or error.
// ═══════════════════════════════════════════════════════════════════

import 'package:freezed_annotation/freezed_annotation.dart';

part 'sign_in_ui_state.freezed.dart';

/// The UI state for the sign-in screen.
///
/// PLAIN ENGLISH: one object describing everything the sign-in screen
/// needs — is it loading? Is there an error? Did sign-in succeed?
@freezed
class SignInUiState with _$SignInUiState {
  const factory SignInUiState({
    @Default(false) bool isLoading,
    String? errorMessage,
    @Default(false) bool isSuccess,
  }) = _SignInUiState;
}
