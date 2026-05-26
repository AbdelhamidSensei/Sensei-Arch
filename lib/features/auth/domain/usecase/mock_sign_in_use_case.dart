// ═══════════════════════════════════════════════════════════════════
// FILE:     mock_sign_in_use_case.dart
// LAYER:    domain (business logic)
// PURPOSE:  Simulates a sign-in operation for the prototype demo.
//
// PLAIN ENGLISH:
//   Takes a username and password, waits 1.2 seconds to simulate a
//   network call, then saves a mock auth token. Returns a Stream of
//   Resource<void> so the ViewModel can show loading → success flow.
//
// WHO CREATES ME:
//   Riverpod provider in auth_providers.dart.
//
// WHO USES ME:
//   SignInViewModel calls this when the user taps "Sign In".
//
// WHAT I TALK TO:
//   SecureTokenStore (saves the mock token), AppLogger.
// ═══════════════════════════════════════════════════════════════════

import 'package:sensei/core/domain/domain_error.dart';
import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/core/security/secure_token_store.dart';

/// Simulates sign-in by saving a mock auth token after a delay.
///
/// PLAIN ENGLISH: the "log in" action. Waits 1.2s to look real,
/// then writes a mock token to secure storage. The ViewModel listens
/// to the Resource stream to show loading → success.
///
/// Called by: SignInViewModel.
/// Calls: [SecureTokenStore], [AppLogger].
class MockSignInUseCase {
  MockSignInUseCase({
    required SecureTokenStore tokenStore,
    required AppLogger logger,
  })  : _tokenStore = tokenStore,
        _logger = logger;

  final SecureTokenStore _tokenStore;
  final AppLogger _logger;

  /// Executes the mock sign-in.
  ///
  /// [username] and [password] are accepted for API shape but not validated
  /// in the prototype — any input succeeds.
  Stream<Resource<void>> call(String username, String password) async* {
    _logger.d(
      'MockSignInUseCase invoked for $username',
      useCase: 'MockSignInUseCase',
    );

    yield Resource.loading();

    // Simulate realistic network latency.
    await Future<void>.delayed(const Duration(milliseconds: 1200));

    try {
      await _tokenStore.saveMockAuthToken();
      _logger.i('Mock sign-in successful', useCase: 'MockSignInUseCase');
      yield Resource.success(null);
    } catch (e) {
      _logger.e('Mock sign-in failed', useCase: 'MockSignInUseCase', error: e);
      yield Resource.error(
        const UnknownError(),
      );
    }
  }
}
