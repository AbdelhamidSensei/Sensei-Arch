// ═══════════════════════════════════════════════════════════════════
// FILE:     employees_repository.dart
// LAYER:    domain (repository interface)
// PURPOSE:  Contract for accessing employee data from any source.
// ═══════════════════════════════════════════════════════════════════

import 'package:sensei/core/result/resource.dart';
import 'package:sensei/features/employees/domain/model/employee.dart';

/// Contract for accessing employee data.
abstract class EmployeesRepository {
  /// Fetches all employees. Emits loading -> cache -> network result.
  Stream<Resource<List<Employee>>> getEmployees();

  /// Fetches a single employee by [id].
  Stream<Resource<Employee>> getEmployeeById(int id);
}
