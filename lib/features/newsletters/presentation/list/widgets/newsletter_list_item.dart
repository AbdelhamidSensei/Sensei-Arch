import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_card.dart';
import 'package:sensei/core/widgets/idh_chip.dart';
import 'package:sensei/core/widgets/shimmer_box.dart';
import 'package:sensei/features/newsletters/domain/model/newsletter.dart';

/// A single newsletter item in the list.
class NewsletterListItem extends StatelessWidget {
  const NewsletterListItem({
    super.key,
    required this.newsletter,
    required this.onTap,
  });

  final Newsletter newsletter;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.xs,
      ),
      child: IdhCard(
        onTap: onTap,
        padding: EdgeInsets.zero,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero image with Hero animation tag
            ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(AppRadii.card),
              ),
              child: Hero(
                tag: 'newsletter-image-${newsletter.id}',
                child: CachedNetworkImage(
                  imageUrl: newsletter.heroImageUrl,
                  height: 160,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  placeholder: (_, _) => const ShimmerBox(height: 160),
                  errorWidget: (_, _, _) => Container(
                    height: 160,
                    color: AppColors.surface,
                    child: const Icon(Icons.image, size: 40, color: AppColors.textMuted),
                  ),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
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
                  const SizedBox(height: AppSpacing.sm),
                  Text(
                    newsletter.title,
                    style: Theme.of(context).textTheme.titleMedium,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    newsletter.excerpt,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: AppSpacing.md),
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 12,
                        backgroundImage: CachedNetworkImageProvider(
                          newsletter.authorAvatarUrl,
                        ),
                      ),
                      const SizedBox(width: AppSpacing.sm),
                      Text(
                        newsletter.authorName,
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                      const Spacer(),
                      Icon(Icons.favorite_border, size: 16, color: AppColors.textMuted),
                      const SizedBox(width: AppSpacing.xs),
                      Text(
                        '${newsletter.likes}',
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
