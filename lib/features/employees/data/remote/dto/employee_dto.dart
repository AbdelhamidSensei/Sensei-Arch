// ═══════════════════════════════════════════════════════════════════
// FILE:     employee_dto.dart
// LAYER:    data/remote (Data Transfer Object)
// PURPOSE:  Mirrors the JSON shape returned by the employees endpoint.
//
// WHO CREATES ME:
//   json_serializable generates fromJson; the API returns these.
//
// WHO USES ME:
//   EmployeesRepositoryImpl maps me to Employee domain model.
// ═══════════════════════════════════════════════════════════════════

import 'package:freezed_annotation/freezed_annotation.dart';

part 'employee_dto.freezed.dart';
part 'employee_dto.g.dart';

/// DTO matching the server JSON for an employee.
@freezed
class EmployeeDto with _$EmployeeDto {
  const factory EmployeeDto({
    required int id,
    required String name,
    required String role,
    required String branch,
    required String avatarUrl,
    required String email,
    required String phone,
    required String joinedDate,
    required String bio,
    @Default(false) bool isHrbp,
    required String department,
    int? reportsToId,
  }) = _EmployeeDto;

  factory EmployeeDto.fromJson(Map<String, dynamic> json) =>
      _$EmployeeDtoFromJson(json);
}
