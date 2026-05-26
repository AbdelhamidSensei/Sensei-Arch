// ═══════════════════════════════════════════════════════════════════
// FILE:     employee_dto_mapper.dart
// LAYER:    data/mapper
// PURPOSE:  Converts EmployeeDto -> Employee domain model.
// ═══════════════════════════════════════════════════════════════════

import 'package:sensei/features/employees/data/remote/dto/employee_dto.dart';
import 'package:sensei/features/employees/domain/model/employee.dart';

/// Converts a single [EmployeeDto] to a domain [Employee].
extension EmployeeDtoMapper on EmployeeDto {
  Employee toDomain() {
    return Employee(
      id: id,
      name: name,
      role: role,
      branch: branch,
      avatarUrl: avatarUrl,
      email: email,
      phone: phone,
      joinedDate: DateTime.parse(joinedDate),
      bio: bio,
      isHrbp: isHrbp,
      department: department,
      reportsToId: reportsToId,
    );
  }
}

/// Converts a list of [EmployeeDto]s to domain models.
extension EmployeeDtoListMapper on List<EmployeeDto> {
  List<Employee> toDomain() => map((dto) => dto.toDomain()).toList();
}
