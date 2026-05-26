// ═══════════════════════════════════════════════════════════════════
// FILE:     branches_repository.dart
// LAYER:    domain (repository interface)
// PURPOSE:  Contract for accessing branch data from any source.
//
// WHO USES ME:
//   Use cases depend on this interface (not the implementation).
// ═══════════════════════════════════════════════════════════════════

import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/branches/domain/model/branch.dart';

/// Contract for accessing branch data.
abstract class BranchesRepository {
  /// Fetches all branches. Emits loading -> cache -> network result.
  Stream<Resource<List<Branch>>> getBranches();
}
