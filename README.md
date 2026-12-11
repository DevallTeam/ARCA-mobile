# front-app-ayuda

App móvil (Flutter) para **registrar ayudas humanitarias sin internet**. Guarda cada registro en el teléfono
(base de datos cifrada) y lo envía al servidor (`backend-app-ayuda`) cuando hay conexión.

Dos roles:
- **Registrador:** sin login; el teléfono se identifica con un UUID propio.
- **Administrador:** inicia sesión y ve el resumen, los registros y los repetidos (solo lectura).

**Stack:** Flutter 3.50 · Riverpod 3 (codegen) · go_router · Drift + sqlite3mc · Formz · mapa offline PMTiles.

---

## 1. Requisitos

- Flutter 3.50+ (Dart 3.14+) y Android SDK.
- Un teléfono Android con depuración USB, o un emulador.
- El backend levantado (ver el README de `backend-app-ayuda`).

## 2. Primer arranque

```bash
git clone git@github.com:DevallTeam/front-app-ayuda.git
cd front-app-ayuda
flutter pub get
dart run build_runner build -d      # genera providers, rutas y base de datos
```

Configura el servidor en `config/dev.json`:

```json
{
  "ENV": "dev",
  "BASE_URL": "http://<IP-de-tu-PC>:3000",
  "API_KEY": "<igual a APP_API_KEY del backend>"
}
```

- En emulador Android usa `http://10.0.2.2:3000`.
- En teléfono físico usa la IP de la PC en la misma Wi-Fi (`ipconfig`).

Ejecuta:

```bash
flutter run --dart-define-from-file=config/dev.json
```

## 3. Compilar el APK

```bash
# Pruebas internas (permite HTTP contra la PC)
flutter build apk --release --dart-define-from-file=config/dev.json

# Producción (exige HTTPS: rellena config/prod.json con el dominio y la clave reales)
flutter build apk --release --dart-define-from-file=config/prod.json -Pcleartext=false
```

El APK queda en `build/app/outputs/flutter-apk/app-release.apk`.
Instalar en el teléfono conectado: `adb install -r build/app/outputs/flutter-apk/app-release.apk`.

> No subas claves reales de producción al repositorio. `config/prod.json` solo lleva valores de ejemplo.

## 4. Estructura

Arquitectura limpia por funcionalidad (`data` → `domain` → `presentation`):

```
lib/
  app/          tema, router, widgets de la app
  core/         configuración, base de datos, red, ubicación, catálogo de opciones, errores
  features/
    records/    formulario de registro (9 pasos), lista y detalle
    sync/       cola de envío y sincronización idempotente
    map/        mapa offline, búsqueda de lugares, selector de punto
    admin/      login, resumen, registros y repetidos
    device/     identificador del teléfono
  shared/       formularios (Formz) y widgets comunes
assets/map/     manabi.pmtiles (mapa) y manabi_places.sqlite (búsqueda offline)
tool/           generadores: catálogo de opciones e índice de búsqueda del mapa
test/           pruebas unitarias y de widgets
.ai/            reglas del proyecto (arquitectura, convenciones, formularios, API)
```

Lee `.ai/docs/` antes de cambiar código: ahí están las convenciones del equipo.

## 5. Cómo funciona

- **Offline primero:** cada registro recibe un UUID en el teléfono y se guarda en local. La sincronización
  envía lotes; el servidor es idempotente, así que reintentar nunca duplica.
- **Borrador:** si se cierra la app a mitad del formulario, al volver ofrece continuar el registro.
- **Ubicación:** se toma del GPS. En el paso de ayuda, la tarjeta *Ubicación del registro* permite verla o
  ajustarla en el mapa; si se ajusta, se envía el punto corregido y se conserva la lectura original del GPS.
- **Lugar de entrega:** el mismo punto del registro, u otro marcado en el mapa con una referencia.
- **Opciones del formulario:** fijas en `lib/core/catalog` (copia de `docs/catalog.json` del backend).
  Para regenerarlas: `python tool/generate_catalog.py`.

## 6. Desarrollo y verificación

```bash
dart run build_runner build -d   # tras tocar providers, rutas o tablas
dart format lib test
flutter analyze                  # debe quedar sin problemas
flutter test                     # unitarias y de widgets
flutter test --tags integration  # requiere el backend con docker compose up
```

Reglas clave:
- Riverpod solo con codegen (`@riverpod`).
- No registrar datos personales ni tokens en logs.
- No cambiar el contrato de sincronización sin cambiar el backend a la vez.

## 7. Mapa offline

- `assets/map/manabi.pmtiles`: teselas vectoriales de Manabí.
- `assets/map/manabi_places.sqlite`: índice de búsqueda (FTS5) generado con
  `python -I -X utf8 tool/map/build_search_index.py <ecuador-latest.osm.pbf> assets/map/manabi_places.sqlite`.

Datos © OpenStreetMap contributors (ODbL).

## 8. Problemas frecuentes

| Síntoma | Qué revisar |
|---|---|
| "Sin conexión" en Mis registros | Wi-Fi del teléfono, IP en `config/dev.json`, firewall de la PC (puerto 3000) |
| `401` al sincronizar | `API_KEY` distinta de `APP_API_KEY` del backend |
| Errores de código generado | `dart run build_runner build -d` |
| El mapa sale gris | Faltan los archivos de `assets/map/` |
