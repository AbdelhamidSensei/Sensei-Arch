// ═══════════════════════════════════════════════════════════════════
// FILE:     shout_out.dart
// LAYER:    domain (pure business model)
// PURPOSE:  Domain model representing a shout-out between employees.
//
// WHO USES ME:
//   UseCases return me; ViewModels display me; UI renders me.
// ═══════════════════════════════════════════════════════════════════

import 'package:freezed_annotation/freezed_annotation.dart';

part 'shout_out.freezed.dart';

/// A domain model representing a shout-out.
@freezed
class ShoutOut with _$ShoutOut {
  const factory ShoutOut({
    required int id,
    required String fromName,
    required int toEmployeeId,
    required String toName,
    required String message,
    required DateTime sentAt,
  }) = _ShoutOut;
}
