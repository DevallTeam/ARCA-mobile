import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Envoltura minima de `flutter_secure_storage`: tokens y la llave de la base local.
class SecureStore {
  SecureStore([FlutterSecureStorage? storage])
    : _storage =
          storage ?? const FlutterSecureStorage(aOptions: AndroidOptions());

  final FlutterSecureStorage _storage;

  static const adminTokenKey = 'admin_token';
  static const dbKeyKey = 'db_key';
  static const deviceIdKey = 'device_id';

  Future<String?> read(String key) => _storage.read(key: key);
  Future<void> write(String key, String value) =>
      _storage.write(key: key, value: value);
  Future<void> delete(String key) => _storage.delete(key: key);
}
