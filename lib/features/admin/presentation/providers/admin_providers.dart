import 'package:fpdart/fpdart.dart';
import 'package:register_help_app/core/error/failure.dart';
import 'package:register_help_app/core/providers/core_providers.dart';
import 'package:register_help_app/features/admin/data/datasources/admin_remote_datasource.dart';
import 'package:register_help_app/features/admin/data/repositories/admin_repository_impl.dart';
import 'package:register_help_app/features/admin/domain/entities/admin_detail.dart';
import 'package:register_help_app/features/admin/domain/entities/admin_filters.dart';
import 'package:register_help_app/features/admin/domain/entities/admin_models.dart';
import 'package:register_help_app/features/admin/domain/usecases/admin_usecases.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'admin_providers.g.dart';

@Riverpod(keepAlive: true)
AdminUseCases adminUseCases(Ref ref) => AdminUseCases(
  AdminRepositoryImpl(
    AdminRemoteDataSource(ref.watch(dioProvider)),
    ref.watch(secureStoreProvider),
  ),
);

/// Token inicial (leido en `bootstrap()`); el router lo usa para decidir si pide iniciar sesion.
@Riverpod(keepAlive: true)
String? initialAdminToken(Ref ref) => null;

@Riverpod(keepAlive: true)
class AdminSession extends _$AdminSession {
  @override
  bool build() => ref.watch(initialAdminTokenProvider) != null;

  void signedIn() => state = true;

  Future<void> signOut() async {
    await ref.read(adminUseCasesProvider).logout();
    state = false;
  }
}

/// Filtros compartidos por Resumen, Registros y Repetidos.
@Riverpod(keepAlive: true)
class AdminFiltersController extends _$AdminFiltersController {
  @override
  AdminFilters build() => const AdminFilters();

  void update(AdminFilters Function(AdminFilters) change) =>
      state = change(state);
  void clear() => state = AdminFilters(q: state.q);
}

/// Entrega el valor o lanza el `Failure` para que `AsyncValue.error` lo muestre.
Future<T> _unwrap<T>(Future<Either<Failure, T>> Function() run) async =>
    (await run()).fold((f) => throw f, (v) => v);

@riverpod
Future<AdminStats> adminStats(Ref ref, AdminFilters filters) =>
    _unwrap(() => ref.read(adminUseCasesProvider).stats(filters));

@riverpod
Future<Paged<AdminRecordRow>> adminRecords(
  Ref ref,
  AdminFilters filters,
  int page,
) => _unwrap(() => ref.read(adminUseCasesProvider).records(filters, page, 20));

@riverpod
Future<AdminRecordDetail> adminRecord(Ref ref, String id) =>
    _unwrap(() => ref.read(adminUseCasesProvider).record(id));

@riverpod
Future<Paged<DuplicateRow>> adminDuplicates(
  Ref ref,
  AdminFilters filters,
  int page,
  bool soloAyuda,
) => _unwrap(
  () => ref
      .read(adminUseCasesProvider)
      .duplicates(filters, page, 20, soloAyuda: soloAyuda),
);

@riverpod
Future<List<HistoryItem>> adminHistory(
  Ref ref,
  String docTipo,
  String docNum,
) => _unwrap(() => ref.read(adminUseCasesProvider).history(docTipo, docNum));
