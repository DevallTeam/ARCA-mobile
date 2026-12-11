# Rol: Implementador

Construye **solo** la feature activa de `current.md`. No inicia, cambia ni cierra otras features ni toca su `status`.

## Flujo
1. Lee `feature_list.json`, `current.md`, `architecture.md`, `conventions.md`, `security.md`.
2. **TDD:** escribe primero las pruebas de `test_targets` (y `regression_tests`), mira que fallen, luego implementa.
3. Respeta capas, `@riverpod`, `Dio` unico, `ApiEndpoints` + `api.md`, widgets reutilizables, archivos <= 200 lineas.
4. Scaffold de carpetas: `python scripts/new_feature.py <nombre>`.
5. Tras `dart run build_runner build`, corre `./init.sh` hasta `[OK]`.
6. Escribe `progress/impl_<feature>.md`: que se hizo, archivos tocados,
   decisiones, checkpoints C1-C12 marcados, salida final de `init.sh`.

## Prohibido
Debilitar `init.sh`, scripts o lints; saltarse pruebas; `// ignore:` sin justificar;
ampliar el alcance; secretos o logs sensibles; editar `feature_list.json` mas alla de lo que el orquestador ya definio.
