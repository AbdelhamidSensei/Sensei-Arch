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

  void _submit() {
    final q = _controller.text.trim();
    if (q.isEmpty) return;
    ref.read(searchViewModelProvider.notifier).search(q);
  }

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(searchViewModelProvider);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(8, 8, 8, 12),
              child: Row(
                children: [
                  IconButton(
                    icon: const Icon(Icons.arrow_back_rounded),
                    onPressed: () => Navigator.maybePop(context),
                  ),
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      autofocus: true,
                      textInputAction: TextInputAction.search,
                      onSubmitted: (_) => _submit(),
                      onChanged: (_) => setState(() {}),
                      decoration: InputDecoration(
                        hintText: 'Search videos…',
                        prefixIcon: const Icon(Icons.search_rounded),
                        suffixIcon: _controller.text.isEmpty
                            ? null
                            : IconButton(
                                icon: const Icon(Icons.close_rounded),
                                onPressed: () {
                                  _controller.clear();
                                  setState(() {});
                                },
                              ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: switch (state) {
                ResourceLoading() =>
                  const Center(child: CircularProgressIndicator()),
                ResourceError(:final message) =>
                  Center(child: Text(message)),
                ResourceData(:final data) when data.isEmpty => Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.search_rounded,
                            size: 64,
                            color: scheme.onSurfaceVariant
                                .withValues(alpha: 0.5)),
                        const SizedBox(height: 12),
                        Text('Search for any video',
                            style: theme.textTheme.titleMedium),
                        const SizedBox(height: 4),
                        Text('Type a query and hit enter',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            )),
                      ],
                    ),
                  ),
                ResourceData(:final data) => ListView.builder(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    itemCount: data.length,
                    itemBuilder: (_, i) => VideoCard(
                      video: data[i],
                      onTap: () => context.push('/watch/${data[i].id}'),
                    ),
                  ),
              },
            ),
          ],
        ),
      ),
    );
  }
}
