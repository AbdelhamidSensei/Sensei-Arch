// ═══════════════════════════════════════════════════════════════════
// FILE:     employee_entity_mapper.dart
// LAYER:    data/mapper
// PURPOSE:  Converts between Drift entities and domain Employee.
// ═══════════════════════════════════════════════════════════════════

import 'package:drift/drift.dart';

import 'package:sensei/core/database/app_database.dart';
import 'package:sensei/features/employees/domain/model/employee.dart';

/// Converts a Drift row to a domain [Employee].
extension EmployeeEntityMapper on EmployeesTableData {
  Employee toDomain() {
    return Employee(
      id: id,
      name: name,
      role: role,
      branch: branch,
      avatarUrl: avatarUrl,
      email: email,
      phone: phone,
      joinedDate: joinedDate,
      bio: bio,
      isHrbp: isHrbp,
      department: department,
      reportsToId: reportsToId,
    );
  }
}

/// Converts a list of Drift rows to domain models.
extension EmployeeEntityListMapper on List<EmployeesTableData> {
  List<Employee> toDomain() => map((e) => e.toDomain()).toList();
}

/// Converts a domain [Employee] to a Drift companion for insertion.
extension EmployeeToEntityMapper on Employee {
  EmployeesTableCompanion toEntity() {
    return EmployeesTableCompanion(
      id: Value(id),
      name: Value(name),
      role: Value(role),
      branch: Value(branch),
      avatarUrl: Value(avatarUrl),
      email: Value(email),
      phone: Value(phone),
      joinedDate: Value(joinedDate),
      bio: Value(bio),
      isHrbp: Value(isHrbp),
      department: Value(department),
      reportsToId: Value(reportsToId),
    );
  }
}
