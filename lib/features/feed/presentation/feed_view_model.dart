import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:vistream/core/result/resource.dart';
import 'package:vistream/features/feed/domain/video_summary.dart';
import 'package:vistream/features/search/data/search_repository.dart';

const feedCategories = ['Trending', 'Music', 'Gaming', 'News', 'Tech'];

class FeedViewModel extends StateNotifier<Resource<List<VideoSummary>>> {
  FeedViewModel(this._repo) : super(const ResourceLoading()) {
    load(feedCategories.first);
  }
  final SearchRepository _repo;

  Future<void> load(String category) async {
    state = const ResourceLoading();
    try {
      // "Trending" maps to a popular query; others use the chip text.
      final query = category == 'Trending' ? 'trending' : category;
      final results = await _repo.search(query);
      state = ResourceData(results);
    } catch (e) {
      state = ResourceError('Failed to load feed: $e');
    }
  }
}

final feedViewModelProvider =
    StateNotifierProvider<FeedViewModel, Resource<List<VideoSummary>>>((ref) {
  return FeedViewModel(ref.watch(searchRepositoryProvider));
});
