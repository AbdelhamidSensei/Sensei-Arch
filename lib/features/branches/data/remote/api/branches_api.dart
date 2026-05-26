// ═══════════════════════════════════════════════════════════════════
// FILE:     branches_api.dart
// LAYER:    data/remote (API)
// PURPOSE:  HTTP endpoints for the branches feature.
//
// WHO CREATES ME:
//   Riverpod provider in branches_providers.dart.
//
// WHO USES ME:
//   BranchesRepositoryImpl calls these to fetch remote data.
// ═══════════════════════════════════════════════════════════════════

import 'package:dio/dio.dart';

import 'package:sensei/features/branches/data/remote/dto/branch_dto.dart';
import 'package:sensei/features/branches/data/remote/mock/mock_branches.dart';

/// API for the branches endpoints.
class BranchesApi {
  BranchesApi({required this.dio});
  final Dio dio;

  /// GET /branches — fetches all branches.
  ///
  /// TODO(backend): replace with `final r = await dio.get('/branches', ...);`
  Future<List<BranchDto>> getBranches() async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return MockBranches.all;
  }
}
