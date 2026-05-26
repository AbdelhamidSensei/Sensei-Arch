import 'dart:async';

import 'package:sensei/core/base/base_view_model.dart';
import 'package:sensei/core/domain/domain_error_messages.dart';
import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/branches/domain/usecase/get_branches_use_case.dart';
import 'package:sensei/features/branches/presentation/list/branches_list_ui_state.dart';

/// ViewModel for the branches list screen.
class BranchesListViewModel extends BaseViewModel<BranchesListUiState> {
  BranchesListViewModel({
    required GetBranchesUseCase getBranchesUseCase,
    required AppLogger logger,
  })  : _getBranchesUseCase = getBranchesUseCase,
        super(const BranchesListUiState(), logger: logger) {
    loadBranches();
  }

  final GetBranchesUseCase _getBranchesUseCase;
  StreamSubscription<Resource<List<dynamic>>>? _subscription;

  void loadBranches() {
    logger.d('loadBranches()', viewModel: 'BranchesListViewModel');
    _subscription?.cancel();

    _subscription = _getBranchesUseCase.call().listen(
      (resource) {
        switch (resource) {
          case ResourceLoading():
            emit(
              state.copyWith(isLoading: true, errorMessage: null),
              reason: 'Loading started',
            );
          case ResourceSuccess(data: final items):
            emit(
              state.copyWith(isLoading: false, items: items, errorMessage: null),
              reason: 'Branches loaded (${items.length})',
            );
          case ResourceError(error: final domainError):
            emit(
              state.copyWith(
                isLoading: false,
                errorMessage: DomainErrorMessages.messageFor(domainError),
              ),
              reason: 'Error',
            );
        }
      },
    );
  }

  void refresh() {
    logger.d('refresh()', viewModel: 'BranchesListViewModel');
    loadBranches();
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}
