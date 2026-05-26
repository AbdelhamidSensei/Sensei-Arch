// ═══════════════════════════════════════════════════════════════════
// FILE:     auth_providers.dart
// LAYER:    features/auth/di (Dependency Injection)
// PURPOSE:  Riverpod providers for the auth feature.
//
// PLAIN ENGLISH:
//   Wiring diagram for the auth feature: use cases and ViewModel.
//   Follows the same pattern as users_providers.dart.
//
// WHO CREATES ME:
//   Dart loads this when any provider in here is first accessed.
//
// WHO USES ME:
//   SignInScreen (via ref.watch) to get the ViewModel.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:sensei/core/di/core_providers.dart';
import 'package:sensei/features/auth/domain/usecase/mock_sign_in_use_case.dart';
import 'package:sensei/features/auth/domain/usecase/sign_out_use_case.dart';
import 'package:sensei/features/auth/presentation/sign_in_ui_state.dart';
import 'package:sensei/features/auth/presentation/sign_in_view_model.dart';

// ──────────────────────────────────────────────────────────────────
// DOMAIN LAYER (Use Cases)
// ──────────────────────────────────────────────────────────────────

/// Provides [MockSignInUseCase].
final mockSignInUseCaseProvider = Provider<MockSignInUseCase>((ref) {
  return MockSignInUseCase(
    tokenStore: ref.watch(secureTokenStoreProvider),
    logger: ref.watch(appLoggerProvider),
  );
});

/// Provides [SignOutUseCase].
final signOutUseCaseProvider = Provider<SignOutUseCase>((ref) {
  return SignOutUseCase(
    tokenStore: ref.watch(secureTokenStoreProvider),
    logger: ref.watch(appLoggerProvider),
  );
});

// ──────────────────────────────────────────────────────────────────
// PRESENTATION LAYER (ViewModel)
// ──────────────────────────────────────────────────────────────────

/// Provides the [SignInViewModel] and its [SignInUiState].
///
/// `.autoDispose` destroys the ViewModel when the sign-in screen
/// is no longer visible — preventing stale state on re-visit.
final signInViewModelProvider =
    StateNotifierProvider.autoDispose<SignInViewModel, SignInUiState>(
  (ref) {
    return SignInViewModel(
      mockSignInUseCase: ref.watch(mockSignInUseCaseProvider),
      logger: ref.watch(appLoggerProvider),
    );
  },
);
