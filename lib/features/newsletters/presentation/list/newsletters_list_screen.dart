import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:sensei/core/widgets/empty_state.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/features/newsletters/di/newsletters_providers.dart';
import 'package:sensei/features/newsletters/presentation/list/widgets/newsletter_list_item.dart';
import 'package:sensei/features/newsletters/presentation/list/widgets/newsletter_list_shimmer.dart';

/// The newsletters list screen.
class NewslettersListScreen extends ConsumerWidget {
  const NewslettersListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final uiState = ref.watch(newslettersListViewModelProvider);

    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'Newsletters'),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.read(newslettersListViewModelProvider.notifier).refresh();
          await Future<void>.delayed(const Duration(milliseconds: 500));
        },
        child: _buildBody(context, ref, uiState),
      ),
    );
  }

  Widget _buildBody(BuildContext context, WidgetRef ref, dynamic uiState) {
    if (uiState.isLoading && uiState.items.isEmpty) {
      return const NewsletterListShimmer();
    }

    if (uiState.errorMessage != null && uiState.items.isEmpty) {
      return EmptyState(
        icon: Icons.error_outline,
        title: 'Failed to load newsletters',
        subtitle: uiState.errorMessage,
        actionLabel: 'Retry',
        onAction: () =>
            ref.read(newslettersListViewModelProvider.notifier).refresh(),
      );
    }

    if (uiState.items.isEmpty) {
      return const EmptyState(
        icon: Icons.article_outlined,
        title: 'No newsletters yet',
        subtitle: 'Check back later for updates.',
      );
    }

    return ListView.builder(
      itemCount: uiState.items.length,
      itemBuilder: (context, index) {
        final newsletter = uiState.items[index];
        return NewsletterListItem(
          newsletter: newsletter,
          onTap: () => context.push('/community/newsletters/${newsletter.id}'),
        ).animate().fadeIn(
              duration: 350.ms,
              delay: (60 * index).ms,
            );
      },
    );
  }
}
