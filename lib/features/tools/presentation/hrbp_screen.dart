// ═══════════════════════════════════════════════════════════════════
// FILE:     hrbp_screen.dart
// LAYER:    presentation
// PURPOSE:  HRBP contact list — 5 HR Business Partners with photo,
//           name, branch, phone, email, and availability status.
//
// PLAIN ENGLISH:
//   Shows a list of 5 HRBP cards. Each has a pravatar photo, name,
//   assigned branch, and availability dot (randomly green/gray). Tap
//   opens a bottom sheet with Call and Email action options.
//
// WHO CREATES ME:
//   GoRouter at /tools/hrbp.
//
// WHO USES ME:
//   Tools hub's "HRBP" tile navigates here.
// ═══════════════════════════════════════════════════════════════════

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/core/widgets/idh_card.dart';
import 'package:sensei/core/widgets/shimmer_box.dart';

/// HRBP screen — HR Business Partner contact directory.
class HrbpScreen extends StatelessWidget {
  const HrbpScreen({super.key});

  void _showActions(BuildContext context, _Hrbp hrbp) {
    showModalBottomSheet<void>(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadii.card),
        ),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                hrbp.name,
                style: Theme.of(ctx).textTheme.titleLarge,
              ),
              const SizedBox(height: AppSpacing.lg),
              ListTile(
                leading: const Icon(Icons.phone, color: AppColors.success),
                title: Text('Call ${hrbp.phone}'),
                onTap: () async {
                  Navigator.of(ctx).pop();
                  final uri = Uri.parse('tel:${hrbp.phone}');
                  if (await canLaunchUrl(uri)) {
                    await launchUrl(uri);
                  }
                },
              ),
              ListTile(
                leading:
                    const Icon(Icons.email, color: AppColors.brandCrimson),
                title: Text('Email ${hrbp.email}'),
                onTap: () async {
                  Navigator.of(ctx).pop();
                  final uri = Uri.parse('mailto:${hrbp.email}');
                  if (await canLaunchUrl(uri)) {
                    await launchUrl(uri);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'HRBP Directory'),
      body: ListView(
        padding: const EdgeInsets.only(bottom: AppSpacing.huge),
        children: [
          // ─── Hero card ────────────────────────────────────────
          Padding(
            padding: const EdgeInsets.all(AppSpacing.lg),
            child: Container(
              decoration: BoxDecoration(
                gradient: AppColors.brandGradient,
                borderRadius: BorderRadius.circular(AppRadii.card),
              ),
              padding: const EdgeInsets.all(AppSpacing.xxl),
              child: Column(
                children: [
                  const Icon(Icons.headset_mic,
                      color: AppColors.white, size: 36),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Your HR Business Partners',
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(color: AppColors.white),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Each branch is assigned a dedicated HRBP. Tap a card '
                    'to call or email your partner directly.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.white.withValues(alpha: 0.9),
                        ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ).animate().fadeIn(duration: 350.ms).slideY(begin: 0.04, end: 0),

          // ─── HRBP cards ───────────────────────────────────────
          ..._hrbps.asMap().entries.map((entry) {
            final index = entry.key;
            final hrbp = entry.value;
            return Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.xs,
              ),
              child: IdhCard(
                onTap: () => _showActions(context, hrbp),
                child: Row(
                  children: [
                    // Photo
                    Stack(
                      children: [
                        ClipRRect(
                          borderRadius:
                              BorderRadius.circular(AppRadii.pill),
                          child: CachedNetworkImage(
                            imageUrl: hrbp.photoUrl,
                            width: 56,
                            height: 56,
                            fit: BoxFit.cover,
                            placeholder: (_, _) =>
                                const ShimmerBox(height: 56, width: 56),
                            errorWidget: (_, _, _) => Container(
                              width: 56,
                              height: 56,
                              color: AppColors.surface,
                              child: const Icon(Icons.person,
                                  color: AppColors.textMuted),
                            ),
                          ),
                        ),
                        // Availability dot
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: Container(
                            width: 14,
                            height: 14,
                            decoration: BoxDecoration(
                              color: hrbp.isAvailable
                                  ? AppColors.success
                                  : AppColors.brandGray,
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: AppColors.white,
                                width: 2,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(width: AppSpacing.lg),

                    // Info
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            hrbp.name,
                            style:
                                Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Row(
                            children: [
                              const Icon(Icons.location_on,
                                  size: 14,
                                  color: AppColors.textMuted),
                              const SizedBox(width: AppSpacing.xs),
                              Text(
                                hrbp.branch,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                        color: AppColors.textSecondary),
                              ),
                            ],
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            hrbp.isAvailable
                                ? 'Available Now'
                                : 'Away',
                            style: Theme.of(context)
                                .textTheme
                                .labelSmall
                                ?.copyWith(
                                  color: hrbp.isAvailable
                                      ? AppColors.success
                                      : AppColors.textMuted,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ],
                      ),
                    ),

                    const Icon(Icons.chevron_right,
                        color: AppColors.textMuted),
                  ],
                ),
              ),
            ).animate().fadeIn(
                  duration: 350.ms,
                  delay: (60 * index).ms,
                );
          }),
        ],
      ),
    );
  }
}

// ── HRBP data ───────────────────────────────────────────────────

class _Hrbp {
  const _Hrbp({
    required this.name,
    required this.branch,
    required this.phone,
    required this.email,
    required this.photoUrl,
    required this.isAvailable,
  });
  final String name;
  final String branch;
  final String phone;
  final String email;
  final String photoUrl;
  final bool isAvailable;
}

const _hrbps = [
  _Hrbp(
    name: 'Dina Rashwan',
    branch: 'Maadi & Heliopolis',
    phone: '+20-10-1234-5678',
    email: 'dina.rashwan@idh.com.eg',
    photoUrl: 'https://i.pravatar.cc/300?img=26',
    isAvailable: true,
  ),
  _Hrbp(
    name: 'Mostafa Gamal',
    branch: 'Nasr City & New Cairo',
    phone: '+20-10-2345-6789',
    email: 'mostafa.gamal@idh.com.eg',
    photoUrl: 'https://i.pravatar.cc/300?img=52',
    isAvailable: false,
  ),
  _Hrbp(
    name: 'Rania Fathy',
    branch: '6th of October & Giza',
    phone: '+20-10-3456-7890',
    email: 'rania.fathy@idh.com.eg',
    photoUrl: 'https://i.pravatar.cc/300?img=44',
    isAvailable: true,
  ),
  _Hrbp(
    name: 'Khaled Samy',
    branch: 'Alexandria & Delta',
    phone: '+20-10-4567-8901',
    email: 'khaled.samy@idh.com.eg',
    photoUrl: 'https://i.pravatar.cc/300?img=60',
    isAvailable: true,
  ),
  _Hrbp(
    name: 'Mona Abdellatif',
    branch: 'Upper Egypt & Red Sea',
    phone: '+20-10-5678-9012',
    email: 'mona.abdellatif@idh.com.eg',
    photoUrl: 'https://i.pravatar.cc/300?img=38',
    isAvailable: false,
  ),
];
