import 'package:fpdart/fpdart.dart';
import 'package:register_help_app/core/error/failure.dart';
import 'package:register_help_app/features/sync/domain/entities/sync_report.dart';

abstract interface class SyncRepository {
  /// Envia lo pendiente y aplica eliminaciones. Si ya hay una corrida en curso, devuelve su resultado.
  Future<Either<Failure, SyncReport>> sync();
}
