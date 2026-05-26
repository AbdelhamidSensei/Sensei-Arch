// ═══════════════════════════════════════════════════════════════════
// FILE:     branch_dto.dart
// LAYER:    data/remote (Data Transfer Object)
// PURPOSE:  Mirrors the JSON shape returned by the branches endpoint.
//
// WHO CREATES ME:
//   json_serializable generates fromJson; the API returns these.
//
// WHO USES ME:
//   BranchesRepositoryImpl maps me to Branch domain model.
// ═══════════════════════════════════════════════════════════════════

import 'package:freezed_annotation/freezed_annotation.dart';

part 'branch_dto.freezed.dart';
part 'branch_dto.g.dart';

/// DTO matching the server JSON for a branch.
@freezed
class BranchDto with _$BranchDto {
  const factory BranchDto({
    required int id,
    required String name,
    required String region,
    required String manager,
    required int employeeCount,
    required int performanceScore,
    required String trendDirection,
    required String heroImageUrl,
  }) = _BranchDto;

  factory BranchDto.fromJson(Map<String, dynamic> json) =>
      _$BranchDtoFromJson(json);
}
