// ═══════════════════════════════════════════════════════════════════
// FILE:     app_database.dart
// LAYER:    core/database
// PURPOSE:  The root database class that ties together all tables and DAOs
//           from every feature in the app.
//
// PLAIN ENGLISH:
//   This is the "main control panel" for the local SQLite database.
//   It lists every table the database contains. Drift reads this class
//   during code generation and creates all the SQL setup, migration,
//   and query code we need.
//
//   Previously this lived inside features/users/. It was moved here in
//   Phase 0 so that multiple features can register their tables to a
//   single shared database instance.
//
// WHO CREATES ME:
//   Riverpod provider `appDatabaseProvider` in core_providers.dart.
//
// WHO USES ME:
//   DAOs from every feature are accessed through this database instance.
//
// WHAT I TALK TO:
//   SQLite (via sqlite3_flutter_libs), Drift's generated code.
// ═══════════════════════════════════════════════════════════════════

import 'package:drift/drift.dart';

import 'package:sensei/features/branches/data/local/entity/branches_table.dart';
import 'package:sensei/features/employees/data/local/entity/employees_table.dart';
import 'package:sensei/features/events/data/local/entity/events_table.dart';
import 'package:sensei/features/fun_hub/data/local/entity/daily_boost_logs_table.dart';
import 'package:sensei/features/fun_hub/data/local/entity/mindful_streaks_table.dart';
import 'package:sensei/features/gamification/data/local/entity/earned_badges_table.dart';
import 'package:sensei/features/gamification/data/local/entity/mission_progress_table.dart';
import 'package:sensei/features/gamification/data/local/entity/points_table.dart';
import 'package:sensei/features/mood/data/local/entity/journal_entries_table.dart';
import 'package:sensei/features/mood/data/local/entity/mood_entries_table.dart';
import 'package:sensei/features/newsletters/data/local/entity/newsletters_table.dart';
import 'package:sensei/features/policies/data/local/entity/policies_table.dart';
import 'package:sensei/features/recognition/data/local/entity/recognitions_table.dart';
import 'package:sensei/features/recognition/data/local/entity/shout_outs_table.dart';
import 'package:sensei/features/speakup/data/local/entity/speakup_submissions_table.dart';
import 'package:sensei/features/surveys/data/local/entity/survey_responses_table.dart';

// This 'part' tells build_runner where to put the generated database code.
part 'app_database.g.dart';

/// The application's SQLite database powered by Drift.
///
/// PLAIN ENGLISH: the single local database instance. It knows about
/// all tables across every feature and provides access to DAOs. The
/// schema version lets Drift handle migrations when you add/change
/// tables in the future.
///
/// As new features are added, their table classes are appended to the
/// `tables` list below. Each feature's table definition stays in its
/// own folder (e.g., `features/X/data/local/entity/`), but registers
/// here for Drift to include in the schema.
///
/// Called by: Riverpod creates one instance at app startup.
/// Calls: SQLite engine (via generated code).
@DriftDatabase(tables: [
  NewslettersTable,
  EventsTable,
  BranchesTable,
  RecognitionsTable,
  ShoutOutsTable,
  EmployeesTable,
  MoodEntriesTable,
  JournalEntriesTable,
  MissionProgressTable,
  EarnedBadgesTable,
  PointsTable,
  SurveyResponsesTable,
  SpeakupSubmissionsTable,
  DailyBoostLogsTable,
  MindfulStreaksTable,
  PoliciesTable,
])
class AppDatabase extends _$AppDatabase {
  /// Creates the database with the given [QueryExecutor].
  ///
  /// The executor determines where the database file lives on disk.
  /// See [database_connection.dart] for the file-backed connection.
  AppDatabase(super.e);

  /// The schema version. Increment this when you change table definitions
  /// and add a migration strategy in [migration].
  ///
  /// During development we drop and recreate. Before release, lock the
  /// version and write proper migration steps.
  @override
  int get schemaVersion => 1;
}
