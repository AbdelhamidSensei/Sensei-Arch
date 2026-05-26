import 'dart:async';

import 'package:sensei/core/base/base_view_model.dart';
import 'package:sensei/core/domain/domain_error_messages.dart';
import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/employees/domain/usecase/get_employee_by_id_use_case.dart';
import 'package:sensei/features/employees/presentation/detail/employee_detail_ui_state.dart';

/// ViewModel for the employee detail screen.
class EmployeeDetailViewModel extends BaseViewModel<EmployeeDetailUiState> {
  EmployeeDetailViewModel({
    required int employeeId,
    required GetEmployeeByIdUseCase getEmployeeByIdUseCase,
    required AppLogger logger,
  })  : _employeeId = employeeId,
        _getEmployeeByIdUseCase = getEmployeeByIdUseCase,
        super(const EmployeeDetailUiState(), logger: logger) {
    _load();
  }

  final int _employeeId;
  final GetEmployeeByIdUseCase _getEmployeeByIdUseCase;
  StreamSubscription<Resource<dynamic>>? _subscription;

  void _load() {
    logger.d('load employee $_employeeId', viewModel: 'EmployeeDetailViewModel');
    _subscription?.cancel();

    _subscription = _getEmployeeByIdUseCase.call(_employeeId).listen(
      (resource) {
        switch (resource) {
          case ResourceLoading():
            emit(state.copyWith(isLoading: true, errorMessage: null), reason: 'Loading');
          case ResourceSuccess(data: final employee):
            emit(state.copyWith(isLoading: false, employee: employee), reason: 'Loaded');
          case ResourceError(error: final e):
            emit(
              state.copyWith(isLoading: false, errorMessage: DomainErrorMessages.messageFor(e)),
              reason: 'Error',
            );
        }
      },
    );
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}
