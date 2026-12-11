import 'package:fpdart/fpdart.dart';
import 'package:register_help_app/core/error/failure.dart';
import 'package:register_help_app/features/admin/domain/entities/admin_detail.dart';
import 'package:register_help_app/features/admin/domain/entities/admin_filters.dart';
import 'package:register_help_app/features/admin/domain/entities/admin_models.dart';

abstract interface class AdminRepository {
  /// Devuelve el correo autenticado y guarda el token de forma segura.
  Future<Either<Failure, String>> login(String email, String password);
  Future<void> logout();
  Future<Either<Failure, AdminStats>> stats(AdminFilters f);
  Future<Either<Failure, Paged<AdminRecordRow>>> records(
    AdminFilters f,
    int page,
    int pageSize,
  );
  Future<Either<Failure, AdminRecordDetail>> record(String id);
  Future<Either<Failure, Paged<DuplicateRow>>> duplicates(
    AdminFilters f,
    int page,
    int pageSize, {
    bool soloAyuda = false,
  });
  Future<Either<Failure, List<HistoryItem>>> history(
    String docTipo,
    String docNum,
  );
  Future<Either<Failure, String>> exportExcel(AdminFilters f);
}
