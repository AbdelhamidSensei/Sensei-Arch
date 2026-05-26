// ═══════════════════════════════════════════════════════════════════
// FILE:     survey_responses_table.dart
// LAYER:    data/local (Drift table definition)
// PURPOSE:  Defines the schema of the "survey_responses_table" in SQLite.
//
// PLAIN ENGLISH:
//   Drift table for storing user responses to survey questions locally.
//   Each row is one answer: which survey, which question, the response
//   value (as text — could be a rating number, a choice, or free text),
//   and when it was submitted.
//
// WHO CREATES ME:
//   Drift code generator reads this; registered in AppDatabase.
//
// WHO USES ME:
//   SurveysDao queries this table.
// ═══════════════════════════════════════════════════════════════════

import 'package:drift/drift.dart';

/// Drift table definition for storing survey responses locally.
class SurveyResponsesTable extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get surveyId => integer()();
  IntColumn get questionId => integer()();
  TextColumn get responseValue => text()();
  DateTimeColumn get submittedAt => dateTime()();
}
