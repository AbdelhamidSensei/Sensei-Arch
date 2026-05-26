// ═══════════════════════════════════════════════════════════════════
// FILE:     mood_selector.dart
// LAYER:    core/widgets
// PURPOSE:  5-emoji horizontal row for mood logging.
//
// PLAIN ENGLISH:
//   A row of 5 emoji buttons representing mood from "Great" (5) to
//   "Awful" (1). The selected emoji scales to 1.15x with a subtle
//   glow. Emits the selected mood value via callback.
//
// WHO CREATES ME:
//   HomeScreen's "How are you feeling today?" section.
//
// WHO USES ME:
//   Mood tracking feature, daily boost.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter/material.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_spacing.dart';

/// The 5 mood options with emoji, label, and color.
const _moods = [
  (emoji: '\u{1F604}', label: 'Great', value: 5, color: AppColors.moodGreat),
  (emoji: '\u{1F642}', label: 'Good', value: 4, color: AppColors.moodGood),
  (emoji: '\u{1F610}', label: 'Meh', value: 3, color: AppColors.moodMeh),
  (emoji: '\u{1F61E}', label: 'Bad', value: 2, color: AppColors.moodBad),
  (emoji: '\u{1F622}', label: 'Awful', value: 1, color: AppColors.moodAwful),
];

/// A row of 5 mood emoji buttons.
///
/// PLAIN ENGLISH: the mood picker on the home screen. Tap an emoji
/// to select it — it scales up with a glow. The [onMoodSelected]
/// callback receives the mood value (1–5).
class MoodSelector extends StatelessWidget {
  /// Creates a [MoodSelector].
  ///
  /// [selectedValue] — currently selected mood (1–5), or null.
  /// [onMoodSelected] — called when a mood is tapped.
  const MoodSelector({
    super.key,
    this.selectedValue,
    this.onMoodSelected,
  });

  /// The currently selected mood value (1–5), or null if none.
  final int? selectedValue;

  /// Called when a mood emoji is tapped.
  final void Function(int moodValue)? onMoodSelected;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: _moods.map((mood) {
        final isSelected = selectedValue == mood.value;
        return GestureDetector(
          onTap: () => onMoodSelected?.call(mood.value),
          child: AnimatedScale(
            scale: isSelected ? 1.15 : 1.0,
            duration: const Duration(milliseconds: 200),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 48,
                  height: 48,
                  decoration: isSelected
                      ? BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: mood.color.withValues(alpha: 0.3),
                              blurRadius: 12,
                              spreadRadius: 2,
                            ),
                          ],
                        )
                      : null,
                  child: Center(
                    child: Text(
                      mood.emoji,
                      style: const TextStyle(fontSize: 32),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  mood.label,
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: isSelected
                            ? mood.color
                            : AppColors.textMuted,
                        fontWeight:
                            isSelected ? FontWeight.w600 : FontWeight.w500,
                      ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
}
