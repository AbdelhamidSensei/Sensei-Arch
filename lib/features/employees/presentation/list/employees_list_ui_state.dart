import 'package:freezed_annotation/freezed_annotation.dart';

import 'package:sensei/features/employees/domain/model/employee.dart';

part 'employees_list_ui_state.freezed.dart';

/// UI state for the employees list screen.
@freezed
class EmployeesListUiState with _$EmployeesListUiState {
  const factory EmployeesListUiState({
    @Default(false) bool isLoading,
    @Default(<Employee>[]) List<Employee> employees,
    String? errorMessage,
    @Default('') String searchQuery,
  }) = _EmployeesListUiState;
}
