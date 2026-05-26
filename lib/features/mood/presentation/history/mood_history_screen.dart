import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import 'package:sensei/core/theme/app_colors.dart';
import 'package:sensei/core/theme/app_radii.dart';
import 'package:sensei/core/theme/app_spacing.dart';
import 'package:sensei/core/widgets/idh_app_bar.dart';
import 'package:sensei/core/widgets/idh_card.dart';
import 'package:sensei/core/widgets/section_header.dart';
import 'package:sensei/features/mood/di/mood_providers.dart';
import 'package:sensei/features/mood/domain/model/mood_entry.dart';

const _moodEmojis = {5: '\u{1F604}', 4: '\u{1F642}', 3: '\u{1F610}', 2: '\u{1F61E}', 1: '\u{1F622}'};
const _moodLabels = {5: 'Great', 4: 'Good', 3: 'Meh', 2: 'Bad', 1: 'Awful'};

/// The mood history screen with chart, summary, insights, and recent entries.
class MoodHistoryScreen extends ConsumerWidget {
  const MoodHistoryScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final uiState = ref.watch(moodHistoryViewModelProvider);

    return Scaffold(
      appBar: const IdhAppBar.surface(title: 'Mood Tracker'),
      body: uiState.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.only(bottom: AppSpacing.huge),
              children: [
                // ─── Summary card ──────────────────────────────
                _SummaryCard(
                  averageMood: uiState.averageMood,
                  entries: uiState.entries,
                ),

                const SizedBox(height: AppSpacing.lg),

                // ─── 30-day chart ──────────────────────────────
                if (uiState.entries.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                    child: IdhCard(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Last 30 Days',
                            style: Theme.of(context).textTheme.titleMedium,
                          ),
                          const SizedBox(height: AppSpacing.lg),
                          SizedBox(
                            height: 200,
                            child: _MoodChart(entries: uiState.entries),
                          ),
                        ],
                      ),
                    ),
                  ).animate().fadeIn(duration: 350.ms),

                const SizedBox(height: AppSpacing.lg),

                // ─── Insights card ─────────────────────────────
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                  child: IdhCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.lightbulb_outline,
                                color: AppColors.gold, size: 20),
                            const SizedBox(width: AppSpacing.sm),
                            Text('Insights',
                                style: Theme.of(context).textTheme.titleMedium),
                          ],
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          _generateInsight(uiState.entries, uiState.averageMood),
                          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                color: AppColors.textSecondary,
                                height: 1.5,
                              ),
                        ),
                      ],
                    ),
                  ),
                ).animate().fadeIn(duration: 350.ms, delay: 120.ms),

                const SizedBox(height: AppSpacing.xxl),

                // ─── Recent entries ────────────────────────────
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppSpacing.lg),
                  child: SectionHeader(title: 'Recent Entries'),
                ),
                const SizedBox(height: AppSpacing.sm),
                ...uiState.entries.take(10).toList().reversed.toList().asMap().entries.map(
                  (e) {
                    final entry = e.value;
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.lg,
                        vertical: AppSpacing.xs,
                      ),
                      child: IdhCard(
                        child: Row(
                          children: [
                            Text(
                              _moodEmojis[entry.value] ?? '\u{1F610}',
                              style: const TextStyle(fontSize: 28),
                            ),
                            const SizedBox(width: AppSpacing.md),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    DateFormat.MMMEd().format(entry.date),
                                    style: Theme.of(context).textTheme.titleMedium,
                                  ),
                                  if (entry.note != null)
                                    Text(
                                      entry.note!,
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodyMedium
                                          ?.copyWith(color: AppColors.textSecondary),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                ],
                              ),
                            ),
                            Text(
                              _moodLabels[entry.value] ?? '',
                              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                    color: _moodColor(entry.value),
                                  ),
                            ),
                          ],
                        ),
                      ),
                    ).animate().fadeIn(
                          duration: 350.ms,
                          delay: (60 * e.key).ms,
                        );
                  },
                ),
              ],
            ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({required this.averageMood, required this.entries});
  final double averageMood;
  final List<MoodEntry> entries;

  @override
  Widget build(BuildContext context) {
    final avgRounded = averageMood.round().clamp(1, 5);
    final bestDay = entries.isEmpty
        ? null
        : entries.reduce((a, b) => a.value >= b.value ? a : b);
    final worstDay = entries.isEmpty
        ? null
        : entries.reduce((a, b) => a.value <= b.value ? a : b);

    return Padding(
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Container(
        decoration: BoxDecoration(
          gradient: AppColors.brandGradient,
          borderRadius: BorderRadius.circular(AppRadii.card),
        ),
        padding: const EdgeInsets.all(AppSpacing.xxl),
        child: Row(
          children: [
            Text(
              _moodEmojis[avgRounded] ?? '\u{1F610}',
              style: const TextStyle(fontSize: 48),
            ),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Average: ${averageMood.toStringAsFixed(1)}/5',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          color: AppColors.white,
                        ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  if (bestDay != null)
                    Text(
                      'Best: ${DateFormat.MMMEd().format(bestDay.date)} (${_moodLabels[bestDay.value]})',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.white.withValues(alpha: 0.85),
                          ),
                    ),
                  if (worstDay != null)
                    Text(
                      'Lowest: ${DateFormat.MMMEd().format(worstDay.date)} (${_moodLabels[worstDay.value]})',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.white.withValues(alpha: 0.85),
                          ),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 350.ms).slideY(begin: 0.04, end: 0);
  }
}

class _MoodChart extends StatelessWidget {
  const _MoodChart({required this.entries});
  final List<MoodEntry> entries;

  @override
  Widget build(BuildContext context) {
    final spots = entries.asMap().entries.map((e) {
      return FlSpot(e.key.toDouble(), e.value.value.toDouble());
    }).toList();

    return LineChart(
      LineChartData(
        minY: 0.5,
        maxY: 5.5,
        gridData: FlGridData(
          show: true,
          horizontalInterval: 1,
          getDrawingHorizontalLine: (value) => FlLine(
            color: AppColors.divider,
            strokeWidth: 0.5,
          ),
          drawVerticalLine: false,
        ),
        titlesData: FlTitlesData(
          leftTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 32,
              interval: 1,
              getTitlesWidget: (value, meta) {
                final v = value.toInt();
                if (v < 1 || v > 5) return const SizedBox.shrink();
                return Text(
                  _moodEmojis[v] ?? '',
                  style: const TextStyle(fontSize: 14),
                );
              },
            ),
          ),
          bottomTitles: AxisTitles(
            sideTitles: SideTitles(
              showTitles: true,
              reservedSize: 24,
              interval: (entries.length / 5).ceilToDouble().clamp(1, 10),
              getTitlesWidget: (value, meta) {
                final idx = value.toInt();
                if (idx < 0 || idx >= entries.length) {
                  return const SizedBox.shrink();
                }
                return Text(
                  DateFormat.Md().format(entries[idx].date),
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        fontSize: 10,
                        color: AppColors.textMuted,
                      ),
                );
              },
            ),
          ),
          topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        ),
        borderData: FlBorderData(show: false),
        lineTouchData: LineTouchData(
          touchTooltipData: LineTouchTooltipData(
            getTooltipItems: (touchedSpots) {
              return touchedSpots.map((spot) {
                final idx = spot.spotIndex;
                if (idx < 0 || idx >= entries.length) return null;
                final entry = entries[idx];
                return LineTooltipItem(
                  '${DateFormat.MMMd().format(entry.date)}\n${_moodLabels[entry.value]}',
                  Theme.of(context).textTheme.labelSmall!.copyWith(
                        color: AppColors.white,
                      ),
                );
              }).toList();
            },
          ),
        ),
        lineBarsData: [
          LineChartBarData(
            spots: spots,
            isCurved: true,
            curveSmoothness: 0.3,
            color: AppColors.brandCrimson,
            barWidth: 3,
            isStrokeCapRound: true,
            dotData: FlDotData(
              show: true,
              getDotPainter: (spot, percent, bar, index) {
                final value = spot.y.toInt();
                return FlDotCirclePainter(
                  radius: 4,
                  color: _moodColor(value),
                  strokeWidth: 1.5,
                  strokeColor: AppColors.white,
                );
              },
            ),
            belowBarData: BarAreaData(
              show: true,
              color: AppColors.brandCrimson.withValues(alpha: 0.08),
            ),
          ),
        ],
      ),
    );
  }
}

