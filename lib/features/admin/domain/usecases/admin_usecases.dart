import 'package:fpdart/fpdart.dart';
import 'package:register_help_app/core/error/failure.dart';
import 'package:register_help_app/features/admin/domain/entities/admin_detail.dart';
import 'package:register_help_app/features/admin/domain/entities/admin_filters.dart';
import 'package:register_help_app/features/admin/domain/entities/admin_models.dart';
import 'package:register_help_app/features/admin/domain/repositories/admin_repository.dart';

/// Casos de uso del panel (todos de lectura, mas inicio/cierre de sesion).
class AdminUseCases {
  const AdminUseCases(this._repo);
  final AdminRepository _repo;

  Future<Either<Failure, String>> login(String email, String password) =>
      _repo.login(email, password);
  Future<void> logout() => _repo.logout();
  Future<Either<Failure, AdminStats>> stats(AdminFilters f) => _repo.stats(f);
  Future<Either<Failure, Paged<AdminRecordRow>>> records(
    AdminFilters f,
    int page,
    int size,
  ) => _repo.records(f, page, size);
  Future<Either<Failure, AdminRecordDetail>> record(String id) =>
      _repo.record(id);
  Future<Either<Failure, Paged<DuplicateRow>>> duplicates(
    AdminFilters f,
    int page,
    int size, {
    bool soloAyuda = false,
  }) => _repo.duplicates(f, page, size, soloAyuda: soloAyuda);
  Future<Either<Failure, List<HistoryItem>>> history(String tipo, String num) =>
      _repo.history(tipo, num);
  Future<Either<Failure, String>> exportExcel(AdminFilters f) =>
      _repo.exportExcel(f);
}
