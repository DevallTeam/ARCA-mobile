import 'package:package_info_plus/package_info_plus.dart';
import 'package:register_help_app/core/providers/core_providers.dart';
import 'package:register_help_app/core/usecase/usecase.dart';
import 'package:register_help_app/features/device/data/datasources/device_local_datasource.dart';
import 'package:register_help_app/features/device/data/repositories/device_repository_impl.dart';
import 'package:register_help_app/features/device/domain/entities/device_profile.dart';
import 'package:register_help_app/features/device/domain/repositories/device_repository.dart';
import 'package:register_help_app/features/device/domain/usecases/device_usecases.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'device_providers.g.dart';

@Riverpod(keepAlive: true)
DeviceRepository deviceRepository(Ref ref) =>
    DeviceRepositoryImpl(DeviceLocalDataSource(ref.watch(appDatabaseProvider)));

@riverpod
SaveRegistradorUseCase saveRegistradorUseCase(Ref ref) =>
    SaveRegistradorUseCase(ref.watch(deviceRepositoryProvider));

@riverpod
CompleteOnboardingUseCase completeOnboardingUseCase(Ref ref) =>
    CompleteOnboardingUseCase(ref.watch(deviceRepositoryProvider));

/// Perfil inicial leido en `bootstrap()` para que el router decida sin parpadeos.
@Riverpod(keepAlive: true)
DeviceProfile initialDeviceProfile(Ref ref) =>
    throw UnimplementedError('Sobrescribir en bootstrap');

@Riverpod(keepAlive: true)
class DeviceProfileController extends _$DeviceProfileController {
  @override
  DeviceProfile build() => ref.watch(initialDeviceProfileProvider);

  void _set(DeviceProfile p) => state = p;

  Future<bool> saveName(String name) async {
    final r = await ref.read(saveRegistradorUseCaseProvider)(name);
    return r.fold((_) => false, (p) {
      _set(p);
      return true;
    });
  }

  Future<void> completeOnboarding() async {
    final r = await ref.read(completeOnboardingUseCaseProvider)(
      const NoParams(),
    );
    r.fold((_) {}, _set);
  }
}

@riverpod
Future<String> appVersion(Ref ref) async =>
    (await PackageInfo.fromPlatform()).version;
