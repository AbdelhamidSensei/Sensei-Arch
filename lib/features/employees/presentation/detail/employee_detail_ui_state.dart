import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:sensei/features/employees/domain/model/employee.dart';

part 'employee_detail_ui_state.freezed.dart';

/// UI state for the employee detail screen.
@freezed
class EmployeeDetailUiState with _$EmployeeDetailUiState {
  const factory EmployeeDetailUiState({
    @Default(false) bool isLoading,
    Employee? employee,
    String? errorMessage,
  }) = _EmployeeDetailUiState;
}
