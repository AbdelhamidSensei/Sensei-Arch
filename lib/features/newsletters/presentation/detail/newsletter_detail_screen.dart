import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_chip.dart';
import 'package:sensei/core/widgets/shimmer_box.dart';
import 'package:sensei/features/gamification/di/gamification_providers.dart';
import 'package:sensei/features/newsletters/di/newsletters_providers.dart';

/// The newsletter detail screen with SliverAppBar hero image.
class NewsletterDetailScreen extends ConsumerStatefulWidget {
  const NewsletterDetailScreen({super.key, required this.newsletterId});

  final int newsletterId;

  @override
  ConsumerState<NewsletterDetailScreen> createState() => _NewsletterDetailScreenState();
}

class _NewsletterDetailScreenState extends ConsumerState<NewsletterDetailScreen> {
  bool _pointsAwarded = false;

  @override
  Widget build(BuildContext context) {
    final newsletterId = widget.newsletterId;
    final uiState = ref.watch(newsletterDetailViewModelProvider(newsletterId));
    final newsletter = uiState.newsletter;

    if (uiState.isLoading && newsletter == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (newsletter == null) {
      return Scaffold(
        appBar: AppBar(),
        body: Center(
          child: Text(uiState.errorMessage ?? 'Newsletter not found'),
        ),
      );
    }

    // Award +5 pts on first view
    if (!_pointsAwarded) {
      _pointsAwarded = true;
      Future.microtask(() {
        ref.read(gamificationRepositoryProvider).addPoints(5, reason: 'newsletter_read');
      });
    }

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // ─── Hero image SliverAppBar ─────────────────────────
          SliverAppBar(
            expandedHeight: 250,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Hero(
                tag: 'newsletter-image-${newsletter.id}',
                child: CachedNetworkImage(
                  imageUrl: newsletter.heroImageUrl,
                  fit: BoxFit.cover,
                  placeholder: (_, _) => const ShimmerBox(height: 250),
                  errorWidget: (_, _, _) => Container(
                    color: AppColors.surface,
                    child: const Icon(Icons.image, size: 48),
                  ),
                ),
              ),
            ),
          ),

          // ─── Content ─────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Category + read time
                  Row(
                    children: [
                      IdhChip(label: newsletter.category, isSelected: true),
                      const Spacer(),
                      Text(
                        '${newsletter.readTimeMinutes} min read',
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  // Title
                  Text(
                    newsletter.title,
                    style: Theme.of(context).textTheme.headlineLarge,
                  ),
                  const SizedBox(height: AppSpacing.lg),

                  // Author row
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 18,
                        backgroundImage: CachedNetworkImageProvider(
                          newsletter.authorAvatarUrl,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            newsletter.authorName,
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          Text(
                            DateFormat.yMMMd().format(newsletter.publishedAt),
                            style: Theme.of(context).textTheme.labelSmall,
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: AppSpacing.xxl),

                  // Body paragraphs
                  ...newsletter.body.split('\n\n').map(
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

      // ─── Bottom action bar ─────────────────────────────────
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
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _ActionButton(
              icon: Icons.favorite_border,
              label: '${newsletter.likes}',
              onTap: () => _snack(context, 'Liked!'),
            ),
            _ActionButton(
              icon: Icons.comment_outlined,
              label: 'Comment',
              onTap: () => _snack(context, 'Comments coming soon'),
            ),
            _ActionButton(
              icon: Icons.share_outlined,
              label: 'Share',
              onTap: () => _snack(context, 'Share coming soon'),
            ),
            _ActionButton(
              icon: Icons.bookmark_border,
              label: 'Save',
              onTap: () => _snack(context, 'Saved!'),
            ),
          ],
        ),
      ),
    );
  }

  void _snack(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: AppColors.textSecondary, size: 22),
          const SizedBox(height: AppSpacing.xs),
          Text(label, style: Theme.of(context).textTheme.labelSmall),
        ],
      ),
    );
  }
}
