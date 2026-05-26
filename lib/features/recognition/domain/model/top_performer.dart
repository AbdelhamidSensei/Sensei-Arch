// ═══════════════════════════════════════════════════════════════════
// FILE:     top_performer.dart
// LAYER:    domain (pure business model)
// PURPOSE:  Domain model representing a top-performing employee.
//
// WHO USES ME:
//   UseCases return me; ViewModels display me; UI renders me.
// ═══════════════════════════════════════════════════════════════════

import 'package:freezed_annotation/freezed_annotation.dart';

part 'top_performer.freezed.dart';

/// A domain model representing a top performer.
@freezed
class TopPerformer with _$TopPerformer {
  const factory TopPerformer({
    required int id,
    required String employeeName,
    required String role,
    required String branch,
    required String photoUrl,
    required int monthlyPoints,
    required String achievement,
  }) = _TopPerformer;
}
