// ═══════════════════════════════════════════════════════════════════
// FILE:     employees_providers.dart
// LAYER:    features/employees/di
// PURPOSE:  Riverpod providers for the employees feature.
// ═══════════════════════════════════════════════════════════════════

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:sensei/core/di/core_providers.dart';
import 'package:sensei/features/employees/data/local/dao/employees_dao.dart';
import 'package:sensei/features/employees/data/remote/api/employees_api.dart';
import 'package:sensei/features/employees/data/repository/employees_repository_impl.dart';
import 'package:sensei/features/employees/domain/repository/employees_repository.dart';
import 'package:sensei/features/employees/domain/usecase/get_employee_by_id_use_case.dart';
import 'package:sensei/features/employees/domain/usecase/get_employees_use_case.dart';
import 'package:sensei/features/employees/presentation/detail/employee_detail_ui_state.dart';
import 'package:sensei/features/employees/presentation/detail/employee_detail_view_model.dart';
import 'package:sensei/features/employees/presentation/list/employees_list_ui_state.dart';
import 'package:sensei/features/employees/presentation/list/employees_list_view_model.dart';

// ── DAO ──────────────────────────────────────────────────────────
final employeesDaoProvider = Provider<EmployeesDao>((ref) {
  return EmployeesDao(ref.watch(appDatabaseProvider));
});

// ── API ──────────────────────────────────────────────────────────
final employeesApiProvider = Provider<EmployeesApi>((ref) {
  return EmployeesApi(dio: ref.watch(dioProvider));
});

// ── Repository ───────────────────────────────────────────────────
final employeesRepositoryProvider = Provider<EmployeesRepository>((ref) {
  return EmployeesRepositoryImpl(
    api: ref.watch(employeesApiProvider),
    dao: ref.watch(employeesDaoProvider),
    logger: ref.watch(appLoggerProvider),
  );
});

// ── Use Cases ────────────────────────────────────────────────────
final getEmployeesUseCaseProvider = Provider<GetEmployeesUseCase>((ref) {
  return GetEmployeesUseCase(
    repository: ref.watch(employeesRepositoryProvider),
    logger: ref.watch(appLoggerProvider),
  );
});

final getEmployeeByIdUseCaseProvider = Provider<GetEmployeeByIdUseCase>((ref) {
  return GetEmployeeByIdUseCase(
    repository: ref.watch(employeesRepositoryProvider),
    logger: ref.watch(appLoggerProvider),
  );
});

// ── ViewModels ───────────────────────────────────────────────────
final employeesListViewModelProvider = StateNotifierProvider.autoDispose<
    EmployeesListViewModel, EmployeesListUiState>(
  (ref) {
    return EmployeesListViewModel(
      getEmployeesUseCase: ref.watch(getEmployeesUseCaseProvider),
      logger: ref.watch(appLoggerProvider),
    );
  },
);

final employeeDetailViewModelProvider = StateNotifierProvider.autoDispose
    .family<EmployeeDetailViewModel, EmployeeDetailUiState, int>(
  (ref, id) {
    return EmployeeDetailViewModel(
      employeeId: id,
      getEmployeeByIdUseCase: ref.watch(getEmployeeByIdUseCaseProvider),
      logger: ref.watch(appLoggerProvider),
    );
  },
);
