import 'package:freezed_annotation/freezed_annotation.dart';

part 'badge_model.freezed.dart';

/// A badge that can be earned through achievements.
@freezed
class BadgeModel with _$BadgeModel {
  const factory BadgeModel({
    required int id,
    required String name,
    required String description,
    required String iconName,
    required String tier,
    required String unlockRule,
    @Default(false) bool isEarned,
    DateTime? earnedAt,
  }) = _BadgeModel;
}
