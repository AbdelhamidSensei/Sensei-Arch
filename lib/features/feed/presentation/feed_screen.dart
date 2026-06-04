import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:vistream/core/result/resource.dart';
import 'package:vistream/features/feed/presentation/feed_view_model.dart';
import 'package:vistream/features/feed/presentation/widgets/video_card.dart';

class FeedScreen extends ConsumerStatefulWidget {
  const FeedScreen({super.key});
  @override
  ConsumerState<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends ConsumerState<FeedScreen> {
  String _selected = feedCategories.first;

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(feedViewModelProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Vistream'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => context.push('/search'),
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 44,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              itemCount: feedCategories.length,
              separatorBuilder: (context, index) => const SizedBox(width: 8),
              itemBuilder: (_, i) {
                final cat = feedCategories[i];
                return Center(
                  child: ChoiceChip(
                    label: Text(cat),
                    selected: _selected == cat,
                    onSelected: (_) {
                      setState(() => _selected = cat);
                      ref.read(feedViewModelProvider.notifier).load(cat);
                    },
                  ),
                );
              },
            ),
          ),
          Expanded(
            child: switch (state) {
              ResourceLoading() =>
                const Center(child: CircularProgressIndicator()),
              ResourceError(:final message) => Center(child: Text(message)),
              ResourceData(:final data) => RefreshIndicator(
                  onRefresh: () =>
                      ref.read(feedViewModelProvider.notifier).load(_selected),
                  child: ListView.builder(
                    padding: const EdgeInsets.only(top: 8),
                    itemCount: data.length,
                    itemBuilder: (_, i) => VideoCard(
                      video: data[i],
                      onTap: () => context.push('/watch/${data[i].id}'),
                    ),
                  ),
                ),
            },
          ),
        ],
      ),
    );
  }
}
