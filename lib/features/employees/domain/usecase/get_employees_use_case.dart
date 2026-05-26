// ═══════════════════════════════════════════════════════════════════
// FILE:     get_employees_use_case.dart
// LAYER:    domain (business logic)
// PURPOSE:  Fetches the list of all employees.
// ═══════════════════════════════════════════════════════════════════

import 'package:sensei/core/logger/app_logger.dart';
import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/employees/domain/model/employee.dart';
import 'package:sensei/features/employees/domain/repository/employees_repository.dart';

/// Fetches all employees.
class GetEmployeesUseCase {
  GetEmployeesUseCase({
    required EmployeesRepository repository,
    required AppLogger logger,
  })  : _repository = repository,
        _logger = logger;

  final EmployeesRepository _repository;
  final AppLogger _logger;

  Stream<Resource<List<Employee>>> call() {
    _logger.d('GetEmployeesUseCase invoked', useCase: 'GetEmployeesUseCase');
    return _repository.getEmployees();
  }
}
