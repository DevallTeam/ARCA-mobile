import 'package:flutter/foundation.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:dio/dio.dart';
import 'package:register_help_app/core/database/app_database.dart';
import 'package:register_help_app/core/location/location_service.dart';
import 'package:register_help_app/core/network/dio_client.dart';
import 'package:register_help_app/core/storage/secure_store.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'core_providers.g.dart';

/// Sobrescritos en `bootstrap()` con las instancias ya abiertas.
@Riverpod(keepAlive: true)
AppDatabase appDatabase(Ref ref) => throw UnimplementedError(
  'appDatabaseProvider debe sobrescribirse en bootstrap',
);

@Riverpod(keepAlive: true)
SecureStore secureStore(Ref ref) => throw UnimplementedError(
  'secureStoreProvider debe sobrescribirse en bootstrap',
);

@Riverpod(keepAlive: true)
String deviceId(Ref ref) => throw UnimplementedError(
  'deviceIdProvider debe sobrescribirse en bootstrap',
);

@Riverpod(keepAlive: true)
LocationService locationService(Ref ref) => const GeolocatorLocationService();

@Riverpod(keepAlive: true)
Dio dio(Ref ref) {
  final store = ref.watch(secureStoreProvider);
  final device = ref.watch(deviceIdProvider);
  return createDio(
    adminToken: () => store.read(SecureStore.adminTokenKey),
    deviceId: () async => device,
    onUnauthorizedSession: () => store.delete(SecureStore.adminTokenKey),
  );
}

/// `true` cuando hay alguna interfaz de red (no garantiza que el servidor responda).
@Riverpod(keepAlive: true)
Stream<bool> connectivity(Ref ref) async* {
  final c = Connectivity();
  bool online(List<ConnectivityResult> r) {
    debugPrint('[NET] conectividad: $r');
    return r.any((e) => e != ConnectivityResult.none);
  }

  yield online(await c.checkConnectivity());
  yield* c.onConnectivityChanged.map(online);
}
