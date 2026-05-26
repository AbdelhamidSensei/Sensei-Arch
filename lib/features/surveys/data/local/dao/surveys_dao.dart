// ═══════════════════════════════════════════════════════════════════
// FILE:     surveys_dao.dart
// LAYER:    data/local (Data Access Object)
// PURPOSE:  Type-safe queries for the survey_responses_table in SQLite.
//
// PLAIN ENGLISH:
//   The "doorman" for the survey responses table. Provides methods
//   to watch responses for a survey, insert a single response, and
//   retrieve the set of survey IDs that have been completed.
//
// WHO CREATES ME:
//   Riverpod provider in surveys_providers.dart.
//
// WHO USES ME:
//   SurveysRepositoryImpl calls these to read/write responses.
// ═══════════════════════════════════════════════════════════════════

import 'package:drift/drift.dart';

import 'package:sensei/core/database/app_database.dart';

/// DAO for the survey responses table.
class SurveysDao {
  SurveysDao(this._db);
  final AppDatabase _db;

  /// Watches all responses for a given [surveyId], ordered by submittedAt.
  Stream<List<SurveyResponsesTableData>> watchResponsesForSurvey(
    int surveyId,
  ) {
    return (_db.select(_db.surveyResponsesTable)
          ..where((t) => t.surveyId.equals(surveyId))
          ..orderBy([(t) => OrderingTerm.asc(t.submittedAt)]))
        .watch();
  }

  /// Inserts a single response row.
  Future<void> insertResponse(SurveyResponsesTableCompanion companion) {
    return _db.into(_db.surveyResponsesTable).insert(companion);
  }

  /// Returns the set of survey IDs for which at least one response exists.
  ///
  /// PLAIN ENGLISH: we consider a survey "completed" once it has any
  /// responses stored locally. The repository uses this to mark surveys
  /// as completed in the domain model.
  Future<Set<int>> getCompletedSurveyIds() async {
    final rows = await (_db.selectOnly(_db.surveyResponsesTable, distinct: true)
          ..addColumns([_db.surveyResponsesTable.surveyId]))
        .get();
    return rows
        .map((row) => row.read(_db.surveyResponsesTable.surveyId)!)
        .toSet();
  }
}
