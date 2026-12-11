# Arquitectura

Clean Architecture, feature-first. Estado con Riverpod (`@riverpod`), navegacion con go_router, red con Dio, errores funcionales con `fpdart` (`Either<Failure, T>`).

## Estructura de carpetas
```
lib/
  main.dart                      # ProviderScope + App
  app/                           # composicion: App, router, tema
    router/app_router.dart       # compone rutas de cada feature
    theme/
  core/                          # transversal, sin dependencias de features
    config/app_env.dart          # --dart-define-from-file
    error/                       # Failure, failure_mapper
    network/                     # dio_client (unico Dio), api_endpoints
    router/app_routes.dart       # paths/nombres de ruta
    storage/                     # flutter_secure_storage
    usecase/usecase.dart
    utils/
  shared/forms/                  # inputs Formz reutilizables (Email, Password...)
  shared/widgets/                # widgets reutilizables (sin logica de negocio)
  features/<feature>/
    data/
      datasources/               # <f>_remote_datasource.dart (usa Dio)
      models/                    # DTOs fromJson/toJson -> entity
      repositories/              # implementa domain/repositories
    domain/                      # Dart puro
      entities/
      repositories/              # contratos (abstract interface class)
      usecases/                  # un caso de uso = una clase
    presentation/
      providers/                 # @riverpod: DI (datasource->repo->usecase) y estado
      pages/                     # una pantalla por archivo
      widgets/                   # widgets propios de la feature
      routes/                    # List<RouteBase> de la feature
test/                            # espeja lib/ (test/features/<f>/...)
```
Crear una feature: `python scripts/new_feature.py <nombre>`.

## Reglas de dependencias (las hace cumplir `check_architecture.py`)
```
presentation ──► domain ◄── data
     │                        │
     └─ providers ───────────►┘   (solo presentation/providers/ toca data)
core ◄── todos        shared ◄── app, presentation
```
| Capa | Puede importar | No puede |
|---|---|---|
| domain | Dart puro (sin `formz`), `equatable`, `fpdart`, `core/error`, `core/usecase`, `core/utils`, su propio domain | Flutter, dio, riverpod, data, presentation, shared |
| data | domain, `core`, dio | presentation, Flutter UI, riverpod, shared |
| presentation | domain, core, shared, riverpod, go_router; data solo en `providers/` | `dio`, `core/network` fuera de `providers/` |
| features entre si | nada | importarse mutuamente |
| core / shared | core / shared (shared puede usar core) | features, app (core tampoco shared) |

Si dos features necesitan lo mismo: sube el contrato a `core/` o `shared/`, o coordina por rutas/providers en `app/`.

## Flujo de una llamada
`Page → provider (@riverpod) → UseCase → Repository (contrato) → RepositoryImpl → RemoteDataSource → Dio`
El repositorio captura excepciones con `mapToFailure` y devuelve `Either<Failure, T>`.
