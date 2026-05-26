// ═══════════════════════════════════════════════════════════════════
// FILE:     sign_out_use_case.dart
// LAYER:    domain (business logic)
// PURPOSE:  Clears all auth state to sign the user out.
//
// PLAIN ENGLISH:
//   Deletes the mock auth token and any real tokens from secure
//   storage. After this, the router guard will redirect to /sign-in.
//   Wired from Profile in Phase 9.
//
// WHO CREATES ME:
//   Riverpod provider in auth_providers.dart.
//
// WHO USES ME:
//   Profile screen's logout button (Phase 9).
//
// WHAT I TALK TO:
//   SecureTokenStore (clears tokens), AppLogger.
// ═══════════════════════════════════════════════════════════════════

import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/security/secure_token_store.dart';

/// Clears auth tokens to sign the user out.
///
/// PLAIN ENGLISH: the "log out" action. Deletes the mock token so
/// the router guard kicks the user back to /sign-in on next navigation.
///
/// Called by: Profile screen (Phase 9).
/// Calls: [SecureTokenStore], [AppLogger].
class SignOutUseCase {
  SignOutUseCase({
    required SecureTokenStore tokenStore,
    required AppLogger logger,
  })  : _tokenStore = tokenStore,
        _logger = logger;

  final SecureTokenStore _tokenStore;
  final AppLogger _logger;

  /// Executes sign-out.
  Future<void> call() async {
    _logger.d('SignOutUseCase invoked', useCase: 'SignOutUseCase');
    await _tokenStore.clearMockAuthToken();
    await _tokenStore.clear();
    _logger.i('Sign-out complete', useCase: 'SignOutUseCase');
  }
}
