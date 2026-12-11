import 'package:fpdart/fpdart.dart';
import 'package:register_help_app/core/error/failure.dart';
import 'package:register_help_app/core/usecase/usecase.dart';
import 'package:register_help_app/features/sync/domain/entities/sync_report.dart';
import 'package:register_help_app/features/sync/domain/repositories/sync_repository.dart';

class SyncNowUseCase implements UseCase<SyncReport, NoParams> {
  const SyncNowUseCase(this._repo);
  final SyncRepository _repo;

  @override
  Future<Either<Failure, SyncReport>> call(NoParams params) => _repo.sync();
}
