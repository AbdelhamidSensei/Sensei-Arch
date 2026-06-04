import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:vistream/core/result/resource.dart';
import 'package:vistream/features/feed/domain/video_summary.dart';
import 'package:vistream/features/search/data/search_repository.dart';

class SearchViewModel extends StateNotifier<Resource<List<VideoSummary>>> {
  SearchViewModel(this._repo) : super(const ResourceData([]));
  final SearchRepository _repo;

  Future<void> search(String query) async {
    if (query.trim().isEmpty) {
      state = const ResourceData([]);
      return;
    }
    state = const ResourceLoading();
    try {
      final results = await _repo.search(query.trim());
      state = ResourceData(results);
    } catch (e) {
      state = ResourceError('Search failed: $e');
    }
  }
}

final searchViewModelProvider =
    StateNotifierProvider<SearchViewModel, Resource<List<VideoSummary>>>((ref) {
  return SearchViewModel(ref.watch(searchRepositoryProvider));
});
