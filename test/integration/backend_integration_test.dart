@Tags(['integration'])
library;

import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:register_help_app/core/database/app_database.dart';
import 'package:register_help_app/core/error/failure.dart';
import 'package:register_help_app/features/records/data/datasources/records_local_datasource.dart';
import 'package:register_help_app/features/records/domain/entities/record_sections.dart';
import 'package:register_help_app/features/sync/data/datasources/sync_local_datasource.dart';
import 'package:register_help_app/features/sync/data/datasources/sync_remote_datasource.dart';
import 'package:register_help_app/features/sync/data/repositories/sync_repository_impl.dart';
import 'package:uuid/uuid.dart';

import '../support/fixtures.dart';

/// Prueba contra el backend REAL (docker compose up). Ejecutar:
///   flutter test test/integration --tags integration
/// Variables: API_URL (por defecto http://localhost:3000), API_KEY.
const apiUrl = String.fromEnvironment(
  'API_URL',
  defaultValue: 'http://localhost:3000',
);
const apiKey = String.fromEnvironment(
  'API_KEY',
  defaultValue: 'dev-api-key-change-me-0123456789',
);

Dio client(String device, {String key = apiKey}) => Dio(
  BaseOptions(
    baseUrl: apiUrl,
    headers: {'x-api-key': key, 'x-device-id': device},
    validateStatus: (_) => true,
  ),
);

void main() {
  late AppDatabase db;
  late String device;
  late RecordsLocalDataSource records;
  late SyncRepositoryImpl repo;

  SyncRepositoryImpl buildRepo(Dio dio) =>
      SyncRepositoryImpl(SyncLocalDataSource(db), SyncRemoteDataSource(dio));

  setUp(() {
    device = const Uuid().v4();
    db = AppDatabase(NativeDatabase.memory());
    records = RecordsLocalDataSource(db);
    repo = buildRepo(
      Dio(
        BaseOptions(
          baseUrl: apiUrl,
          headers: {'x-api-key': apiKey, 'x-device-id': device},
        ),
      ),
    );
  });
  tearDown(() => db.close());

  /// Guarda un registro localmente con el UUID de dispositivo de esta prueba (el servidor lo exige).
  Future<void> saveOne(int n) => records.save(
    buildRecord(
      n: n,
      docNum: '1710034065',
      deviceId: device,
      id: const Uuid().v4(),
    ),
  );

  test('API key incorrecta: 401 y los registros siguen pendientes', () async {
    await saveOne(1);
    final bad = buildRepo(
      Dio(
        BaseOptions(
          baseUrl: apiUrl,
          headers: {'x-api-key': 'mala', 'x-device-id': device},
        ),
      ),
    );
    final result = await bad.sync();
    expect(result.getLeft().toNullable(), isA<UnauthorizedFailure>());
    final rows = await db.select(db.localRecords).get();
    expect(rows.single.syncStatus, 'pending');
  });

  test(
    'el servidor acepta un registro SIN ayuda con lugar de entrega distinto',
    () async {
      await records.save(
        buildRecord(
          n: 3,
          docNum: '1710034065',
          deviceId: device,
          id: const Uuid().v4(),
          ayuda: const AidGiven(organizacion: '', tipos: ['ninguna']),
          entrega: const DeliveryPlace(
            misma: false,
            lat: -1.06,
            lng: -80.46,
            referencia: 'Casa de la hermana',
          ),
        ),
      );
      final r = (await repo.sync()).getRight().toNullable()!;
      final errors = [
        for (final row in await db.select(db.localRecords).get()) row.lastError,
      ];
      expect((r.uploaded, r.rejected), (1, 0), reason: 'Errores: $errors');
    },
  );

  test('sincroniza de verdad, es idempotente y el borrado llega al servidor', () async {
    await saveOne(1);
    await saveOne(2);
    final first = (await repo.sync()).getRight().toNullable()!;
    final errors = [
      for (final r in await db.select(db.localRecords).get()) r.lastError,
    ];
    expect(
      first.uploaded,
      2,
      reason:
          'el servidor debe aceptar el JSON que genera la app. Errores: $errors',
    );
    expect(first.rejected, 0);

    // Reenviar lo mismo (simula respuesta perdida): duplicate, nada nuevo.
    await db.customStatement(
      "UPDATE local_records SET sync_status = 'pending'",
    );
    final again = (await repo.sync()).getRight().toNullable()!;
    expect((again.uploaded, again.alreadyOnServer), (0, 2));

    // Restauracion desde el servidor muestra los 2.
    final dio = client(device);
    final list = await dio.get<Map<String, dynamic>>('/sync/records');
    expect((list.data!['items'] as List).length, 2);

    // Eliminar uno ya sincronizado y sincronizar: desaparece del servidor.
    final id = (await db.select(db.localRecords).get()).first.id;
    await records.delete(id);
    final del = (await repo.sync()).getRight().toNullable()!;
    expect(del.deleted, 1);
    final after = await dio.get<Map<String, dynamic>>('/sync/records');
    expect((after.data!['items'] as List).length, 1);
  });
}
