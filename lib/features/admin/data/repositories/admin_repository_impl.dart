import 'package:fpdart/fpdart.dart';
import 'package:register_help_app/core/error/failure.dart';
import 'package:register_help_app/core/error/failure_mapper.dart';
import 'package:register_help_app/core/storage/secure_store.dart';
import 'package:register_help_app/features/admin/data/datasources/admin_remote_datasource.dart';
import 'package:register_help_app/features/admin/data/models/admin_parsers.dart';
import 'package:register_help_app/features/admin/domain/entities/admin_detail.dart';
import 'package:register_help_app/features/admin/domain/entities/admin_filters.dart';
import 'package:register_help_app/features/admin/domain/entities/admin_models.dart';
import 'package:register_help_app/features/admin/domain/repositories/admin_repository.dart';

class AdminRepositoryImpl implements AdminRepository {
  const AdminRepositoryImpl(this._remote, this._store);

  final AdminRemoteDataSource _remote;
  final SecureStore _store;

  Future<Either<Failure, T>> _guard<T>(Future<T> Function() run) async {
    try {
      return right(await run());
    } catch (e) {
      return left(mapToFailure(e));
    }
  }

  @override
  Future<Either<Failure, String>> login(String email, String password) async {
    try {
      final session = await _remote.login(email.trim(), password);
      await _store.write(SecureStore.adminTokenKey, session.token);
      return right(session.email);
    } catch (e) {
      final f = mapToFailure(e);
      // En el login un 401 significa credenciales incorrectas (la API key mala tambien: se distingue en el mensaje).
      return left(
        f is UnauthorizedFailure
            ? const UnauthorizedFailure('Correo o contraseña incorrectos')
            : f,
      );
    }
  }

  @override
  Future<void> logout() => _store.delete(SecureStore.adminTokenKey);

  @override
  Future<Either<Failure, AdminStats>> stats(AdminFilters f) =>
      _guard(() async => AdminParsers.stats(await _remote.stats(f)));

  @override
  Future<Either<Failure, Paged<AdminRecordRow>>> records(
    AdminFilters f,
    int page,
    int pageSize,
  ) => _guard(
    () async => AdminParsers.paged(
      await _remote.records(f, page, pageSize),
      AdminParsers.row,
    ),
  );

  @override
  Future<Either<Failure, AdminRecordDetail>> record(String id) =>
      _guard(() async => AdminParsers.detail(await _remote.record(id)));

  @override
  Future<Either<Failure, Paged<DuplicateRow>>> duplicates(
    AdminFilters f,
    int page,
    int pageSize, {
    bool soloAyuda = false,
  }) => _guard(
    () async => AdminParsers.paged(
      await _remote.duplicates(f, page, pageSize, soloAyuda: soloAyuda),
      AdminParsers.duplicate,
    ),
  );

  @override
  Future<Either<Failure, List<HistoryItem>>> history(
    String docTipo,
    String docNum,
  ) => _guard(
    () async => [
      for (final j in await _remote.history(docTipo, docNum))
        AdminParsers.history(j),
    ],
  );

  @override
  Future<Either<Failure, String>> exportExcel(AdminFilters f) =>
      _guard(() => _remote.exportExcel(f));
}
