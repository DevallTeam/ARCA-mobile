# API

Cada endpoint de `lib/core/network/api_endpoints.dart` se documenta aqui con su path entre backticks (lo verifica `scripts/check_api_docs.py`).

## Convenciones
- Base URL: `BASE_URL` de `config/<env>.json`; siempre `https` fuera de dev.
- JSON; `Accept: application/json`. Timeouts: connect 10s, receive 20s.
- Auth: header `Authorization` con token de `flutter_secure_storage` (interceptor en `core/network/`, pendiente de su feature).
- Errores: 401 → `UnauthorizedFailure`; 5xx/4xx → `ServerFailure(statusCode)`; sin red → `NetworkFailure`.

## Endpoints
Plantilla por endpoint:

### `<METHOD> /ruta`
- Constante: `ApiEndpoints.nombre` · Feature: `<feature>`
- Request: parametros/body
- Response: 200 → modelo; errores esperados

Todas las peticiones llevan `x-api-key` (constante `API_KEY`); sin ella el servidor responde 401. Los endpoints admin ademas llevan `Authorization: Bearer <jwt>`.

### `GET /sync/ping`
- Comprueba conectividad y validez de la API key.

### `POST /sync/records`
- Lote (max 50) de registros; respuesta por registro: created/duplicate/rejected. Idempotente por UUID.

### `DELETE /sync/records/:id`
- Borrado remoto de un registro sincronizado del dispositivo.

### `GET /sync/records`
- Registros del dispositivo en el servidor (restauracion; sin UI aun).

### `POST /auth/login`
- Login admin; devuelve JWT.

### `GET /auth/me`
- Perfil del admin autenticado.

### `GET /admin/stats`
- Estadisticas para graficos (admin).

### `GET /admin/records`
- Listado paginado con filtros (admin).

### `GET /admin/records/:id`
- Detalle de un registro (admin).

### `GET /admin/duplicates`
- Personas con mas de una ayuda (admin).

### `GET /admin/duplicates/:docTipo/:docNum`
- Ayudas de una persona (admin).

### `GET /admin/export.xlsx`
- Excel de registros (admin).
