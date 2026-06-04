import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:vistream/core/result/resource.dart';
import 'package:vistream/features/feed/presentation/widgets/video_card.dart';
import 'package:vistream/features/search/presentation/search_view_model.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});
  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(searchViewModelProvider);
    return Scaffold(
      appBar: AppBar(
        title: TextField(
          controller: _controller,
          autofocus: true,
          textInputAction: TextInputAction.search,
          decoration: const InputDecoration(
            hintText: 'Search videos…',
            border: InputBorder.none,
          ),
          onSubmitted: (q) =>
              ref.read(searchViewModelProvider.notifier).search(q),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => ref
                .read(searchViewModelProvider.notifier)
                .search(_controller.text),
          ),
        ],
      ),
      body: switch (state) {
        ResourceLoading() => const Center(child: CircularProgressIndicator()),
        ResourceError(:final message) => Center(child: Text(message)),
        ResourceData(:final data) when data.isEmpty =>
          const Center(child: Text('Type a query and hit search')),
        ResourceData(:final data) => ListView.builder(
            padding: const EdgeInsets.only(top: 8),
            itemCount: data.length,
            itemBuilder: (_, i) => VideoCard(
              video: data[i],
              onTap: () => context.push('/watch/${data[i].id}'),
            ),
          ),
      },
    );
  }
}
