# Impl: forms_standard (owner: CLAUDE)

## Hecho
- `formz` 0.8.1 agregado.
- `lib/shared/forms/`: `Email`, `Password` (min 8), `RequiredText` (enum de error, sin mensajes) y `form_messages.dart` (extensiones `errorText`).
- `lib/shared/widgets/`: `AppTextField`, `AppPasswordField` (toggle como estado local).
- Tests (TDD, escritos primero y vistos en rojo): `test/shared/forms/inputs_test.dart`, `test/shared/widgets/app_text_field_test.dart`.
- Harness: formz prohibido en domain/data; BuildContext en providers, globales mutables y Map con 'success' prohibidos; 5 casos nuevos en selftest (15 en total).
- Docs: `.ai/docs/forms.md`, C15 en CHECKPOINTS, referencias en AGENTS, reviewer, conventions, architecture y verification; `forms.md` en archivos obligatorios de init.sh.

## Decisiones
- Mensajes de error en una extension de `shared/forms`, no dentro del input (listo para l10n).
- `Password` no hace trim; `Email` si.
- No se crea un formulario de producto (login); el esqueleto esta en `forms.md`.
- "dirty en submit" y tests del notifier los verifica el revisor (C15), no un script.

## Checkpoints
C1 C2 C3 C4 C5 C6 C7 C8 C11 C12 marcados; C9 C10 C15 n/a (sin form de producto).

## init.sh
`[OK]`.
