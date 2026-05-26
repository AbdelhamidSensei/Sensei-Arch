import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import 'package:sensei/core/widgets/empty_state.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/features/events/di/events_providers.dart';
import 'package:sensei/features/events/presentation/list/widgets/event_list_item.dart';
import 'package:sensei/features/events/presentation/list/widgets/event_list_shimmer.dart';

/// The events list screen.
class EventsListScreen extends ConsumerWidget {
  const EventsListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final uiState = ref.watch(eventsListViewModelProvider);

    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'Events'),
      body: RefreshIndicator(
        onRefresh: () async {
          ref.read(eventsListViewModelProvider.notifier).refresh();
          await Future<void>.delayed(const Duration(milliseconds: 500));
        },
        child: _buildBody(context, ref, uiState),
      ),
    );
  }

  Widget _buildBody(BuildContext context, WidgetRef ref, dynamic uiState) {
    if (uiState.isLoading && uiState.items.isEmpty) {
      return const EventListShimmer();
    }

    if (uiState.errorMessage != null && uiState.items.isEmpty) {
      return EmptyState(
        icon: Icons.error_outline,
        title: 'Failed to load events',
        subtitle: uiState.errorMessage,
        actionLabel: 'Retry',
        onAction: () =>
            ref.read(eventsListViewModelProvider.notifier).refresh(),
      );
    }

    if (uiState.items.isEmpty) {
      return const EmptyState(
        icon: Icons.event_outlined,
        title: 'No events yet',
        subtitle: 'Check back later for upcoming events.',
      );
    }

    return ListView.builder(
      itemCount: uiState.items.length,
      itemBuilder: (context, index) {
        final event = uiState.items[index];
        return EventListItem(
          event: event,
          onTap: () => context.push('/community/events/${event.id}'),
        ).animate().fadeIn(
              duration: 350.ms,
              delay: (60 * index).ms,
            );
      },
    );
  }
}
