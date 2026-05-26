import 'package:freezed_annotation/freezed_annotation.dart';

part 'mission.freezed.dart';

/// A mission the employee can complete for points.
@freezed
class Mission with _$Mission {
  const factory Mission({
    required int id,
    required String title,
    required String description,
    required String category,
    required int targetProgress,
    required int rewardPoints,
    required String iconName,
    @Default(0) int currentProgress,
    DateTime? completedAt,
  }) = _Mission;

  const Mission._();

  bool get isCompleted => currentProgress >= targetProgress;
  double get progressFraction =>
      targetProgress > 0 ? (currentProgress / targetProgress).clamp(0.0, 1.0) : 0;
}
