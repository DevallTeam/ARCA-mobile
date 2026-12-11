import 'package:dio/dio.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:register_help_app/core/database/app_database.dart';
import 'package:register_help_app/core/error/failure.dart';
import 'package:register_help_app/features/records/data/datasources/records_local_datasource.dart';
import 'package:register_help_app/features/sync/data/datasources/sync_local_datasource.dart';
import 'package:register_help_app/features/sync/data/datasources/sync_remote_datasource.dart';
import 'package:register_help_app/features/sync/data/repositories/sync_repository_impl.dart';

import '../../support/fixtures.dart';

class FakeRemote implements SyncRemoteDataSource {
  int pings = 0;
  final uploads = <List<String>>[];
  final deleted = <String>[];
  Object? pingError;
  Object? Function(List<Map<String, dynamic>> batch)? uploadError;
  UploadStatus Function(String id) statusFor = (_) => UploadStatus.created;
  bool omitAll = false;
  final server = <String>{};

  @override
  Future<void> ping() async {
    pings++;
    await Future<void>.delayed(const Duration(milliseconds: 5));
    if (pingError != null) throw pingError!;
  }

  @override
  Future<List<UploadResult>> upload(List<Map<String, dynamic>> records) async {
    final error = uploadError?.call(records);
    if (error != null) throw error;
    uploads.add([for (final r in records) r['id'] as String]);
    if (omitAll) return const [];
    return [
      for (final r in records)
        () {
          final id = r['id'] as String;
          final status = server.contains(id)
              ? UploadStatus.duplicate
              : statusFor(id);
          if (status != UploadStatus.rejected) server.add(id);
          return UploadResult(
            id,
            status,
            status == UploadStatus.rejected
                ? ['context.evento: inválido']
                : const [],
          );
        }(),
    ];
  }

  @override
  Future<void> delete(String id) async {
    deleted.add(id);
    server.remove(id);
  }
}

DioException networkError() => DioException(
  requestOptions: RequestOptions(path: '/x'),
  type: DioExceptionType.connectionError,
);
DioException serverError([int code = 500]) => DioException(
  requestOptions: RequestOptions(path: '/x'),
  type: DioExceptionType.badResponse,
  response: Response(
    requestOptions: RequestOptions(path: '/x'),
    statusCode: code,
    data: {'message': 'boom'},
  ),
);

