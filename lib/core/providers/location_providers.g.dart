// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'location_providers.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Estado del permiso/servicio de GPS, compartido por bienvenida, formulario y ajustes.

@ProviderFor(GpsStatus)
final gpsStatusProvider = GpsStatusProvider._();

/// Estado del permiso/servicio de GPS, compartido por bienvenida, formulario y ajustes.
final class GpsStatusProvider
    extends $AsyncNotifierProvider<GpsStatus, GpsPermission> {
  /// Estado del permiso/servicio de GPS, compartido por bienvenida, formulario y ajustes.
  GpsStatusProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'gpsStatusProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$gpsStatusHash();

  @$internal
  @override
  GpsStatus create() => GpsStatus();
}

String _$gpsStatusHash() => r'771fee63b9e8fb89f0a51ecd3a555322a1becf47';

/// Estado del permiso/servicio de GPS, compartido por bienvenida, formulario y ajustes.

abstract class _$GpsStatus extends $AsyncNotifier<GpsPermission> {
  FutureOr<GpsPermission> build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<AsyncValue<GpsPermission>, GpsPermission>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<GpsPermission>, GpsPermission>,
              AsyncValue<GpsPermission>,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
