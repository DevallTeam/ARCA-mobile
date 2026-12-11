# Verificacion

El harness original (`init.sh`, `scripts/*.py`) venia de otro proyecto y no se porto. La verificacion vigente es:

1. `dart run build_runner build -d` (si cambiaron providers/tablas).
2. `dart format .` y `flutter analyze` sin avisos.
3. `flutter test` (reglas, motor de sync, modelos, cifrado de BD).
4. Con el backend arriba (`docker compose up`): `flutter test --tags integration`.
5. Revision manual de seguridad: sin `print` de datos, sin secretos en `config/*.json` de produccion distintos de la API key publica de la app.

Una feature se da por terminada solo con analyze limpio y tests verdes.
