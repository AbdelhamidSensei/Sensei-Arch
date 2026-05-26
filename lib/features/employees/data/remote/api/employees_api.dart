// ═══════════════════════════════════════════════════════════════════
// FILE:     employees_api.dart
// LAYER:    data/remote (API)
// PURPOSE:  HTTP endpoints for the employees feature.
//
// PLAIN ENGLISH:
//   Returns mock employee data after a 400ms delay. Dio is injected
//   but unused — when real backends arrive, swap the body.
//
// WHO USES ME:
//   EmployeesRepositoryImpl calls these to fetch remote data.
// ═══════════════════════════════════════════════════════════════════

import 'package:dio/dio.dart';

import 'package:sensei/features/employees/data/remote/dto/employee_dto.dart';
import 'package:sensei/features/employees/data/remote/mock/mock_employees.dart';

/// API for the employees endpoints.
class EmployeesApi {
  EmployeesApi({required this.dio});
  final Dio dio;

  /// GET /employees — fetches all employees.
  ///
  /// TODO(backend): replace with `final r = await dio.get('/employees');`
  Future<List<EmployeeDto>> getEmployees() async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return MockEmployees.all;
  }

  /// GET /employees/{id} — fetches a single employee.
  Future<EmployeeDto> getEmployeeById(int id) async {
    await Future<void>.delayed(const Duration(milliseconds: 400));
    return MockEmployees.all.firstWhere((e) => e.id == id);
  }
}
