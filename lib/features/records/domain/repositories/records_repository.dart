import 'package:fpdart/fpdart.dart';
import 'package:register_help_app/core/error/failure.dart';
import 'package:register_help_app/features/records/domain/entities/aid_record.dart';
import 'package:register_help_app/features/records/domain/entities/record_filters.dart';
import 'package:register_help_app/features/records/domain/entities/record_summary.dart';

abstract interface class RecordsRepository {
  Future<Either<Failure, Unit>> save(AidRecord record);

  /// Elimina localmente; si ya estaba sincronizado queda encolado para borrarse en el servidor.
  Future<Either<Failure, Unit>> delete(String id);

  Stream<List<RecordSummary>> watch(RecordTab tab, RecordFilters filters);

  Future<Either<Failure, AidRecord?>> find(String id);

  Future<RecordSummary?> summary(String id);

  /// Cuantos registros locales vigentes incluyen este documento.
  Future<int> countByDoc(String docNum);

  /// Genera un Excel con los registros que cumplen los filtros y devuelve su ruta.
  Future<Either<Failure, String>> exportExcel(
    RecordTab? tab,
    RecordFilters filters,
  );

  Stream<int> watchPendingCount();
}
