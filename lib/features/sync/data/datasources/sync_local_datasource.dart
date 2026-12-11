import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:register_help_app/core/database/app_database.dart';

class PendingRow {
  const PendingRow(this.id, this.payload, this.attempts);
  final String id;
  final Map<String, dynamic> payload;
  final int attempts;
}

/// Transiciones de estado de la cola de salida. Cada una es atomica (una sentencia).
class SyncLocalDataSource {
  const SyncLocalDataSource(this._db);
  final AppDatabase _db;

  $LocalRecordsTable get _t => _db.localRecords;

  Future<List<PendingRow>> nextPending(int limit) async {
    final rows =
        await (_db.select(_t)
              ..where(
                (t) =>
                    t.syncStatus.equals('pending') &
                    t.deleteRequested.equals(false),
              )
              ..orderBy([(t) => OrderingTerm.asc(t.createdAt)])
              ..limit(limit))
            .get();
    return [
      for (final r in rows)
        PendingRow(
          r.id,
          jsonDecode(r.payload) as Map<String, dynamic>,
          r.attempts,
        ),
    ];
  }

  Future<void> markSyncing(List<String> ids) =>
      (_db.update(_t)..where((t) => t.id.isIn(ids))).write(
        const LocalRecordsCompanion(syncStatus: Value('syncing')),
      );

  Future<void> markSynced(String id) =>
      (_db.update(_t)..where((t) => t.id.equals(id))).write(
        LocalRecordsCompanion(
          syncStatus: const Value('synced'),
          syncedAt: Value(DateTime.now()),
          lastError: const Value(null),
        ),
      );

  Future<void> markRejected(String id, String error) =>
      (_db.update(_t)..where((t) => t.id.equals(id))).write(
        LocalRecordsCompanion(
          syncStatus: const Value('error'),
          lastError: Value(error),
        ),
      );

  /// Vuelve a la cola sumando un intento y guardando el motivo.
  Future<void> revertToPending(List<String> ids, String error) =>
      (_db.update(_t)..where((t) => t.id.isIn(ids))).write(
        LocalRecordsCompanion.custom(
          syncStatus: const Constant('pending'),
          attempts: _t.attempts + const Constant(1),
          lastError: Constant(error),
        ),
      );

  Future<List<String>> pendingDeleteIds() async {
    final rows =
        await (_db.select(_t)..where(
              (t) =>
                  t.deleteRequested.equals(true) &
                  t.syncStatus.equals('syncing').not(),
            ))
            .get();
    return [for (final r in rows) r.id];
  }

  Future<void> remove(String id) =>
      (_db.delete(_t)..where((t) => t.id.equals(id))).go();

  Future<int> pendingCount() async {
    final c = _t.id.count();
    final q = _db.selectOnly(_t)
      ..addColumns([c])
      ..where(
        _t.syncStatus.equals('pending') & _t.deleteRequested.equals(false),
      );
    return (await q.getSingle()).read(c) ?? 0;
  }
}
