import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:register_help_app/core/database/tables.dart';

part 'app_database.g.dart';

@DriftDatabase(tables: [LocalRecords, KvEntries])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.e);

  /// Base de datos cifrada (SQLite3 Multiple Ciphers) con la llave guardada en el almacen seguro.
  static Future<AppDatabase> open({
    required String key,
    String name = 'help_records.db',
  }) async {
    final dir = await getApplicationSupportDirectory();
    final file = File(p.join(dir.path, name));
    return AppDatabase(
      NativeDatabase.createInBackground(
        file,
        setup: (db) {
          db.execute("PRAGMA key = '$key';");
          assert(
            db.select('PRAGMA cipher;').isNotEmpty,
            'La base local no esta cifrada: sqlite3mc no se cargo.',
          );
        },
      ),
    );
  }

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    beforeOpen: (details) async {
      // Un cierre brusco durante el envio deja filas "syncing": vuelven a la cola.
      await customStatement(
        "UPDATE local_records SET sync_status = 'pending' WHERE sync_status = 'syncing'",
      );
    },
  );

  Future<String?> getKv(String key) async {
    final row = await (select(
      kvEntries,
    )..where((t) => t.key.equals(key))).getSingleOrNull();
    return row?.value;
  }

  Future<void> setKv(String key, String value) => into(
    kvEntries,
  ).insertOnConflictUpdate(KvEntriesCompanion.insert(key: key, value: value));

  Future<void> deleteKv(String key) =>
      (delete(kvEntries)..where((t) => t.key.equals(key))).go();
}
