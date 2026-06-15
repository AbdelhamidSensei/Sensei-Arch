import 'package:audio_service/audio_service.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:vistream/core/audio/vistream_audio_handler.dart';

/// Lazily initialises the AudioService and caches the handler.
/// Wrapped in try/catch so a service-init failure cannot prevent app
/// startup or video playback — only the notification will be missing.
final audioHandlerProvider = FutureProvider<VistreamAudioHandler?>((ref) async {
  try {
    return await AudioService.init<VistreamAudioHandler>(
      builder: VistreamAudioHandler.new,
      config: const AudioServiceConfig(
        androidNotificationChannelId: 'com.vistream.audio.channel',
        androidNotificationChannelName: 'Vistream playback',
        androidNotificationOngoing: true,
        androidStopForegroundOnPause: true,
        androidNotificationIcon: 'mipmap/ic_launcher',
      ),
    );
  } catch (e, st) {
    debugPrint('AudioService init failed: $e\n$st');
    return null;
  }
});
