# CLAUDE.md — register_help_app

App Flutter offline-first para registrar ayudas humanitarias (backend NestJS en `../backed-helper`).
Dos roles: **registrador** (sin login, UUID de dispositivo) y **admin** (login, solo lectura).

## Reglas del proyecto (leer antes de tocar codigo)
Las reglas viven en `.ai/`. Lee, segun la tarea:
- `.ai/docs/architecture.md` — capas y estructura feature-first (Clean Architecture).
- `.ai/docs/conventions.md` — estilo, Riverpod (solo codegen), go_router, errores, pruebas.
- `.ai/docs/forms.md` — formularios con Formz + estado inmutable.
- `.ai/docs/security.md` — seguridad y rendimiento.
- `.ai/docs/api.md` — endpoints del backend y contrato de sincronizacion.
- `.ai/docs/verification.md` — como verificar antes de dar algo por terminado.
- `.ai/agents/` — roles (orquestador, coder, reviewer); `.ai/feature_list.json` y `.ai/progress/` — estado.

## Comandos
- Codegen: `dart run build_runner build -d`
- Catalogo de opciones: `python tool/generate_catalog.py` (genera `lib/core/catalog/catalog_data.dart`)
- Ejecutar: `flutter run --dart-define-from-file=config/dev.json`
- APK: `flutter build apk --release --dart-define-from-file=config/prod.json -Pcleartext=false`
- Verificar: `flutter analyze` y `flutter test` (integracion: `flutter test --tags integration`, requiere backend con `docker compose up`).

## Puntos criticos
- Los registros se crean offline con UUID; el sync es idempotente (ver `features/sync`). No cambiar el contrato sin actualizar el backend.
- La BD local esta cifrada (sqlite3mc, llave en secure storage). No loguear PII ni tokens.
- Las opciones del formulario estan fijas en la app (`core/catalog`); no hay endpoints de catalogo.
- `BASE_URL` y `API_KEY` vienen de `config/*.json` via `--dart-define-from-file`.
