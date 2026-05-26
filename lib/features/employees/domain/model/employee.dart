// ═══════════════════════════════════════════════════════════════════
// FILE:     employee.dart
// LAYER:    domain (pure business model)
// PURPOSE:  The domain model representing an Employee in the app.
//
// WHO CREATES ME:
//   Mappers convert DTOs/Entities -> this model.
//
// WHO USES ME:
//   UseCases return me; ViewModels display me; UI renders me.
// ═══════════════════════════════════════════════════════════════════

import 'package:freezed_annotation/freezed_annotation.dart';

part 'employee.freezed.dart';

/// A domain model representing an IDH employee.
@freezed
class Employee with _$Employee {
  const factory Employee({
    required int id,
    required String name,
    required String role,
    required String branch,
    required String avatarUrl,
    required String email,
    required String phone,
    required DateTime joinedDate,
    required String bio,
    @Default(false) bool isHrbp,
    required String department,
    int? reportsToId,
  }) = _Employee;
}
