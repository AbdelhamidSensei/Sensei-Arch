// ═══════════════════════════════════════════════════════════════════
// FILE:     top_performer_dto.dart
// LAYER:    data/remote (Data Transfer Object)
// PURPOSE:  Mirrors the JSON shape for top performer data.
//
// WHO USES ME:
//   RecognitionRepositoryImpl maps me to TopPerformer domain model.
// ═══════════════════════════════════════════════════════════════════

import 'package:freezed_annotation/freezed_annotation.dart';

part 'top_performer_dto.freezed.dart';
part 'top_performer_dto.g.dart';

/// DTO matching the server JSON for a top performer.
@freezed
class TopPerformerDto with _$TopPerformerDto {
  const factory TopPerformerDto({
    required int id,
    required String employeeName,
    required String role,
    required String branch,
    required String photoUrl,
    required int monthlyPoints,
    required String achievement,
  }) = _TopPerformerDto;

  factory TopPerformerDto.fromJson(Map<String, dynamic> json) =>
      _$TopPerformerDtoFromJson(json);
}
