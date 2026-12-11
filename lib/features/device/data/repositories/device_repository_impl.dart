import 'package:fpdart/fpdart.dart';
import 'package:register_help_app/core/error/failure.dart';
import 'package:register_help_app/features/device/data/datasources/device_local_datasource.dart';
import 'package:register_help_app/features/device/domain/entities/device_profile.dart';
import 'package:register_help_app/features/device/domain/repositories/device_repository.dart';

class DeviceRepositoryImpl implements DeviceRepository {
  const DeviceRepositoryImpl(this._local);
  final DeviceLocalDataSource _local;

  @override
  Future<DeviceProfile> load() async => DeviceProfile(
    registrador: await _local.registrador(),
    onboardingDone: await _local.onboardingDone(),
  );

  @override
  Future<Either<Failure, DeviceProfile>> saveRegistrador(String name) async {
    try {
      await _local.saveRegistrador(name);
      return right(await load());
    } catch (_) {
      return left(const StorageFailure());
    }
  }

  @override
  Future<Either<Failure, DeviceProfile>> completeOnboarding() async {
    try {
      await _local.setOnboardingDone();
      return right(await load());
    } catch (_) {
      return left(const StorageFailure());
    }
  }
}
