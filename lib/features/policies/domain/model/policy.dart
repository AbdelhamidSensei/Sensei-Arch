import 'package:freezed_annotation/freezed_annotation.dart';

part 'policy.freezed.dart';

/// Domain model for an HR policy.
@freezed
class Policy with _$Policy {
  const factory Policy({
    required int id,
    required String title,
    required String category,
    required String body,
    required DateTime lastUpdated,
  }) = _Policy;
}
