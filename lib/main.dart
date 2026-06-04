import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:media_kit/media_kit.dart';

import 'package:vistream/app/app.dart';
import 'package:vistream/features/settings/data/settings_service.dart';
import 'package:vistream/features/settings/presentation/settings_providers.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  MediaKit.ensureInitialized();
  final settings = await SettingsService.load();
  runApp(
    ProviderScope(
      overrides: [appSettingsProvider.overrideWith((ref) => settings)],
      child: const VistreamApp(),
    ),
  );
}
