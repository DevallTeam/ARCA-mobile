# Convenciones

## Estilo
- `dart format`, trailing commas, `const` siempre que se pueda; tipado estricto (`strict-casts/inference/raw-types`).
- Nombres: archivos `snake_case`, clases `PascalCase`, un tipo publico por archivo.
- **Archivos <= 200 lineas.** Si crece, divide (widget, provider o modelo aparte).
- Imports absolutos `package:register_help_app/...`.
- Textos de UI en un unico lugar por feature; colores y tipografia desde `Theme.of(context)`.

## Widgets
- Prohibido `Widget _buildAlgo()`: extrae una clase `StatelessWidget`/`ConsumerWidget`.
- Reutilizable en 2+ features → `lib/shared/widgets/` (sin logica de negocio ni providers).
- Pages delgadas: componen widgets; la logica vive en providers/usecases.
- Siempre cubrir estados `loading`, `error` (con reintentar) y `empty` (`AppLoading`, `AppErrorView`, `AppEmptyView`).

## Riverpod
- Solo `@riverpod` / `@Riverpod(keepAlive: true)` + `part 'x.g.dart'`. Prohibidos `Provider(...)`, `StateNotifierProvider`, etc. manuales.
- Estado asincrono con `AsyncValue`; `ref.watch` en `build`, `ref.read` en callbacks; `select` para limitar rebuilds.
- DI en cadena: datasource → repository → usecase, cada uno su provider en `presentation/providers/`.

## Formularios
Ver `forms.md` (Formz + estado inmutable + notifier sin `BuildContext`).

## Navegacion (go_router)
Paths y nombres en `core/router/app_routes.dart`; cada feature expone `List<RouteBase>`; se compone en `app/router/app_router.dart`. Navega con `context.goNamed(...)`.

## Errores
- datasource lanza; repositorio captura con `mapToFailure` y devuelve `Either<Failure, T>`.
- La UI solo ve `Failure`. Nunca `catch (_) {}` vacio.

## Pruebas (TDD)
Espejo de `lib/` en `test/`. Usecases y repos con `mocktail`; providers con `ProviderContainer(overrides: ...)`; widgets con `testWidgets`. Prueba caminos de error, no solo el feliz.

## Entornos y despliegue
`config/{dev,staging,prod}.json` con las mismas claves (`ENV`, `BASE_URL`), `https` en staging/prod, sin secretos.
`flutter run|build --dart-define-from-file=config/<env>.json`.

## Git
Una feature por rama/PR; el PR enlaza `impl_` y `review_`. Codigo generado (`*.g.dart`) no se versiona.
