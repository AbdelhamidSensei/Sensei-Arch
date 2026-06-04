import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:media_kit/media_kit.dart';

import 'package:vistream/app/app.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // media_kit must be initialized before any Player is created.
  MediaKit.ensureInitialized();
  runApp(const ProviderScope(child: VistreamApp()));
}
