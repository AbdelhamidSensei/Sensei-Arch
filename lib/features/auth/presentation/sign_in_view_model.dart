// ═══════════════════════════════════════════════════════════════════
// FILE:     sign_in_view_model.dart
// LAYER:    presentation (ViewModel)
// PURPOSE:  Manages sign-in state and delegates to MockSignInUseCase.
//
// PLAIN ENGLISH:
//   The brain behind the sign-in screen. Exposes `signIn()` and
//   `signInAsGuest()`. On success, sets `isSuccess = true` — the
//   screen listens via `ref.listen` and navigates. The ViewModel
//   never navigates directly (separation of concerns).
//
// WHO CREATES ME:
//   Riverpod provider in auth_providers.dart.
//
// WHO USES ME:
//   SignInScreen watches state and calls methods.
//
// WHAT I TALK TO:
//   MockSignInUseCase, AppLogger.
// ═══════════════════════════════════════════════════════════════════

import 'dart:async';

import 'package:sensei/core/base/base_view_model.dart';
import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/auth/domain/usecase/mock_sign_in_use_case.dart';
import 'package:sensei/features/auth/presentation/sign_in_ui_state.dart';

/// ViewModel for the sign-in screen.
///
/// PLAIN ENGLISH: handles the sign-in flow. Calls the use case,
/// listens to the Resource stream, and updates UI state. Does NOT
/// navigate — the screen handles navigation on success.
///
/// Called by: SignInScreen.
/// Calls: [MockSignInUseCase], [AppLogger].
class SignInViewModel extends BaseViewModel<SignInUiState> {
  SignInViewModel({
    required MockSignInUseCase mockSignInUseCase,
    required AppLogger logger,
  })  : _mockSignInUseCase = mockSignInUseCase,
        super(const SignInUiState(), logger: logger);

  final MockSignInUseCase _mockSignInUseCase;
  StreamSubscription<Resource<void>>? _subscription;

  /// Initiates the sign-in flow.
  ///
  /// [username] and [password] are passed through to the use case.
  /// The screen listens for `isSuccess == true` to navigate.
  void signIn(String username, String password) {
    logger.d('signIn() invoked', viewModel: 'SignInViewModel');
    _subscription?.cancel();

    _subscription = _mockSignInUseCase.call(username, password).listen(
      (resource) {
        switch (resource) {
          case ResourceLoading():
            emit(
              state.copyWith(isLoading: true, errorMessage: null),
              reason: 'Sign-in loading',
            );
          case ResourceSuccess():
            emit(
              state.copyWith(isLoading: false, isSuccess: true),
              reason: 'Sign-in success',
            );
          case ResourceError(error: final domainError):
            emit(
              state.copyWith(
                isLoading: false,
                errorMessage: 'Sign-in failed. Please try again.',
              ),
              reason: 'Sign-in error: $domainError',
            );
        }
      },
    );
  }

  /// Signs in as a guest (same flow, different log message).
  void signInAsGuest() {
    logger.d('signInAsGuest() invoked', viewModel: 'SignInViewModel');
    signIn('guest@idhholding.com', 'guest');
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}
