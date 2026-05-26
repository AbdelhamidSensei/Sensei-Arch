import 'package:drift/drift.dart';

/// Drift table for caching policies locally.
class PoliciesTable extends Table {
  IntColumn get id => integer()();
  TextColumn get title => text()();
  TextColumn get category => text()();
  TextColumn get body => text().withDefault(const Constant(''))();
  DateTimeColumn get lastUpdated => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}
