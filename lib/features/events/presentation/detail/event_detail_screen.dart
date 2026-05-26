import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_button.dart';
import 'package:sensei/core/widgets/idh_chip.dart';
import 'package:sensei/core/widgets/shimmer_box.dart';
import 'package:sensei/features/events/di/events_providers.dart';
import 'package:sensei/features/gamification/di/gamification_providers.dart';

/// The event detail screen with SliverAppBar hero image.
class EventDetailScreen extends ConsumerWidget {
  const EventDetailScreen({super.key, required this.eventId});

  final int eventId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final uiState = ref.watch(eventDetailViewModelProvider(eventId));
    final event = uiState.event;

    if (uiState.isLoading && event == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (event == null) {
      return Scaffold(
        appBar: AppBar(),
        body: Center(
          child: Text(uiState.errorMessage ?? 'Event not found'),
        ),
      );
    }

    final dateFormat = DateFormat.yMMMd();
    final timeFormat = DateFormat.jm();

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Hero image SliverAppBar
          SliverAppBar(
            expandedHeight: 250,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: CachedNetworkImage(
                imageUrl: event.heroImageUrl,
                fit: BoxFit.cover,
                placeholder: (_, _) => const ShimmerBox(height: 250),
                errorWidget: (_, _, _) => Container(
                  color: AppColors.surface,
                  child: const Icon(Icons.image, size: 48),
                ),
              ),
            ),
          ),

          // Content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category + capacity
                  Row(
                    children: [
                      IdhChip(label: event.category, isSelected: true),
                      const Spacer(),
                      Text(
                        '${event.attendeesCount}/${event.capacity} attending',
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  // Title
                  Text(
                    event.title,
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  // Date & time
                  _InfoRow(
                    icon: Icons.calendar_today,
                    text: '${dateFormat.format(event.startsAt)} - ${dateFormat.format(event.endsAt)}',
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  _InfoRow(
                    icon: Icons.access_time,
                    text: '${timeFormat.format(event.startsAt)} - ${timeFormat.format(event.endsAt)}',
                  ),
                  const SizedBox(height: AppSpacing.sm),
                  _InfoRow(
                    icon: Icons.location_on_outlined,
                    text: event.location,
                  ),

                  const SizedBox(height: AppSpacing.xxl),

                  // Description paragraphs
                  ...event.description.split('\n\n').map(
                        (paragraph) => Padding(
                          padding: const EdgeInsets.only(bottom: AppSpacing.lg),
                          child: Text(
                            paragraph,
                            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                  height: 1.6,
                                ),
                          ),
                        ),
                      ),

                  const SizedBox(height: AppSpacing.xxl),
                ],
              ),
            ),
          ),
        ],
      ),

      // RSVP button
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.xxl,
          vertical: AppSpacing.md,
        ),
        decoration: BoxDecoration(
          color: AppColors.surfaceCard,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: event.isRsvpd
            ? IdhButton.secondary(
                label: 'Cancel RSVP',
                icon: Icons.event_busy,
                isExpanded: true,
                onPressed: () {
                  ref.read(eventDetailViewModelProvider(eventId).notifier).toggleRsvp();
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('RSVP cancelled')),
                  );
                },
              )
            : IdhButton.primary(
                label: 'RSVP Now',
                icon: Icons.event_available,
                isExpanded: true,
                onPressed: () async {
                  await ref.read(eventDetailViewModelProvider(eventId).notifier).toggleRsvp();
                  await ref.read(gamificationRepositoryProvider).addPoints(10, reason: 'event_rsvp');
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('RSVP confirmed! +10 pts')),
                    );
                  }
                },
              ),
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  const _InfoRow({required this.icon, required this.text});
  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: AppColors.brandCrimson),
        const SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Text(
            text,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.textSecondary,
                ),
          ),
        ),
      ],
    );
  }
}
