// ═══════════════════════════════════════════════════════════════════
// FILE:     database_connection.dart
// LAYER:    core/database
// PURPOSE:  Provides a file-backed LazyDatabase connection for Drift.
//
// PLAIN ENGLISH:
//   Previously the database used NativeDatabase.memory() which lost
//   all data when the app was closed. This file creates a REAL SQLite
//   file on disk at the app's documents directory so that mood entries,
//   points, streaks, cached data, and everything else survives app
//   restarts. This is critical for the stakeholder demo.
//
//   LazyDatabase defers the file lookup until the first query, which
//   avoids blocking app startup with async I/O.
//
// WHO CREATES ME:
//   The `appDatabaseProvider` in core_providers.dart.
//
// WHO USES ME:
//   AppDatabase receives the QueryExecutor returned by this function.
//
// WHAT I TALK TO:
//   path_provider (to find the documents directory), Drift's NativeDatabase.
// ═══════════════════════════════════════════════════════════════════

import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Creates a [LazyDatabase] backed by a file at `<documents>/sensei.sqlite`.
///
/// PLAIN ENGLISH: instead of keeping the database in memory (which vanishes
/// on app close), this writes it to a real file on the device. The
/// `LazyDatabase` wrapper means we don't do the async file lookup until
/// the first actual database operation — so app startup isn't blocked.
///
/// Called by: `appDatabaseProvider` in core_providers.dart.
/// Calls: [path_provider] to locate the documents directory.
LazyDatabase openConnection() {
  return LazyDatabase(() async {
    // Get the platform-specific documents directory.
    final dbFolder = await getApplicationDocumentsDirectory();
    // Create the database file path.
    final file = File(p.join(dbFolder.path, 'sensei.sqlite'));
    // Return a NativeDatabase backed by the file.
    return NativeDatabase.createInBackground(file);
  });
}
