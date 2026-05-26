// ═══════════════════════════════════════════════════════════════════
// FILE:     management_voice_screen.dart
// LAYER:    presentation
// PURPOSE:  VP/C-suite message cards — quotes and video previews
//           from IDH leadership.
//
// PLAIN ENGLISH:
//   Shows 5 executive cards with photo, name, title, and a message
//   preview. Tapping expands the card to the full quote with a
//   "Play Video" button (SnackBar placeholder for now).
//
// WHO CREATES ME:
//   GoRouter at /community/management-voice.
//
// WHO USES ME:
//   Community hub's "Management Voice" tile navigates here.
// ═══════════════════════════════════════════════════════════════════

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/core/widgets/idh_button.dart';
import 'package:sensei/core/widgets/idh_card.dart';
import 'package:sensei/core/widgets/shimmer_box.dart';

/// Management Voice screen — leadership messages from IDH executives.
class ManagementVoiceScreen extends StatefulWidget {
  const ManagementVoiceScreen({super.key});

  @override
  State<ManagementVoiceScreen> createState() => _ManagementVoiceScreenState();
}

class _ManagementVoiceScreenState extends State<ManagementVoiceScreen> {
  int? _expandedIndex;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'Management Voice'),
      body: ListView(
        padding: const EdgeInsets.only(bottom: AppSpacing.huge),
        children: [
          // ─── Hero section ─────────────────────────────────────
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
                  const Icon(Icons.record_voice_over,
                      color: AppColors.white, size: 36),
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    'Hear from our leaders',
                    style: Theme.of(context)
                        .textTheme
                        .titleLarge
                        ?.copyWith(color: AppColors.white),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    'Messages from IDH leadership on our vision, '
                    'achievements, and the road ahead.',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.white.withValues(alpha: 0.9),
                        ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ).animate().fadeIn(duration: 350.ms).slideY(begin: 0.04, end: 0),

          // ─── VP Cards ─────────────────────────────────────────
          ..._executives.asMap().entries.map((entry) {
            final index = entry.key;
            final exec = entry.value;
            final isExpanded = _expandedIndex == index;

            return Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.xs,
              ),
              child: IdhCard(
                onTap: () => setState(() {
                  _expandedIndex = isExpanded ? null : index;
                }),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Header row
                    Row(
                      children: [
                        ClipRRect(
                          borderRadius:
                              BorderRadius.circular(AppRadii.pill),
                          child: CachedNetworkImage(
                            imageUrl: exec.photoUrl,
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
                        const SizedBox(width: AppSpacing.lg),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                exec.name,
                                style: Theme.of(context)
                                    .textTheme
                                    .titleMedium,
                              ),
                              Text(
                                exec.title,
                                style: Theme.of(context)
                                    .textTheme
                                    .bodyMedium
                                    ?.copyWith(
                                      color: AppColors.textSecondary,
                                    ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          isExpanded
                              ? Icons.keyboard_arrow_up
                              : Icons.keyboard_arrow_down,
                          color: AppColors.textMuted,
                        ),
                      ],
                    ),

                    // Preview (always visible)
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      isExpanded ? exec.fullMessage : exec.preview,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.textSecondary,
                            fontStyle: FontStyle.italic,
                            height: 1.5,
                          ),
                    ),

                    // Expanded content
                    if (isExpanded) ...[
                      const SizedBox(height: AppSpacing.lg),
                      IdhButton.secondary(
                        label: 'Play Video',
                        icon: Icons.play_circle_outline,
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Video coming soon'),
                            ),
                          );
                        },
                      ),
                    ],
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

// ── Mock executive data ─────────────────────────────────────────

class _Executive {
  const _Executive({
    required this.name,
    required this.title,
    required this.photoUrl,
    required this.preview,
    required this.fullMessage,
  });
  final String name;
  final String title;
  final String photoUrl;
  final String preview;
  final String fullMessage;
}

const _executives = [
  _Executive(
    name: 'Mohamed El-Rashidi',
    title: 'Chief Executive Officer',
    photoUrl: 'https://i.pravatar.cc/300?img=12',
    preview:
        '"Our people are our greatest asset. Every day, you make a difference..."',
    fullMessage:
        '"Our people are our greatest asset. Every day, you make a difference '
        'in the lives of millions of patients across Egypt. As we enter 2026, '
        'I want to personally thank each one of you for your dedication. Our '
        'expansion into 12 new governorates this year would not have been '
        'possible without your tireless efforts. Together, we are building '
        'the future of diagnostics in the region."',
  ),
  _Executive(
    name: 'Laila Mansour',
    title: 'Chief Operating Officer',
    photoUrl: 'https://i.pravatar.cc/300?img=25',
    preview:
        '"Operational excellence starts with empowered teams..."',
    fullMessage:
        '"Operational excellence starts with empowered teams. This quarter, '
        'we reduced average turnaround time by 18% — a direct result of your '
        'feedback through the SpeakUp and Survey channels. I encourage everyone '
        'to continue sharing ideas. The best innovations come from the people '
        'closest to the work. Our goal for Q3 is to bring same-day results to '
        'all 87 branches."',
  ),
  _Executive(
    name: 'Amira Selim',
    title: 'Chief Human Resources Officer',
    photoUrl: 'https://i.pravatar.cc/300?img=32',
    preview:
        '"Your wellbeing is not a perk — it is a priority..."',
    fullMessage:
        '"Your wellbeing is not a perk — it is a priority. This year we '
        'launched the EAP program, expanded parental leave to 120 days, and '
        'introduced flexible scheduling for branch staff. I am proud to share '
        'that our employee engagement score rose to 87%, the highest in IDH '
        'history. But we are not stopping here. Your input drives every policy '
        'change, and this app is one more way we are listening."',
  ),
  _Executive(
    name: 'Hassan Kamel',
    title: 'Chief Financial Officer',
    photoUrl: 'https://i.pravatar.cc/300?img=14',
    preview:
        '"Financial discipline fuels our ability to invest in you..."',
    fullMessage:
        '"Financial discipline fuels our ability to invest in you. Thanks to '
        'record Q4 revenue of EGP 2.8 billion, we are allocating EGP 45 '
        'million toward employee development programs in 2026. This includes '
        'the new Learning Hub, upgraded branch facilities, and the quarterly '
        'performance bonus that 92% of eligible employees earned last cycle. '
        'Your performance drives our results — and our results fund your growth."',
  ),
  _Executive(
    name: 'Waleed Nabil',
    title: 'Chief Technology Officer',
    photoUrl: 'https://i.pravatar.cc/300?img=57',
    preview:
        '"Technology is the bridge between great service and great experience..."',
    fullMessage:
        '"Technology is the bridge between great service and great experience. '
        'This app you are using right now is just the beginning. Our digital '
        'transformation roadmap includes AI-assisted diagnostics, a patient '
        'portal, and a fully integrated lab management system. I encourage '
        'every team member to explore the Learning section and upskill — the '
        'future of healthcare is digital, and you are the ones building it."',
  ),
];
