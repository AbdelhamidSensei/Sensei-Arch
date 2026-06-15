import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:youtube_explode_dart/youtube_explode_dart.dart';

import 'package:vistream/core/youtube/youtube_service.dart';
import 'package:vistream/features/settings/domain/app_settings.dart';
import 'package:vistream/features/settings/presentation/settings_providers.dart';
import 'package:vistream/features/watch/domain/watch_video.dart';

class StreamRepository {
  StreamRepository(this._yt, this._settings);
  final YoutubeExplode _yt;
  final AppSettings _settings;

  Future<WatchVideo> load(String videoId) async {
    final video = await _yt.videos.get(videoId);
    final manifest = await _yt.videos.streamsClient.getManifest(videoId);

    final muxed = manifest.muxed.toList()
      ..sort((a, b) => a.videoResolution.height.compareTo(b.videoResolution.height));
    final pref = _settings.preferredHeight;
    final chosen = muxed.firstWhere(
      (s) => s.videoResolution.height >= pref,
      orElse: () => muxed.isNotEmpty ? muxed.last : manifest.muxed.first,
    );

    return WatchVideo(
      id: video.id.value,
      title: video.title,
      author: video.author,
      thumbnailUrl: video.thumbnails.highResUrl,
      streamUrl: chosen.url.toString(),
      duration: video.duration,
      videoWidth: chosen.videoResolution.width,
      videoHeight: chosen.videoResolution.height,
    );
  }
}

final streamRepositoryProvider = Provider<StreamRepository>((ref) {
  return StreamRepository(
    ref.watch(youtubeServiceProvider),
    ref.watch(appSettingsProvider),
  );
});
