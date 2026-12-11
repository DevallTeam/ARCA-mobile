import 'package:flutter/foundation.dart';
import 'package:register_help_app/core/config/app_env.dart';
import 'package:dio/dio.dart';
import 'package:fpdart/fpdart.dart';
import 'package:register_help_app/core/error/failure.dart';
import 'package:register_help_app/core/error/failure_mapper.dart';
import 'package:register_help_app/features/sync/data/datasources/sync_local_datasource.dart';
import 'package:register_help_app/features/sync/data/datasources/sync_remote_datasource.dart';
import 'package:register_help_app/features/sync/domain/entities/sync_report.dart';
import 'package:register_help_app/features/sync/domain/repositories/sync_repository.dart';

class SyncRepositoryImpl implements SyncRepository {
  SyncRepositoryImpl(
    this._local,
    this._remote, {
    this.batchSize = 50,
    this.maxAttempts = 5,
  });

  final SyncLocalDataSource _local;
  final SyncRemoteDataSource _remote;
  final int batchSize;
  final int maxAttempts;

  Future<Either<Failure, SyncReport>>? _inFlight;

  @override
  Future<Either<Failure, SyncReport>> sync() {
    final running = _inFlight;
    if (running != null) return running;
    final run = _run().whenComplete(() => _inFlight = null);
    return _inFlight = run;
  }

  Future<Either<Failure, SyncReport>> _run() async {
    var report = const SyncReport();
    debugPrint('[SYNC] inicio (base=${AppEnv.baseUrl})');
    try {
      await _remote.ping();
      debugPrint('[SYNC] ping OK');
      report = await _flushDeletes(report);
      report = await _uploadAll(report);
      report = await _flushDeletes(report);
      return right(report.copyWith(pendingLeft: await _local.pendingCount()));
    } catch (e) {
      debugPrint('[SYNC] fallo: $e');
      return left(mapToFailure(e));
    }
  }

  Future<SyncReport> _uploadAll(SyncReport start) async {
    var report = start;
    while (true) {
      final batch = await _local.nextPending(batchSize);
      if (batch.isEmpty) return report;
      final ids = [for (final r in batch) r.id];
      await _local.markSyncing(ids);
      try {
        report = await _applyResults(
          report,
          batch,
          await _remote.upload([for (final r in batch) r.payload]),
        );
      } on DioException catch (e) {
        final failure = mapToFailure(e);
        if (failure is NetworkFailure || failure is UnauthorizedFailure) {
          await _local.revertToPending(ids, failure.message);
          rethrow;
        }
        // Error del servidor en el lote: se prueba de a uno para aislar el registro problematico.
        report = await _uploadOneByOne(report, batch, failure.message);
      } catch (e) {
        await _local.revertToPending(ids, 'Error inesperado');
        rethrow;
      }
      // Sin progreso (todo volvio a la cola): se corta para no entrar en bucle.
      if (await _stuck(ids)) return report;
    }
  }

  Future<bool> _stuck(List<String> ids) async {
    final remaining = await _local.nextPending(batchSize);
    return remaining.any((r) => ids.contains(r.id));
  }

  Future<SyncReport> _uploadOneByOne(
    SyncReport start,
    List<PendingRow> batch,
    String batchError,
  ) async {
    var report = start;
    for (final row in batch) {
      try {
        report = await _applyResults(report, [
          row,
        ], await _remote.upload([row.payload]));
      } on DioException catch (e) {
        final failure = mapToFailure(e);
        if (failure is NetworkFailure || failure is UnauthorizedFailure) {
          await _local.revertToPending([row.id], failure.message);
          rethrow;
        }
        if (row.attempts + 1 >= maxAttempts) {
          await _local.markRejected(
            row.id,
            'El servidor no pudo procesarlo: ${failure.message}',
          );
          report = report.copyWith(rejected: report.rejected + 1);
        } else {
          await _local.revertToPending([row.id], failure.message);
        }
      }
    }
    return report;
  }

  Future<SyncReport> _applyResults(
    SyncReport start,
    List<PendingRow> batch,
    List<UploadResult> results,
  ) async {
    var report = start;
    final byId = {
      for (final r in results)
        if (r.id != null) r.id!: r,
    };
    for (final row in batch) {
      final result = byId[row.id];
      if (result == null) {
        await _local.revertToPending([
          row.id,
        ], 'El servidor no confirmó este registro');
        continue;
      }
      switch (result.status) {
        case UploadStatus.created:
          await _local.markSynced(row.id);
          report = report.copyWith(uploaded: report.uploaded + 1);
        case UploadStatus.duplicate:
          await _local.markSynced(row.id);
          report = report.copyWith(alreadyOnServer: report.alreadyOnServer + 1);
        case UploadStatus.rejected:
          await _local.markRejected(
            row.id,
            result.errors.isEmpty
                ? 'Rechazado por el servidor'
                : result.errors.join('\n'),
          );
          report = report.copyWith(rejected: report.rejected + 1);
      }
    }
    return report;
  }

  Future<SyncReport> _flushDeletes(SyncReport start) async {
    var report = start;
    for (final id in await _local.pendingDeleteIds()) {
      try {
        await _remote.delete(id);
      } on DioException catch (e) {
        final failure = mapToFailure(e);
        if (failure is NetworkFailure || failure is UnauthorizedFailure) {
          rethrow;
        }
        continue; // un borrado que falla en el servidor no debe bloquear las subidas; se reintenta luego
      }
      await _local.remove(id);
      report = report.copyWith(deleted: report.deleted + 1);
    }
    return report;
  }
}
