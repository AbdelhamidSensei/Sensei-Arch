import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:youtube_explode_dart/youtube_explode_dart.dart';

import 'package:vistream/core/youtube/youtube_service.dart';
import 'package:vistream/features/feed/data/video_mapper.dart';
import 'package:vistream/features/feed/domain/video_summary.dart';

class SearchRepository {
  SearchRepository(this._yt);
  final YoutubeExplode _yt;

  Future<List<VideoSummary>> search(String query) async {
    final results = await _yt.search.search(query);
    return results.map(mapVideoToSummary).toList();
  }
}

final searchRepositoryProvider = Provider<SearchRepository>((ref) {
  return SearchRepository(ref.watch(youtubeServiceProvider));
});
