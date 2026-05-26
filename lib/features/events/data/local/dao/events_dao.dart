// ═══════════════════════════════════════════════════════════════════
// FILE:     events_dao.dart
// LAYER:    data/local (Data Access Object)
// PURPOSE:  Type-safe queries for the events_table in SQLite.
//
// PLAIN ENGLISH:
//   The "doorman" for the events cache table. Provides methods to
//   watch, read, insert, update RSVP, and clear cached events.
//
// WHO CREATES ME:
//   Riverpod provider in events_providers.dart.
//
// WHO USES ME:
//   EventsRepositoryImpl calls these to read/write cache.
// ═══════════════════════════════════════════════════════════════════

import 'package:drift/drift.dart';

import 'package:sensei/core/database/app_database.dart';

/// DAO for the events cache table.
class EventsDao {
  EventsDao(this._db);
  final AppDatabase _db;

  /// Watches all cached events, ordered by startsAt ascending (upcoming first).
  Stream<List<EventsTableData>> watchAll() {
    return (_db.select(_db.eventsTable)
          ..orderBy([
            (t) => OrderingTerm.asc(t.startsAt),
          ]))
        .watch();
  }

  /// Fetches a single event by [id].
  Future<EventsTableData?> getById(int id) {
    return (_db.select(_db.eventsTable)
          ..where((t) => t.id.equals(id)))
        .getSingleOrNull();
  }

  /// Inserts or replaces a list of events.
  Future<void> upsertAll(List<EventsTableCompanion> items) async {
    await _db.batch((batch) {
      batch.insertAllOnConflictUpdate(_db.eventsTable, items);
    });
  }

  /// Toggles the RSVP status for an event.
  Future<void> toggleRsvp(int id, {required bool isRsvpd}) async {
    await (_db.update(_db.eventsTable)..where((t) => t.id.equals(id)))
        .write(EventsTableCompanion(isRsvpd: Value(isRsvpd)));
  }

  /// Deletes all cached events.
  Future<void> clear() {
    return _db.delete(_db.eventsTable).go();
  }
}
