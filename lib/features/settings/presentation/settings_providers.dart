import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:vistream/features/settings/domain/app_settings.dart';

/// Overridden in main() with the persisted value.
final appSettingsProvider =
    StateProvider<AppSettings>((ref) => const AppSettings());

/// Convenience selector used by the watch feature.
final preferredHeightProvider =
    Provider<int>((ref) => ref.watch(appSettingsProvider).preferredHeight);
