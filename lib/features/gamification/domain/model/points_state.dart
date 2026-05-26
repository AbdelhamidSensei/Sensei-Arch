import 'package:freezed_annotation/freezed_annotation.dart';

part 'points_state.freezed.dart';

/// The user's current points, level, streak, and badge count.
@freezed
class PointsState with _$PointsState {
  const factory PointsState({
    @Default(0) int totalPoints,
    @Default(1) int level,
    @Default(0.0) double levelProgress,
    @Default(0) int streakDays,
    @Default(0) int badgesEarnedCount,
  }) = _PointsState;
}
