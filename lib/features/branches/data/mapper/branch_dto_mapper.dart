// ═══════════════════════════════════════════════════════════════════
// FILE:     branch_dto_mapper.dart
// LAYER:    data/mapper
// PURPOSE:  Converts BranchDto -> Branch domain model.
//
// WHO USES ME:
//   BranchesRepositoryImpl after fetching from API.
// ═══════════════════════════════════════════════════════════════════

import 'package:sensei/features/branches/data/remote/dto/branch_dto.dart';
import 'package:sensei/features/branches/domain/model/branch.dart';

/// Converts a single [BranchDto] to a domain [Branch].
extension BranchDtoMapper on BranchDto {
  Branch toDomain() {
    return Branch(
      id: id,
      name: name,
      region: region,
      manager: manager,
      employeeCount: employeeCount,
      performanceScore: performanceScore,
      trendDirection: trendDirection,
      heroImageUrl: heroImageUrl,
    );
  }
}

/// Converts a list of [BranchDto]s to domain models.
extension BranchDtoListMapper on List<BranchDto> {
  List<Branch> toDomain() => map((dto) => dto.toDomain()).toList();
}
