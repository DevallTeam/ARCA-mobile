import 'package:register_help_app/core/config/app_env.dart';

import 'dart:math';

import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:register_help_app/app/app.dart';
import 'package:register_help_app/core/database/app_database.dart';
import 'package:register_help_app/core/providers/core_providers.dart';
import 'package:register_help_app/core/storage/secure_store.dart';
import 'package:register_help_app/features/admin/presentation/providers/admin_providers.dart';
import 'package:register_help_app/features/device/data/datasources/device_local_datasource.dart';
import 'package:register_help_app/features/device/data/repositories/device_repository_impl.dart';
import 'package:register_help_app/features/device/presentation/providers/device_providers.dart';
import 'package:register_help_app/features/records/presentation/providers/records_providers.dart';
import 'package:uuid/uuid.dart';

String _randomKey() {
  final r = Random.secure();
  return List.generate(
    32,
    (_) => r.nextInt(256).toRadixString(16).padLeft(2, '0'),
  ).join();
}

/// Prepara lo que necesita la app antes de dibujar la primera pantalla:
/// llave de la base cifrada, id del dispositivo y perfil. Todo funciona sin internet.
Future<void> bootstrap() async {
  WidgetsFlutterBinding.ensureInitialized();
  debugPrint('[APP] BASE_URL=${AppEnv.baseUrl} ENV=${AppEnv.env}');
  if (!const bool.hasEnvironment('BASE_URL')) {
    debugPrint(
      '[APP] AVISO: se compilo sin --dart-define-from-file=config/<env>.json; '
      'se usa ${AppEnv.baseUrl}, que solo funciona en el emulador de Android.',
    );
  }
  // Oculta la barra de estado (hora, bateria, iconos); se mantiene la de navegacion.
  await SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.manual,
    overlays: [SystemUiOverlay.bottom],
  );
  await initializeDateFormatting('es');

  final store = SecureStore();
  var dbKey = await store.read(SecureStore.dbKeyKey);
  if (dbKey == null) {
    dbKey = _randomKey();
    await store.write(SecureStore.dbKeyKey, dbKey);
  }
  var deviceId = await store.read(SecureStore.deviceIdKey);
  if (deviceId == null) {
    deviceId = const Uuid().v4();
    await store.write(SecureStore.deviceIdKey, deviceId);
  }

  final db = await AppDatabase.open(key: dbKey);
  final profile = await DeviceRepositoryImpl(DeviceLocalDataSource(db)).load();
  final adminToken = await store.read(SecureStore.adminTokenKey);

  runApp(
    ProviderScope(
      overrides: [
        appDatabaseProvider.overrideWithValue(db),
        secureStoreProvider.overrideWithValue(store),
        deviceIdProvider.overrideWithValue(deviceId),
        initialDeviceProfileProvider.overrideWithValue(profile),
        initialAdminTokenProvider.overrideWithValue(adminToken),
        // Conecta `device` con `records` sin que se importen entre si.
        registradorNameProvider.overrideWith(
          (ref) => ref.watch(deviceProfileControllerProvider).registrador,
        ),
      ],
      child: const App(),
    ),
  );
}
