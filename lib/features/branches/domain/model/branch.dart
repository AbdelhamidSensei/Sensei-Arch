// ═══════════════════════════════════════════════════════════════════
// FILE:     branch.dart
// LAYER:    domain (pure business model)
// PURPOSE:  The domain model representing a Branch in the app.
//
// WHO CREATES ME:
//   Mappers convert DTOs/Entities -> this model.
//
// WHO USES ME:
//   UseCases return me; ViewModels display me; UI renders me.
// ═══════════════════════════════════════════════════════════════════

import 'package:freezed_annotation/freezed_annotation.dart';

part 'branch.freezed.dart';

/// A domain model representing an IDH branch.
@freezed
class Branch with _$Branch {
  const factory Branch({
    required int id,
    required String name,
    required String region,
    required String manager,
    required int employeeCount,
    required int performanceScore,
    required String trendDirection,
    required String heroImageUrl,
  }) = _Branch;
}
