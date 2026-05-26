// ═══════════════════════════════════════════════════════════════════
// FILE:     get_employee_by_id_use_case.dart
// LAYER:    domain (business logic)
// PURPOSE:  Fetches a single employee by ID.
// ═══════════════════════════════════════════════════════════════════

import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/employees/domain/model/employee.dart';
import 'package:sensei/features/employees/domain/repository/employees_repository.dart';

/// Fetches a single employee by ID.
class GetEmployeeByIdUseCase {
  GetEmployeeByIdUseCase({
    required EmployeesRepository repository,
    required AppLogger logger,
  })  : _repository = repository,
        _logger = logger;

  final EmployeesRepository _repository;
  final AppLogger _logger;

  Stream<Resource<Employee>> call(int id) {
    _logger.d('GetEmployeeByIdUseCase invoked (id=$id)', useCase: 'GetEmployeeByIdUseCase');
    return _repository.getEmployeeById(id);
  }
}
