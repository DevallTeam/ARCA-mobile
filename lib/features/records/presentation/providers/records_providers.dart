import 'package:register_help_app/core/providers/core_providers.dart';
import 'package:register_help_app/features/records/data/datasources/records_excel_exporter.dart';
import 'package:register_help_app/features/records/data/datasources/records_local_datasource.dart';
import 'package:register_help_app/features/records/data/repositories/draft_repository_impl.dart';
import 'package:register_help_app/features/records/data/repositories/records_repository_impl.dart';
import 'package:register_help_app/features/records/domain/entities/aid_record.dart';
import 'package:register_help_app/features/records/domain/entities/record_filters.dart';
import 'package:register_help_app/features/records/domain/entities/record_summary.dart';
import 'package:register_help_app/features/records/domain/repositories/records_repository.dart';
import 'package:register_help_app/features/records/domain/usecases/capture_location_use_case.dart';
import 'package:register_help_app/features/records/domain/usecases/draft_usecases.dart';
import 'package:register_help_app/features/records/domain/usecases/record_usecases.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'records_providers.g.dart';

@Riverpod(keepAlive: true)
RecordsRepository recordsRepository(Ref ref) => RecordsRepositoryImpl(
  RecordsLocalDataSource(ref.watch(appDatabaseProvider)),
  const RecordsExcelExporter(),
);

@riverpod
SaveRecordUseCase saveRecordUseCase(Ref ref) =>
    SaveRecordUseCase(ref.watch(recordsRepositoryProvider));

@riverpod
DeleteRecordUseCase deleteRecordUseCase(Ref ref) =>
    DeleteRecordUseCase(ref.watch(recordsRepositoryProvider));

@riverpod
GetRecordUseCase getRecordUseCase(Ref ref) =>
    GetRecordUseCase(ref.watch(recordsRepositoryProvider));

@riverpod
ExportRecordsUseCase exportRecordsUseCase(Ref ref) =>
    ExportRecordsUseCase(ref.watch(recordsRepositoryProvider));

@riverpod
CountDocUsesUseCase countDocUsesUseCase(Ref ref) =>
    CountDocUsesUseCase(ref.watch(recordsRepositoryProvider));

@riverpod
Stream<int> pendingCount(Ref ref) =>
    WatchPendingCountUseCase(ref.watch(recordsRepositoryProvider))();

@riverpod
Stream<List<RecordSummary>> recordList(
  Ref ref,
  RecordTab tab,
  RecordFilters filters,
) => WatchRecordsUseCase(ref.watch(recordsRepositoryProvider))(tab, filters);

@riverpod
Future<AidRecord?> recordDetail(Ref ref, String id) async {
  final result = await ref.watch(getRecordUseCaseProvider)(id);
  return result.fold((f) => throw f, (r) => r);
}

@riverpod
Future<RecordSummary?> recordSummary(Ref ref, String id) =>
    ref.watch(recordsRepositoryProvider).summary(id);

/// Filtros de la pantalla "Mis registros" (compartidos por ambas pestañas).
@riverpod
class RecordFiltersController extends _$RecordFiltersController {
  @override
  RecordFilters build() => const RecordFilters();

  void update(RecordFilters Function(RecordFilters) change) =>
      state = change(state);
  void clear() => state = RecordFilters(query: state.query);
}

@Riverpod(keepAlive: true)
DraftUseCases draftUseCases(Ref ref) =>
    DraftUseCases(DraftRepositoryImpl(ref.watch(appDatabaseProvider)));

@riverpod
CaptureLocationUseCase captureLocationUseCase(Ref ref) =>
    CaptureLocationUseCase(ref.watch(locationServiceProvider));

/// Nombre de quien registra. El feature `device` lo guarda; `app/` lo conecta (sobrescribe este provider).
@Riverpod(keepAlive: true)
String registradorName(Ref ref) => '';
