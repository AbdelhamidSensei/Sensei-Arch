import 'package:drift/drift.dart';

/// Drift table for anonymous SpeakUp submissions.
class SpeakupSubmissionsTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get reference => text()();
  TextColumn get category => text()();
  TextColumn get body => text()();
  DateTimeColumn get submittedAt => dateTime()();
}
