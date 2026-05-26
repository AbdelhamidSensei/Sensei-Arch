import 'package:drift/drift.dart';

/// Tracks mindful minute completions — one row per day.
class MindfulStreaksTable extends Table {
  DateTimeColumn get date => dateTime()();
  BoolColumn get completed => boolean().withDefault(const Constant(false))();

  @override
  Set<Column> get primaryKey => {date};
}
