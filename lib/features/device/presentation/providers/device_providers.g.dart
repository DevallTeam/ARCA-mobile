// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'device_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(deviceRepository)
final deviceRepositoryProvider = DeviceRepositoryProvider._();

final class DeviceRepositoryProvider
    extends
        $FunctionalProvider<
          DeviceRepository,
          DeviceRepository,
          DeviceRepository
        >
    with $Provider<DeviceRepository> {
  DeviceRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deviceRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deviceRepositoryHash();

  @$internal
  @override
  $ProviderElement<DeviceRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DeviceRepository create(Ref ref) {
    return deviceRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeviceRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeviceRepository>(value),
    );
  }
}

String _$deviceRepositoryHash() => r'81c5f7ee61b3c42115d3042ff7354dc187f6b06a';

@ProviderFor(saveRegistradorUseCase)
final saveRegistradorUseCaseProvider = SaveRegistradorUseCaseProvider._();

final class SaveRegistradorUseCaseProvider
    extends
        $FunctionalProvider<
          SaveRegistradorUseCase,
          SaveRegistradorUseCase,
          SaveRegistradorUseCase
        >
    with $Provider<SaveRegistradorUseCase> {
  SaveRegistradorUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'saveRegistradorUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$saveRegistradorUseCaseHash();

  @$internal
  @override
  $ProviderElement<SaveRegistradorUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  SaveRegistradorUseCase create(Ref ref) {
    return saveRegistradorUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SaveRegistradorUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SaveRegistradorUseCase>(value),
    );
  }
}

String _$saveRegistradorUseCaseHash() =>
    r'c3de9b2249e8da794a41728156fbe8a18451ae26';

@ProviderFor(completeOnboardingUseCase)
final completeOnboardingUseCaseProvider = CompleteOnboardingUseCaseProvider._();

final class CompleteOnboardingUseCaseProvider
    extends
        $FunctionalProvider<
          CompleteOnboardingUseCase,
          CompleteOnboardingUseCase,
          CompleteOnboardingUseCase
        >
    with $Provider<CompleteOnboardingUseCase> {
  CompleteOnboardingUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'completeOnboardingUseCaseProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$completeOnboardingUseCaseHash();

  @$internal
  @override
  $ProviderElement<CompleteOnboardingUseCase> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  CompleteOnboardingUseCase create(Ref ref) {
    return completeOnboardingUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CompleteOnboardingUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CompleteOnboardingUseCase>(value),
    );
  }
}

String _$completeOnboardingUseCaseHash() =>
    r'bac1b2638a1dfc781e0ff06470ea2b76e87ddc3e';

/// Perfil inicial leido en `bootstrap()` para que el router decida sin parpadeos.

@ProviderFor(initialDeviceProfile)
final initialDeviceProfileProvider = InitialDeviceProfileProvider._();

/// Perfil inicial leido en `bootstrap()` para que el router decida sin parpadeos.

final class InitialDeviceProfileProvider
    extends $FunctionalProvider<DeviceProfile, DeviceProfile, DeviceProfile>
    with $Provider<DeviceProfile> {
  /// Perfil inicial leido en `bootstrap()` para que el router decida sin parpadeos.
  InitialDeviceProfileProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'initialDeviceProfileProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$initialDeviceProfileHash();

  @$internal
  @override
  $ProviderElement<DeviceProfile> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  DeviceProfile create(Ref ref) {
    return initialDeviceProfile(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeviceProfile value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeviceProfile>(value),
    );
  }
}

String _$initialDeviceProfileHash() =>
    r'acb62558a440ab5726dced2a1bc21ae6324edbd6';

@ProviderFor(DeviceProfileController)
final deviceProfileControllerProvider = DeviceProfileControllerProvider._();

final class DeviceProfileControllerProvider
    extends $NotifierProvider<DeviceProfileController, DeviceProfile> {
  DeviceProfileControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deviceProfileControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deviceProfileControllerHash();

  @$internal
  @override
  DeviceProfileController create() => DeviceProfileController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(DeviceProfile value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<DeviceProfile>(value),
    );
  }
}

String _$deviceProfileControllerHash() =>
    r'207cf14c01369b0813c45759d5290dcec3137610';

abstract class _$DeviceProfileController extends $Notifier<DeviceProfile> {
  DeviceProfile build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<DeviceProfile, DeviceProfile>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<DeviceProfile, DeviceProfile>,
              DeviceProfile,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}

@ProviderFor(appVersion)
final appVersionProvider = AppVersionProvider._();

final class AppVersionProvider
    extends $FunctionalProvider<AsyncValue<String>, String, FutureOr<String>>
    with $FutureModifier<String>, $FutureProvider<String> {
  AppVersionProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'appVersionProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$appVersionHash();

  @$internal
  @override
  $FutureProviderElement<String> $createElement($ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<String> create(Ref ref) {
    return appVersion(ref);
  }
}

String _$appVersionHash() => r'ba3c22ffcbb681a34abb9097ad16cde90c9e2247';