void main() {
  late AppDatabase db;
  late RecordsLocalDataSource records;
  late SyncLocalDataSource local;
  late FakeRemote remote;
  late SyncRepositoryImpl repo;

  Future<void> seed(int count) async {
    for (var i = 1; i <= count; i++) {
      await records.save(
        buildRecord(n: i, docNum: '17100340${i.toString().padLeft(2, '0')}'),
      );
    }
  }

  Future<String> statusOf(int n) async => (await (db.select(
    db.localRecords,
  )..where((t) => t.id.equals(testId(n)))).getSingle()).syncStatus;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    records = RecordsLocalDataSource(db);
    local = SyncLocalDataSource(db);
    remote = FakeRemote();
    repo = SyncRepositoryImpl(local, remote);
  });
  tearDown(() => db.close());

  test('sube lo pendiente y lo marca sincronizado', () async {
    await seed(3);
    final r = (await repo.sync()).getRight().toNullable()!;
    expect(r.uploaded, 3);
    expect(r.pendingLeft, 0);
    expect([
      for (var i = 1; i <= 3; i++) await statusOf(i),
    ], everyElement('synced'));
  });

  test('reintentar nunca duplica: el servidor responde duplicate y queda sincronizado', () async {
    await seed(1);
    remote.server.add(
      testId(1),
    ); // el envio anterior llego pero la respuesta se perdio
    final r = (await repo.sync()).getRight().toNullable()!;
    expect(r.alreadyOnServer, 1);
    expect(await statusOf(1), 'synced');
  });

  test(
    'un registro rechazado queda en error con el motivo y no frena al resto',
    () async {
      await seed(3);
      remote.statusFor = (id) =>
          id == testId(2) ? UploadStatus.rejected : UploadStatus.created;
      final r = (await repo.sync()).getRight().toNullable()!;
      expect((r.uploaded, r.rejected), (2, 1));
      expect(await statusOf(2), 'error');
      final row = await (db.select(
        db.localRecords,
      )..where((t) => t.id.equals(testId(2)))).getSingle();
      expect(row.lastError, contains('inválido'));
      expect(await statusOf(1), 'synced');
      // Un registro en error no se vuelve a enviar solo.
      remote.uploads.clear();
      await repo.sync();
      expect(remote.uploads, isEmpty);
    },
  );

  test('sin red: todo vuelve a pendiente, se cuenta el intento y no se pierde nada', () async {
    await seed(2);
    remote.uploadError = (_) => networkError();
    final result = await repo.sync();
    expect(result.getLeft().toNullable(), isA<NetworkFailure>());
    expect(await statusOf(1), 'pending');
    final row = await (db.select(
      db.localRecords,
    )..where((t) => t.id.equals(testId(1)))).getSingle();
    expect(row.attempts, 1);
    // Cuando vuelve la red se envia todo.
    remote.uploadError = null;
    expect((await repo.sync()).getRight().toNullable()!.uploaded, 2);
  });

  test('servidor caido en el ping: no toca los registros', () async {
    await seed(1);
    remote.pingError = networkError();
    expect((await repo.sync()).isLeft(), isTrue);
    expect(await statusOf(1), 'pending');
    expect(remote.uploads, isEmpty);
  });

  test('401 (API key mala) se informa como UnauthorizedFailure y deja los registros pendientes', () async {
    await seed(1);
    remote.uploadError = (_) => serverError(401);
    expect(
      (await repo.sync()).getLeft().toNullable(),
      isA<UnauthorizedFailure>(),
    );
    expect(await statusOf(1), 'pending');
  });

  test('envia en lotes de 50', () async {
    await seed(120);
    await repo.sync();
    expect(remote.uploads.map((b) => b.length), [50, 50, 20]);
  });

  test(
    'un registro que rompe al servidor se aisla: los demas se sincronizan',
    () async {
      await seed(4);
      remote.uploadError = (batch) =>
          batch.any((r) => r['id'] == testId(3)) ? serverError() : null;
      for (var i = 0; i < 5; i++) {
        await repo.sync();
      }
      expect(await statusOf(1), 'synced');
      expect(await statusOf(2), 'synced');
      expect(await statusOf(4), 'synced');
      expect(await statusOf(3), 'error'); // tras 5 intentos deja de bloquear
    },
  );

  test('si el servidor omite un registro en su respuesta queda pendiente y no hay bucle', () async {
    await seed(2);
    remote.omitAll = true;
    final r = (await repo.sync()).getRight().toNullable()!;
    expect(r.pendingLeft, 2);
    expect(remote.uploads.length, 1);
  });

  test('dos sincronizaciones simultaneas comparten una sola corrida', () async {
    await seed(2);
    final results = await Future.wait([repo.sync(), repo.sync(), repo.sync()]);
    expect(remote.pings, 1);
    expect(remote.uploads.length, 1);
    expect(results.every((r) => r.isRight()), isTrue);
  });

  test('eliminar un registro sin sincronizar lo borra al instante y nunca se envia', () async {
    await seed(2);
    await records.delete(testId(1));
    expect(await statusOf(2), 'pending');
    await repo.sync();
    expect(remote.uploads.expand((b) => b), [testId(2)]);
    expect(remote.deleted, isEmpty);
  });

  test('eliminar uno ya sincronizado: se oculta y se borra en el servidor al sincronizar', () async {
    await seed(1);
    await repo.sync();
    await records.delete(testId(1));
    expect(remote.server, contains(testId(1)));
    final r = (await repo.sync()).getRight().toNullable()!;
    expect(r.deleted, 1);
    expect(remote.deleted, [testId(1)]);
    expect(await db.select(db.localRecords).get(), isEmpty);
  });

  test('eliminar sin red: queda pendiente y se reintenta despues', () async {
    await seed(1);
    await repo.sync();
    await records.delete(testId(1));
    remote.pingError = networkError();
    expect((await repo.sync()).isLeft(), isTrue);
    expect(await db.select(db.localRecords).get(), hasLength(1));
    remote.pingError = null;
    await repo.sync();
    expect(await db.select(db.localRecords).get(), isEmpty);
  });

  test('un cierre brusco durante el envio deja filas syncing que vuelven a la cola al abrir', () async {
    await seed(1);
    await local.markSyncing([testId(1)]);
    await db.customStatement(
      "UPDATE local_records SET sync_status = 'pending' WHERE sync_status = 'syncing'",
    );
    expect((await repo.sync()).getRight().toNullable()!.uploaded, 1);
  });
}
