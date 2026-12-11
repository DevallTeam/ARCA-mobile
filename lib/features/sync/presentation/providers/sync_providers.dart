import 'package:register_help_app/core/error/failure.dart';
import 'package:register_help_app/core/providers/core_providers.dart';
import 'package:register_help_app/core/usecase/usecase.dart';
import 'package:register_help_app/features/sync/data/datasources/sync_local_datasource.dart';
import 'package:register_help_app/features/sync/data/datasources/sync_remote_datasource.dart';
import 'package:register_help_app/features/sync/data/repositories/sync_repository_impl.dart';
import 'package:register_help_app/features/sync/domain/entities/sync_report.dart';
import 'package:register_help_app/features/sync/domain/repositories/sync_repository.dart';
import 'package:register_help_app/features/sync/domain/usecases/sync_now_use_case.dart';
import 'package:register_help_app/features/sync/presentation/providers/sync_state.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'sync_providers.g.dart';

@Riverpod(keepAlive: true)
SyncRepository syncRepository(Ref ref) => SyncRepositoryImpl(
  SyncLocalDataSource(ref.watch(appDatabaseProvider)),
  SyncRemoteDataSource(ref.watch(dioProvider)),
);

@Riverpod(keepAlive: true)
SyncNowUseCase syncNowUseCase(Ref ref) =>
    SyncNowUseCase(ref.watch(syncRepositoryProvider));

/// Estado de la sincronizacion para la UI. `sync()` es manual; el coordinador la dispara sola.
@Riverpod(keepAlive: true)
class SyncController extends _$SyncController {
  @override
  SyncState build() => const SyncState();

  /// Devuelve el resultado para que la pantalla muestre un mensaje (solo en sincronizacion manual).
  Future<SyncState> sync() async {
    if (state.running) return state;
    state = state.copyWith(running: true, clearFailure: true);
    final result = await ref.read(syncNowUseCaseProvider)(const NoParams());
    state = result.fold(
      (Failure f) => state.copyWith(running: false, failure: f),
      (SyncReport r) => state.copyWith(
        running: false,
        report: r,
        lastSyncAt: DateTime.now(),
        clearFailure: true,
      ),
    );
    return state;
  }
}
