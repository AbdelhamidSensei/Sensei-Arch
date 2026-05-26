// ═══════════════════════════════════════════════════════════════════
// FILE:     get_branches_use_case.dart
// LAYER:    domain (business logic)
// PURPOSE:  Fetches the list of all branches.
//
// WHO CREATES ME:
//   Riverpod provider in branches_providers.dart.
//
// WHO USES ME:
//   BranchesListViewModel calls this.
// ═══════════════════════════════════════════════════════════════════

import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/branches/domain/model/branch.dart';
import 'package:sensei/features/branches/domain/repository/branches_repository.dart';

/// Fetches all branches.
class GetBranchesUseCase {
  GetBranchesUseCase({
    required BranchesRepository repository,
    required AppLogger logger,
  })  : _repository = repository,
        _logger = logger;

  final BranchesRepository _repository;
  final AppLogger _logger;

  Stream<Resource<List<Branch>>> call() {
    _logger.d('GetBranchesUseCase invoked', useCase: 'GetBranchesUseCase');
    return _repository.getBranches();
  }
}
