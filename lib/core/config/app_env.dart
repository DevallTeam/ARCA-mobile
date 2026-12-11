/// Configuracion de compilacion: `flutter run --dart-define-from-file=config/dev.json`.
abstract final class AppEnv {
  static const env = String.fromEnvironment('ENV', defaultValue: 'dev');

  /// Servidor. Cambia este valor (config/*.json) al desplegar; no hay que tocar codigo.
  static const baseUrl = String.fromEnvironment(
    'BASE_URL',
    defaultValue: 'http://10.0.2.2:3000',
  );

  /// Clave compartida con el backend (`x-api-key`). Sin ella el servidor responde 401.
  static const apiKey = String.fromEnvironment(
    'API_KEY',
    defaultValue: 'dev-api-key-change-me-0123456789',
  );

  static const formVersion = '1.0.0';
}
