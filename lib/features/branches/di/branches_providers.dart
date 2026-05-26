// ═══════════════════════════════════════════════════════════════════
// FILE:     branches_providers.dart
// LAYER:    features/branches/di
// PURPOSE:  Riverpod providers for the branches feature.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:sensei/core/di/core_providers.dart';
import 'package:sensei/features/branches/data/local/dao/branches_dao.dart';
import 'package:sensei/features/branches/data/remote/api/branches_api.dart';
import 'package:sensei/features/branches/data/repository/branches_repository_impl.dart';
import 'package:sensei/features/branches/domain/repository/branches_repository.dart';
import 'package:sensei/features/branches/domain/usecase/get_branches_use_case.dart';
import 'package:sensei/features/branches/presentation/list/branches_list_ui_state.dart';
import 'package:sensei/features/branches/presentation/list/branches_list_view_model.dart';

// ── DAO ──────────────────────────────────────────────────────────
final branchesDaoProvider = Provider<BranchesDao>((ref) {
  return BranchesDao(ref.watch(appDatabaseProvider));
});

// ── API ──────────────────────────────────────────────────────────
final branchesApiProvider = Provider<BranchesApi>((ref) {
  return BranchesApi(dio: ref.watch(dioProvider));
});

// ── Repository ───────────────────────────────────────────────────
final branchesRepositoryProvider = Provider<BranchesRepository>((ref) {
  return BranchesRepositoryImpl(
    api: ref.watch(branchesApiProvider),
    dao: ref.watch(branchesDaoProvider),
    logger: ref.watch(appLoggerProvider),
  );
});

// ── Use Cases ────────────────────────────────────────────────────
final getBranchesUseCaseProvider = Provider<GetBranchesUseCase>((ref) {
  return GetBranchesUseCase(
    repository: ref.watch(branchesRepositoryProvider),
    logger: ref.watch(appLoggerProvider),
  );
});

// ── ViewModels ───────────────────────────────────────────────────
final branchesListViewModelProvider = StateNotifierProvider.autoDispose<
    BranchesListViewModel, BranchesListUiState>(
  (ref) {
    return BranchesListViewModel(
      getBranchesUseCase: ref.watch(getBranchesUseCaseProvider),
      logger: ref.watch(appLoggerProvider),
    );
  },
);
