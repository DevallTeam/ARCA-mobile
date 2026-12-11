# Seguridad y rendimiento

## Seguridad
- Tokens/credenciales solo en `flutter_secure_storage` (`core/storage`). Prohibido `shared_preferences` para datos sensibles.
- Nunca en el repo: secretos, llaves, tokens. La config del cliente (`config/*.json`) es **publica**: sin claves secretas.
- TLS siempre: sin `http://`, sin `badCertificateCallback`, sin `usesCleartextTraffic`.
- Sin logs de headers/bodies/tokens (`LogInterceptor` prohibido). No imprimir PII.
- Sesion: 401 limpia el almacenamiento seguro y redirige a login; refresh de token con un solo intento en vuelo.
- Validar y sanear entradas del usuario antes de enviarlas; no confiar en la forma de la respuesta (parseo defensivo en modelos).
- Features `security_sensitive` (auth, pagos, datos personales): `regression_tests` obligatorios.

## Rendimiento
- `const` en constructores; `ListView.builder` para listas; `select` en `ref.watch` para limitar rebuilds.
- Cancelar peticiones al salir de la pantalla (providers autoDispose, `CancelToken`).
- Sin trabajo pesado en `build()`; parseo JSON grande con `compute`/isolate.
- Imagenes con cache y tamano acorde; paginar listados.
