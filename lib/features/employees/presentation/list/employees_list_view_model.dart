import 'dart:async';

import 'package:sensei/core/base/base_view_model.dart';
import 'package:sensei/core/domain/domain_error_messages.dart';
import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/employees/domain/usecase/get_employees_use_case.dart';
import 'package:sensei/features/employees/presentation/list/employees_list_ui_state.dart';

/// ViewModel for the employees list screen.
class EmployeesListViewModel extends BaseViewModel<EmployeesListUiState> {
  EmployeesListViewModel({
    required GetEmployeesUseCase getEmployeesUseCase,
    required AppLogger logger,
  })  : _getEmployeesUseCase = getEmployeesUseCase,
        super(const EmployeesListUiState(), logger: logger) {
    loadEmployees();
  }

  final GetEmployeesUseCase _getEmployeesUseCase;
  StreamSubscription<Resource<List<dynamic>>>? _subscription;

  void loadEmployees() {
    logger.d('loadEmployees()', viewModel: 'EmployeesListViewModel');
    _subscription?.cancel();

    _subscription = _getEmployeesUseCase.call().listen(
      (resource) {
        switch (resource) {
          case ResourceLoading():
            emit(
              state.copyWith(isLoading: true, errorMessage: null),
              reason: 'Loading started',
            );
          case ResourceSuccess(data: final items):
            emit(
              state.copyWith(isLoading: false, employees: items, errorMessage: null),
              reason: 'Employees loaded (${items.length})',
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

  void search(String query) {
    emit(state.copyWith(searchQuery: query), reason: 'Search: $query');
  }

  void refresh() {
    logger.d('refresh()', viewModel: 'EmployeesListViewModel');
    loadEmployees();
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}
