// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(syncRepository)
final syncRepositoryProvider = SyncRepositoryProvider._();

final class SyncRepositoryProvider
    extends $FunctionalProvider<SyncRepository, SyncRepository, SyncRepository>
    with $Provider<SyncRepository> {
  SyncRepositoryProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'syncRepositoryProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$syncRepositoryHash();

  @$internal
  @override
  $ProviderElement<SyncRepository> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SyncRepository create(Ref ref) {
    return syncRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SyncRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SyncRepository>(value),
    );
  }
}

String _$syncRepositoryHash() => r'362fbecb624ac21222403e49619b646c08eee22f';

@ProviderFor(syncNowUseCase)
final syncNowUseCaseProvider = SyncNowUseCaseProvider._();

final class SyncNowUseCaseProvider
    extends $FunctionalProvider<SyncNowUseCase, SyncNowUseCase, SyncNowUseCase>
    with $Provider<SyncNowUseCase> {
  SyncNowUseCaseProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'syncNowUseCaseProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$syncNowUseCaseHash();

  @$internal
  @override
  $ProviderElement<SyncNowUseCase> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  SyncNowUseCase create(Ref ref) {
    return syncNowUseCase(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SyncNowUseCase value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SyncNowUseCase>(value),
    );
  }
}

String _$syncNowUseCaseHash() => r'aa8a7104b0c391d56c61bb0ac89763b09d7767fb';

/// Estado de la sincronizacion para la UI. `sync()` es manual; el coordinador la dispara sola.

@ProviderFor(SyncController)
final syncControllerProvider = SyncControllerProvider._();

/// Estado de la sincronizacion para la UI. `sync()` es manual; el coordinador la dispara sola.
final class SyncControllerProvider
    extends $NotifierProvider<SyncController, SyncState> {
  /// Estado de la sincronizacion para la UI. `sync()` es manual; el coordinador la dispara sola.
  SyncControllerProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'syncControllerProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$syncControllerHash();

  @$internal
  @override
  SyncController create() => SyncController();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(SyncState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<SyncState>(value),
    );
  }
}

String _$syncControllerHash() => r'71c93d9c772773293d852585e68a603416e50126';

/// Estado de la sincronizacion para la UI. `sync()` es manual; el coordinador la dispara sola.

abstract class _$SyncController extends $Notifier<SyncState> {
  SyncState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<SyncState, SyncState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<SyncState, SyncState>,
              SyncState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