Color _moodColor(int value) {
  return switch (value) {
    5 => AppColors.moodGreat,
    4 => AppColors.moodGood,
    3 => AppColors.moodMeh,
    2 => AppColors.moodBad,
    1 => AppColors.moodAwful,
    _ => AppColors.textMuted,
  };
}

String _generateInsight(List<MoodEntry> entries, double avg) {
  if (entries.isEmpty) return 'Start logging your mood to see insights here.';

  // Check for Monday dip
  final mondayEntries = entries.where((e) => e.date.weekday == DateTime.monday);
  final otherEntries = entries.where((e) => e.date.weekday != DateTime.monday);
  if (mondayEntries.length >= 3 && otherEntries.isNotEmpty) {
    final mondayAvg = mondayEntries.fold<int>(0, (s, e) => s + e.value) / mondayEntries.length;
    final otherAvg = otherEntries.fold<int>(0, (s, e) => s + e.value) / otherEntries.length;
    if (mondayAvg < otherAvg - 0.5) {
      return 'Your mood tends to dip on Mondays. Consider starting the week with a mindful morning routine or a team coffee chat.';
    }
  }

  if (avg >= 4.0) {
    return 'Fantastic month! Your average mood is ${avg.toStringAsFixed(1)} — one of your best periods. Keep up the great work and share your positivity with the team!';
  }
  if (avg >= 3.0) {
    return 'Steady month with an average of ${avg.toStringAsFixed(1)}. You\'re maintaining a healthy balance. Try the Wellbeing section for tips to boost those "Meh" days.';
  }
  return 'Your average this month is ${avg.toStringAsFixed(1)}. Remember, it\'s okay to have tough stretches. Consider reaching out to your HRBP or using the SpeakUp feature if you need support.';
}
