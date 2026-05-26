import 'package:drift/drift.dart';

/// Singleton row tracking total points, streak, and last active date.
class PointsTable extends Table {
  IntColumn get id => integer().withDefault(const Constant(1))();
  IntColumn get totalPoints => integer().withDefault(const Constant(0))();
  IntColumn get streakDays => integer().withDefault(const Constant(0))();
  DateTimeColumn get lastActiveDate => dateTime().nullable()();

  @override
  Set<Column> get primaryKey => {id};
}
