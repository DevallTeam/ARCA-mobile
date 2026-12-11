import 'package:fpdart/fpdart.dart';
import 'package:register_help_app/core/error/failure.dart';
import 'package:register_help_app/core/usecase/usecase.dart';
import 'package:register_help_app/features/records/domain/entities/aid_record.dart';
import 'package:register_help_app/features/records/domain/entities/record_filters.dart';
import 'package:register_help_app/features/records/domain/entities/record_summary.dart';
import 'package:register_help_app/features/records/domain/repositories/records_repository.dart';

class SaveRecordUseCase implements UseCase<Unit, AidRecord> {
  const SaveRecordUseCase(this._repo);
  final RecordsRepository _repo;

  @override
  Future<Either<Failure, Unit>> call(AidRecord params) => _repo.save(params);
}

class DeleteRecordUseCase implements UseCase<Unit, String> {
  const DeleteRecordUseCase(this._repo);
  final RecordsRepository _repo;

  @override
  Future<Either<Failure, Unit>> call(String params) => _repo.delete(params);
}

class GetRecordUseCase implements UseCase<AidRecord?, String> {
  const GetRecordUseCase(this._repo);
  final RecordsRepository _repo;

  @override
  Future<Either<Failure, AidRecord?>> call(String params) => _repo.find(params);
}

class ExportParams {
  const ExportParams(this.tab, this.filters);
  final RecordTab? tab;
  final RecordFilters filters;
}

class ExportRecordsUseCase implements UseCase<String, ExportParams> {
  const ExportRecordsUseCase(this._repo);
  final RecordsRepository _repo;

  @override
  Future<Either<Failure, String>> call(ExportParams params) =>
      _repo.exportExcel(params.tab, params.filters);
}

class WatchRecordsUseCase {
  const WatchRecordsUseCase(this._repo);
  final RecordsRepository _repo;

  Stream<List<RecordSummary>> call(RecordTab tab, RecordFilters filters) =>
      _repo.watch(tab, filters);
}

class WatchPendingCountUseCase {
  const WatchPendingCountUseCase(this._repo);
  final RecordsRepository _repo;

  Stream<int> call() => _repo.watchPendingCount();
}

/// Cuantas veces aparece un documento en los registros de este dispositivo (aviso de ayuda repetida).
class CountDocUsesUseCase {
  const CountDocUsesUseCase(this._repo);
  final RecordsRepository _repo;

  Future<int> call(String docNum) => _repo.countByDoc(docNum);
}
