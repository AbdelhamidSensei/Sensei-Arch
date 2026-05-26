// ═══════════════════════════════════════════════════════════════════
// FILE:     learning_screen.dart
// LAYER:    presentation
// PURPOSE:  Learning hub with 10 course cards, Unsplash thumbnails,
//           progress bars, and Enroll/Continue buttons.
//
// PLAIN ENGLISH:
//   Shows 10 course cards with thumbnail, title, instructor, and a
//   progress bar. State is local (StatefulWidget) — no Drift. Users
//   can "Enroll" (sets progress to 10%) or "Continue" (increments
//   progress by 20% each tap).
//
// WHO CREATES ME:
//   GoRouter at /tools/learning.
//
// WHO USES ME:
//   Tools hub's "Learning" tile navigates here.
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
import 'package:sensei/core/widgets/progress_pill.dart';
import 'package:sensei/core/widgets/shimmer_box.dart';

/// Learning screen — 10 courses with local enrollment state.
class LearningScreen extends StatefulWidget {
  const LearningScreen({super.key});

  @override
  State<LearningScreen> createState() => _LearningScreenState();
}

class _LearningScreenState extends State<LearningScreen> {
  // Local progress map: course index → progress (0.0 - 1.0)
  final Map<int, double> _progress = {};

  void _enroll(int index) {
    setState(() => _progress[index] = 0.1);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Enrolled in "${_courses[index].title}"'),
      ),
    );
  }

  void _continue(int index) {
    setState(() {
      final current = _progress[index] ?? 0;
      _progress[index] = (current + 0.2).clamp(0.0, 1.0);
    });
    if ((_progress[index] ?? 0) >= 1.0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              'Completed "${_courses[index].title}"! Certificate earned.'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'Learning'),
      body: ListView.builder(
        padding: const EdgeInsets.all(AppSpacing.lg),
        itemCount: _courses.length,
        itemBuilder: (context, index) {
          final course = _courses[index];
          final progress = _progress[index] ?? 0.0;
          final isEnrolled = progress > 0;
          final isComplete = progress >= 1.0;

          return Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.md),
            child: IdhCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Thumbnail
                  ClipRRect(
                    borderRadius:
                        BorderRadius.circular(AppRadii.md),
                    child: CachedNetworkImage(
                      imageUrl: course.thumbnailUrl,
                      height: 140,
                      width: double.infinity,
                      fit: BoxFit.cover,
                      placeholder: (_, _) =>
                          const ShimmerBox(height: 140),
                      errorWidget: (_, _, _) => Container(
                        height: 140,
                        color: AppColors.surface,
                        child: const Icon(Icons.broken_image,
                            color: AppColors.textMuted),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.md),

                  // Title
                  Text(
                    course.title,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: AppSpacing.xs),

                  // Instructor + duration
                  Row(
                    children: [
                      Icon(Icons.person_outline,
                          size: 14, color: AppColors.textMuted),
                      const SizedBox(width: AppSpacing.xs),
                      Text(
                        course.instructor,
                        style: Theme.of(context)
                            .textTheme
                            .labelSmall
                            ?.copyWith(color: AppColors.textSecondary),
                      ),
                      const SizedBox(width: AppSpacing.lg),
                      Icon(Icons.schedule,
                          size: 14, color: AppColors.textMuted),
                      const SizedBox(width: AppSpacing.xs),
                      Text(
                        course.duration,
                        style: Theme.of(context)
                            .textTheme
                            .labelSmall
                            ?.copyWith(color: AppColors.textSecondary),
                      ),
                    ],
                  ),

                  // Progress bar (only if enrolled)
                  if (isEnrolled) ...[
                    const SizedBox(height: AppSpacing.md),
                    Row(
                      children: [
                        Expanded(child: ProgressPill(value: progress)),
                        const SizedBox(width: AppSpacing.sm),
                        Text(
                          '${(progress * 100).round()}%',
                          style: Theme.of(context)
                              .textTheme
                              .labelSmall
                              ?.copyWith(color: AppColors.textSecondary),
                        ),
                      ],
                    ),
                  ],

                  const SizedBox(height: AppSpacing.md),

                  // Action button
                  if (isComplete)
                    Row(
                      children: [
                        const Icon(Icons.check_circle,
                            color: AppColors.success, size: 20),
                        const SizedBox(width: AppSpacing.sm),
                        Text(
                          'Completed',
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(color: AppColors.success),
                        ),
                      ],
                    )
                  else if (isEnrolled)
                    IdhButton.primary(
                      label: 'Continue',
                      icon: Icons.play_arrow,
                      isExpanded: true,
                      onPressed: () => _continue(index),
                    )
                  else
                    IdhButton.secondary(
                      label: 'Enroll',
                      icon: Icons.add,
                      isExpanded: true,
                      onPressed: () => _enroll(index),
                    ),
                ],
              ),
            ),
          ).animate().fadeIn(
                duration: 350.ms,
                delay: (60 * index).ms,
              );
        },
      ),
    );
  }
}

