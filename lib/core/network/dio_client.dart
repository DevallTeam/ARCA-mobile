import 'package:flutter/foundation.dart';
import 'package:dio/dio.dart';
import 'package:register_help_app/core/config/app_env.dart';

/// Unico lugar donde se crea `Dio`. Cada peticion lleva la API key; la sesion admin y el
/// dispositivo se agregan con los callbacks.
Dio createDio({
  required Future<String?> Function() adminToken,
  required Future<String?> Function() deviceId,
  Future<void> Function()? onUnauthorizedSession,
}) {
  final dio = Dio(
    BaseOptions(
      baseUrl: AppEnv.baseUrl,
      connectTimeout: const Duration(seconds: 10),
      sendTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {'Accept': 'application/json', 'x-api-key': AppEnv.apiKey},
    ),
  );
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) async {
        debugPrint(
          '[HTTP] -> ${options.method} ${options.baseUrl}${options.path}',
        );
        final device = await deviceId();
        if (device != null) options.headers['x-device-id'] = device;
        options.headers['x-app-version'] = AppEnv.formVersion;
        if (options.path.startsWith('/admin')) {
          final token = await adminToken();
          if (token != null) options.headers['Authorization'] = 'Bearer $token';
        }
        handler.next(options);
      },
      onResponse: (response, handler) {
        debugPrint(
          '[HTTP] <- ${response.statusCode} ${response.requestOptions.method} ${response.requestOptions.path}',
        );
        handler.next(response);
      },
      onError: (error, handler) async {
        debugPrint(
          '[HTTP] !! ${error.type.name} ${error.requestOptions.method} ${error.requestOptions.baseUrl}${error.requestOptions.path} status=${error.response?.statusCode} cause=${error.error}',
        );
        final isAdmin = error.requestOptions.path.startsWith('/admin');
        if (error.response?.statusCode == 401 && isAdmin) {
          await onUnauthorizedSession?.call();
        }
        handler.next(error);
      },
    ),
  );
  return dio;
}
