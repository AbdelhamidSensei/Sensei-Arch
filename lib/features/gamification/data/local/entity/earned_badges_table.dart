import 'package:drift/drift.dart';

/// Tracks which badges the user has earned.
class EarnedBadgesTable extends Table {
  IntColumn get badgeId => integer()();
  DateTimeColumn get earnedAt => dateTime()();

  @override
  Set<Column> get primaryKey => {badgeId};
}
