import 'package:flutter/material.dart';

import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/shimmer_box.dart';

/// Shimmer loading placeholder for the newsletter list.
class NewsletterListShimmer extends StatelessWidget {
  const NewsletterListShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
      itemCount: 4,
      itemBuilder: (_, _) => Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: AppSpacing.lg,
          vertical: AppSpacing.sm,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ShimmerBox(height: 160, borderRadius: AppRadii.card),
            const SizedBox(height: AppSpacing.md),
            const ShimmerBox(height: 14, width: 80),
            const SizedBox(height: AppSpacing.sm),
            const ShimmerBox(height: 18, width: 260),
            const SizedBox(height: AppSpacing.xs),
            const ShimmerBox(height: 14, width: 200),
            const SizedBox(height: AppSpacing.md),
            const ShimmerBox(height: 12, width: 120),
            const SizedBox(height: AppSpacing.lg),
          ],
        ),
      ),
    );
  }
}
