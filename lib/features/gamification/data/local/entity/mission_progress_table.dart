import 'package:drift/drift.dart';

/// Tracks progress on missions. One row per mission.
class MissionProgressTable extends Table {
  IntColumn get missionId => integer()();
  IntColumn get currentProgress => integer().withDefault(const Constant(0))();
  DateTimeColumn get completedAt => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {missionId};
}
