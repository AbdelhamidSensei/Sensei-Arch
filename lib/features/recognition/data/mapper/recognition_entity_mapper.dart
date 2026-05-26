// ═══════════════════════════════════════════════════════════════════
// FILE:     recognition_entity_mapper.dart
// LAYER:    data/mapper
// PURPOSE:  Converts between Drift entities and domain models.
// ═══════════════════════════════════════════════════════════════════

import 'package:drift/drift.dart';

import 'package:sensei/core/database/app_database.dart';
import 'package:sensei/features/recognition/domain/model/shout_out.dart';
import 'package:sensei/features/recognition/domain/model/top_performer.dart';

/// Converts a Drift row to a domain [TopPerformer].
extension TopPerformerEntityMapper on RecognitionsTableData {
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

/// Converts a list of Drift rows to domain models.
extension TopPerformerEntityListMapper on List<RecognitionsTableData> {
  List<TopPerformer> toDomain() => map((e) => e.toDomain()).toList();
}

/// Converts a domain [TopPerformer] to a Drift companion for insertion.
extension TopPerformerToEntityMapper on TopPerformer {
  RecognitionsTableCompanion toEntity() {
    return RecognitionsTableCompanion(
      id: Value(id),
      employeeName: Value(employeeName),
      role: Value(role),
      branch: Value(branch),
      photoUrl: Value(photoUrl),
      monthlyPoints: Value(monthlyPoints),
      achievement: Value(achievement),
    );
  }
}

/// Converts a Drift row to a domain [ShoutOut].
extension ShoutOutEntityMapper on ShoutOutsTableData {
  ShoutOut toDomain() {
    return ShoutOut(
      id: id,
      fromName: fromName,
      toEmployeeId: toEmployeeId,
      toName: toName,
      message: message,
      sentAt: sentAt,
    );
  }
}

/// Converts a list of Drift rows to domain models.
extension ShoutOutEntityListMapper on List<ShoutOutsTableData> {
  List<ShoutOut> toDomain() => map((e) => e.toDomain()).toList();
}

/// Converts a domain [ShoutOut] to a Drift companion for insertion.
extension ShoutOutToEntityMapper on ShoutOut {
  ShoutOutsTableCompanion toEntity() {
    return ShoutOutsTableCompanion(
      fromName: Value(fromName),
      toEmployeeId: Value(toEmployeeId),
      toName: Value(toName),
      message: Value(message),
      sentAt: Value(sentAt),
    );
  }
}
