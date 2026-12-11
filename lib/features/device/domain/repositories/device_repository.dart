import 'package:fpdart/fpdart.dart';
import 'package:register_help_app/core/error/failure.dart';
import 'package:register_help_app/features/device/domain/entities/device_profile.dart';

abstract interface class DeviceRepository {
  Future<DeviceProfile> load();
  Future<Either<Failure, DeviceProfile>> saveRegistrador(String name);
  Future<Either<Failure, DeviceProfile>> completeOnboarding();
}
