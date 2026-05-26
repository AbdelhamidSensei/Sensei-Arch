import 'package:drift/drift.dart';

/// Tracks daily boost habits — one row per day.
class DailyBoostLogsTable extends Table {
  DateTimeColumn get date => dateTime()();
  IntColumn get steps => integer().withDefault(const Constant(0))();
  IntColumn get hydrationCups => integer().withDefault(const Constant(0))();
  IntColumn get sleepHours => integer().withDefault(const Constant(7))();
  BoolColumn get moodLogged => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {date};
}
