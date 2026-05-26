// ═══════════════════════════════════════════════════════════════════
// FILE:     branch_entity_mapper.dart
// LAYER:    data/mapper
// PURPOSE:  Converts between Drift entities and domain Branch.
//
// WHO USES ME:
//   BranchesRepositoryImpl for cache read/write.
// ═══════════════════════════════════════════════════════════════════

import 'package:drift/drift.dart';

import 'package:sensei/core/database/app_database.dart';
import 'package:sensei/features/branches/domain/model/branch.dart';

/// Converts a Drift row to a domain [Branch].
extension BranchEntityMapper on BranchesTableData {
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

/// Converts a list of Drift rows to domain models.
extension BranchEntityListMapper on List<BranchesTableData> {
  List<Branch> toDomain() => map((e) => e.toDomain()).toList();
}

/// Converts a domain [Branch] to a Drift companion for insertion.
extension BranchToEntityMapper on Branch {
  BranchesTableCompanion toEntity() {
    return BranchesTableCompanion(
      id: Value(id),
      name: Value(name),
      region: Value(region),
      manager: Value(manager),
      employeeCount: Value(employeeCount),
      performanceScore: Value(performanceScore),
      trendDirection: Value(trendDirection),
      heroImageUrl: Value(heroImageUrl),
    );
  }
}
