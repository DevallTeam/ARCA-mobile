import 'package:register_help_app/core/location/location_service.dart';
import 'package:register_help_app/core/providers/core_providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'location_providers.g.dart';

/// Estado del permiso/servicio de GPS, compartido por bienvenida, formulario y ajustes.
@Riverpod(keepAlive: true)
class GpsStatus extends _$GpsStatus {
  @override
  Future<GpsPermission> build() => ref.watch(locationServiceProvider).status();

  Future<GpsPermission> refresh() async {
    final s = await ref.read(locationServiceProvider).status();
    state = AsyncData(s);
    return s;
  }

  Future<GpsPermission> request() async {
    final s = await ref.read(locationServiceProvider).request();
    state = AsyncData(s);
    return s;
  }

  Future<void> openSettings() async {
    final current = state.asData?.value ?? GpsPermission.denied;
    await ref.read(locationServiceProvider).openSettings(current);
  }
}
