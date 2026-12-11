# Impl: bootstrap_harness (owner: CLAUDE)

## Hecho
- Dependencias en ultima version: flutter_riverpod 3.5, riverpod_annotation 4.0, go_router 18, dio 5.11, fpdart, equatable, flutter_secure_storage 11; dev: riverpod_generator, build_runner, mocktail, riverpod_lint.
- Esqueleto: `app/`, `core/` (config, error, network, router, storage, usecase), `shared/widgets/`, `features/home/`.
- Harness: `init.sh`, `scripts/{harness,check_architecture,check_conventions,check_security,check_api_docs,check_env,selftest_harness,new_feature}.py`, `.ai/` completo, `AGENTS.md`.
- `analysis_options.yaml` con tipado estricto y riverpod_lint.

## Decisiones
- `custom_lint` omitido: incompatible con Riverpod 3.x (usa plugin nativo).
- `AppRoutes` en `core/router` para que las features no dependan de `app/`.
- Codigo generado (`*.g.dart`) fuera de git; `init.sh` lo regenera.
- URLs de `config/*.json` son placeholders `.example`.

## Checkpoints
C1 C2 C3 C4 C5(n/a: andamiaje, smoke test) C6 C7 C8 C9 C10(n/a) C11 C12 marcados.

## init.sh
Termina en `[OK]` (ver ejecucion del revisor).
