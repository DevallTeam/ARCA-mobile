# Checkpoints de control

Cada rol marca los que le corresponden en su reporte. El revisor rechaza si falta alguno.

- **C1** Se leyeron `feature_list.json`, `current.md` y `architecture.md`.
- **C2** No habia otra feature `in_progress` al iniciar.
- **C3** La feature tiene `owner` en MAYUSCULAS y `acceptance` verificable.
- **C4** Hay `test_targets` (y `regression_tests` si es `security_sensitive`).
- **C5** Las pruebas se escribieron antes que el codigo (TDD) y fallaron primero.
- **C6** Respeta capas: `check_architecture.py` verde.
- **C7** Archivos <= 200 lineas, sin `Widget _build*()`, widgets reutilizables en `shared/`.
- **C8** Providers con `@riverpod`; HTTP solo via `Dio` de `core/network`.
- **C9** Endpoints nuevos en `ApiEndpoints` y documentados en `api.md`.
- **C10** Errores como `Failure` (nunca `DioException` en presentation); UI cubre loading/error/empty.
- **C11** Sin secretos ni logs sensibles; reglas de `security.md` cumplidas.
- **C12** `./init.sh` termina en `[OK]`.
- **C13** `impl_<feature>.md` y `review_<feature>.md` (`APPROVED`) existen.
- **C14** Orquestador: `done`, `history.md` actualizado, `current.md` reiniciado.
- **C15** Formularios segun `forms.md`: inputs Formz con enum, estado inmutable con `isValid` derivado, `submit()` marca `dirty`, notifier sin `BuildContext` que usa un usecase, efectos de UI con `ref.listen`, pruebas de input + notifier + pagina.
