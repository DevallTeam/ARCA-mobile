import 'package:fpdart/fpdart.dart';
import 'package:register_help_app/core/error/failure.dart';
import 'package:register_help_app/features/records/data/datasources/records_excel_exporter.dart';
import 'package:register_help_app/features/records/data/datasources/records_local_datasource.dart';
import 'package:register_help_app/features/records/domain/entities/aid_record.dart';
import 'package:register_help_app/features/records/domain/entities/record_filters.dart';
import 'package:register_help_app/features/records/domain/entities/record_summary.dart';
import 'package:register_help_app/features/records/domain/repositories/records_repository.dart';

class RecordsRepositoryImpl implements RecordsRepository {
  const RecordsRepositoryImpl(this._local, this._exporter);

  final RecordsLocalDataSource _local;
  final RecordsExcelExporter _exporter;

  Future<Either<Failure, T>> _guard<T>(
    Future<T> Function() run,
    String message,
  ) async {
    try {
      return right(await run());
    } on Failure catch (f) {
      return left(f);
    } catch (_) {
      return left(StorageFailure(message));
    }
  }

  @override
  Future<Either<Failure, Unit>> save(AidRecord record) => _guard(() async {
    await _local.save(record);
    return unit;
  }, 'No se pudo guardar el registro en el teléfono');

  @override
  Future<Either<Failure, Unit>> delete(String id) => _guard(() async {
    await _local.delete(id);
    return unit;
  }, 'No se pudo eliminar el registro');

  @override
  Stream<List<RecordSummary>> watch(RecordTab tab, RecordFilters filters) =>
      _local.watch(tab, filters);

  @override
  Future<Either<Failure, AidRecord?>> find(String id) =>
      _guard(() => _local.find(id), 'No se pudo abrir el registro');

  @override
  Future<RecordSummary?> summary(String id) => _local.summary(id);

  @override
  Future<int> countByDoc(String docNum) => _local.countByDoc(docNum);

  @override
  Stream<int> watchPendingCount() => _local.watchPendingCount();

  @override
  Future<Either<Failure, String>> exportExcel(
    RecordTab? tab,
    RecordFilters filters,
  ) => _guard(() async {
    final records = await _local.all(tab, filters);
    if (records.isEmpty) {
      throw const ValidationFailure('No hay registros para exportar');
    }
    return _exporter.export(records);
  }, 'No se pudo generar el Excel');
}
