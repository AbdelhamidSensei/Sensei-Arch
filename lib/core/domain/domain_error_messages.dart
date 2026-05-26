// ═══════════════════════════════════════════════════════════════════
// FILE:     domain_error_messages.dart
// LAYER:    core/domain
// PURPOSE:  Maps DomainError sealed subtypes to user-facing messages.
//
// PLAIN ENGLISH:
//   Previously each ViewModel had its own _mapErrorToMessage that used
//   fragile runtimeType.toString() matching. This utility replaces all
//   of them with a single, type-safe sealed switch. Every ViewModel
//   calls `messageFor(error)` and gets back a human-readable string.
//
// WHO CREATES ME:
//   Nobody — it's a static utility.
//
// WHO USES ME:
//   ViewModels call `DomainErrorMessages.messageFor(error)` when
//   mapping a Resource.error to a UiState.errorMessage.
//
// WHAT I TALK TO:
//   DomainError subtypes — reads them, produces Strings.
// ═══════════════════════════════════════════════════════════════════

import 'package:sensei/core/domain/domain_error.dart';

/// Maps [DomainError] subtypes to user-facing messages using a proper
/// sealed switch — no fragile string matching on runtimeType.
///
/// PLAIN ENGLISH: the single place in the app that decides what error
/// message the user sees. Change the wording here and every screen
/// updates. We'll add Arabic translations later.
///
/// Called by: ViewModels.
/// Calls: nothing.
abstract final class DomainErrorMessages {
  /// Returns a user-friendly English message for the given [error].
  static String messageFor(DomainError error) {
    return switch (error) {
      NetworkError() =>
        'No internet connection. Please check your network.',
      UnauthorizedError() =>
        'Session expired. Please log in again.',
      ServerError(:final code, :final message) =>
        message ?? 'Server error ($code). Please try again later.',
      ValidationError(:final field, :final reason) =>
        '$field: $reason',
      UnknownError() =>
        'Something went wrong. Please try again.',
    };
  }
}
