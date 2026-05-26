// ═══════════════════════════════════════════════════════════════════
// FILE:     top_performer_dto_mapper.dart
// LAYER:    data/mapper
// PURPOSE:  Converts TopPerformerDto -> TopPerformer domain model.
// ═══════════════════════════════════════════════════════════════════

import 'package:sensei/features/recognition/data/remote/dto/top_performer_dto.dart';
import 'package:sensei/features/recognition/domain/model/top_performer.dart';

/// Converts a single [TopPerformerDto] to a domain [TopPerformer].
extension TopPerformerDtoMapper on TopPerformerDto {
  TopPerformer toDomain() {
    return TopPerformer(
      id: id,
      employeeName: employeeName,
      role: role,
      branch: branch,
      photoUrl: photoUrl,
      monthlyPoints: monthlyPoints,
      achievement: achievement,
    );
  }
}

/// Converts a list of [TopPerformerDto]s to domain models.
extension TopPerformerDtoListMapper on List<TopPerformerDto> {
  List<TopPerformer> toDomain() => map((dto) => dto.toDomain()).toList();
}
