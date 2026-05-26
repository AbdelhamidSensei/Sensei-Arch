import 'package:drift/drift.dart';

import 'package:sensei/core/database/app_database.dart';

/// DAO for SpeakUp submissions.
class SpeakupDao {
  SpeakupDao(this._db);
  final AppDatabase _db;

  Future<void> insertSubmission(SpeakupSubmissionsTableCompanion entry) {
    return _db.into(_db.speakupSubmissionsTable).insert(entry);
  }

  Stream<List<SpeakupSubmissionsTableData>> watchAll() {
    return (_db.select(_db.speakupSubmissionsTable)
          ..orderBy([(t) => OrderingTerm.desc(t.submittedAt)]))
        .watch();
  }
}
