// ═══════════════════════════════════════════════════════════════════
// FILE:     shimmer_box.dart
// LAYER:    core/widgets
// PURPOSE:  Rectangle skeleton placeholder wrapping the shimmer package.
//
// PLAIN ENGLISH:
//   A shimmering gray rectangle used as a loading placeholder. Specify
//   width, height, and borderRadius to match the shape of the content
//   that's being loaded. Used in list shimmers, card placeholders, and
//   image loading states.
//
// WHO CREATES ME:
//   Loading states in list screens, image placeholders.
//
// WHO USES ME:
//   Newsletter list shimmer, user list shimmer, cached_network_image.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';

/// A shimmering rectangle used as a loading skeleton.
///
/// PLAIN ENGLISH: the gray animated placeholder shown while content
/// loads. Wrap a column of these to create a loading "skeleton" that
/// mimics the shape of the real content.
class ShimmerBox extends StatelessWidget {
  /// Creates a [ShimmerBox].
  ///
  /// [width] — the box width. Defaults to fill available width.
  /// [height] — the box height.
  /// [borderRadius] — corner radius. Defaults to [AppRadii.sm].
  const ShimmerBox({
    super.key,
    this.width,
    required this.height,
    this.borderRadius,
  });

  /// Box width. Null = fill available width.
  final double? width;

  /// Box height.
  final double height;

  /// Corner radius. Defaults to [AppRadii.sm].
  final double? borderRadius;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.divider,
      highlightColor: AppColors.white,
      child: Container(
        width: width,
        height: height,
        decoration: BoxDecoration(
          color: AppColors.divider,
          borderRadius: BorderRadius.circular(borderRadius ?? AppRadii.sm),
        ),
      ),
    );
  }
}
