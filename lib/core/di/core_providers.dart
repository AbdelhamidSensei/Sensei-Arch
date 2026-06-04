// ═══════════════════════════════════════════════════════════════════
// FILE:     core_providers.dart
// LAYER:    core/di
// PURPOSE:  Riverpod providers for core dependencies (logger).
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:vistream/core/logger/app_logger.dart';
import 'package:vistream/core/logger/app_logger_impl.dart';

// ──────────────────────────────────────────────────────────────────
// LOGGER
// ──────────────────────────────────────────────────────────────────

/// Provides the single [AppLogger] instance used throughout the app.
final appLoggerProvider = Provider<AppLogger>((ref) {
  return AppLoggerImpl();
});
