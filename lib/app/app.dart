import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:vistream/app/router.dart';
import 'package:vistream/app/theme.dart';
import 'package:vistream/features/download/application/download_controller.dart';

class VistreamApp extends ConsumerWidget {
  const VistreamApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(routerProvider);
    // Eagerly instantiate the download controller so its prefs restore +
    // notification channel init run at startup (instead of on first tap).
    ref.watch(downloadControllerProvider);
    return MaterialApp.router(
      title: 'Vistream',
      debugShowCheckedModeBanner: false,
      theme: buildLightTheme(),
      darkTheme: buildDarkTheme(),
      themeMode: ThemeMode.system,
      routerConfig: router,
    );
  }
}
