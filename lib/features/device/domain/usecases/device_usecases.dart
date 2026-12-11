import 'package:fpdart/fpdart.dart';
import 'package:register_help_app/core/error/failure.dart';
import 'package:register_help_app/core/usecase/usecase.dart';
import 'package:register_help_app/features/device/domain/entities/device_profile.dart';
import 'package:register_help_app/features/device/domain/repositories/device_repository.dart';

class SaveRegistradorUseCase implements UseCase<DeviceProfile, String> {
  const SaveRegistradorUseCase(this._repo);
  final DeviceRepository _repo;

  @override
  Future<Either<Failure, DeviceProfile>> call(String params) =>
      _repo.saveRegistrador(params.trim());
}

class CompleteOnboardingUseCase implements UseCase<DeviceProfile, NoParams> {
  const CompleteOnboardingUseCase(this._repo);
  final DeviceRepository _repo;

  @override
  Future<Either<Failure, DeviceProfile>> call(NoParams params) =>
      _repo.completeOnboarding();
}