// ── Course data ─────────────────────────────────────────────────

class _Course {
  const _Course({
    required this.title,
    required this.instructor,
    required this.duration,
    required this.thumbnailUrl,
  });
  final String title;
  final String instructor;
  final String duration;
  final String thumbnailUrl;
}

const _courses = [
  _Course(
    title: 'Patient Communication Excellence',
    instructor: 'Dr. Heba Anwar',
    duration: '2h 30m',
    thumbnailUrl:
        'https://images.unsplash.com/photo-1576091160550-2173dba999ef?w=600',
  ),
  _Course(
    title: 'Lab Safety & Compliance',
    instructor: 'Dr. Tarek Sobhy',
    duration: '1h 45m',
    thumbnailUrl:
        'https://images.unsplash.com/photo-1579684385127-1ef15d508118?w=600',
  ),
  _Course(
    title: 'Leadership Fundamentals',
    instructor: 'Mariam Adel',
    duration: '3h 00m',
    thumbnailUrl:
        'https://images.unsplash.com/photo-1517245386807-bb43f82c33c4?w=600',
  ),
  _Course(
    title: 'Data Privacy in Healthcare',
    instructor: 'Karim Mostafa',
    duration: '1h 20m',
    thumbnailUrl:
        'https://images.unsplash.com/photo-1563986768609-322da13575f2?w=600',
  ),
  _Course(
    title: 'Effective Team Management',
    instructor: 'Yara Fahmy',
    duration: '2h 00m',
    thumbnailUrl:
        'https://images.unsplash.com/photo-1552664730-d307ca884978?w=600',
  ),
  _Course(
    title: 'Quality Assurance in Diagnostics',
    instructor: 'Dr. Nour El-Sayed',
    duration: '2h 15m',
    thumbnailUrl:
        'https://images.unsplash.com/photo-1532187863486-abf9dbad1b69?w=600',
  ),
  _Course(
    title: 'Customer Service for Healthcare',
    instructor: 'Salma Abdelrahman',
    duration: '1h 30m',
    thumbnailUrl:
        'https://images.unsplash.com/photo-1576091160399-112ba8d25d1d?w=600',
  ),
  _Course(
    title: 'Advanced Excel for HR Reports',
    instructor: 'Omar Khalil',
    duration: '2h 45m',
    thumbnailUrl:
        'https://images.unsplash.com/photo-1460925895917-afdab827c52f?w=600',
  ),
  _Course(
    title: 'Stress Management at Work',
    instructor: 'Dr. Amira Selim',
    duration: '1h 00m',
    thumbnailUrl:
        'https://images.unsplash.com/photo-1506126613408-eca07ce68773?w=600',
  ),
  _Course(
    title: 'Digital Transformation in Healthcare',
    instructor: 'Waleed Nabil',
    duration: '3h 30m',
    thumbnailUrl:
        'https://images.unsplash.com/photo-1504868584819-f8e8b4b6d7e3?w=600',
  ),
];
