# Formularios (Formz + Riverpod)

Estandar para **todos** los formularios. Un formulario = campos Formz + estado inmutable + un notifier + una pagina que solo pinta y escucha.

## Piezas
| Pieza | Donde | Reglas |
|---|---|---|
| Inputs Formz (`Email`, `Password`, `RequiredText`...) | `lib/shared/forms/` | Solo validan; `validator()` devuelve un **enum** de error. Sin mensajes ni `BuildContext`. Un input nuevo y reutilizable va aqui; uno especifico, en `features/<f>/presentation/forms/`. |
| Mensajes de error | `shared/forms/form_messages.dart` (extension `errorText`) | Unico lugar que traduce enum → texto. Usa `displayError` (null si `pure`). |
| Estado del form | `features/<f>/presentation/forms/<x>_form_state.dart` | Inmutable (`copyWith`), campos **no nulables** que arrancan en `pure`, `status` (`FormzSubmissionStatus`), `Failure? failure`, y `isValid` como **getter** de `Formz.validate([...])`. |
| Notifier | `features/<f>/presentation/providers/<x>_form_provider.dart` | `@riverpod` (autoDispose). **Sin `BuildContext`**. Un form por archivo. |
| Pagina | `presentation/pages/` | `ref.watch` para pintar, `ref.listen` para snackbar/navegacion. |
| Campos de UI | `shared/widgets/` (`AppTextField`, `AppPasswordField`) | El toggle de visibilidad es estado local de cada widget. |
| Datos a enviar | `domain` (params planos, ej. `Credentials(email, password)` con `String`) y `data/models` (DTO con `toJson`) | `domain` y `data` **no importan formz**. |

## Reglas
1. **Estado ≠ DTO ≠ entidad.** El estado del form vive en presentation; al enviar se mapea a params del usecase (`state.email.value`).
2. **`isValid` es derivado**, nunca un campo mutable ni recalculado a mano en cada setter.
3. **`submit()` marca todos los campos como `dirty`** antes de validar, para que un form vacio muestre sus errores. Si es invalido, no llama al usecase.
4. **Estado de envio explicito:** `inProgress` bloquea el doble envio y alimenta el loading del boton; termina en `success` o `failure`.
5. **El notifier llama a un `UseCase`** y recibe `Either<Failure, T>`. Prohibido llamar SDKs/datasources directamente o devolver `Map<String, dynamic>` con `'success'`.
6. **Efectos de UI en la pagina** (`ref.listen`): snackbars, dialogos, navegacion. La redireccion por rol/sesion va en el `redirect` de go_router.
7. Sin variables globales mutables; controllers y focus nodes se liberan en `dispose`.
8. **Pruebas obligatorias:** el input (validaciones y bordes), el notifier (`ProviderContainer` + usecase falso con `mocktail`: invalido no llama al usecase, valido pasa por `inProgress` a `success`/`failure`) y un `testWidgets` de la pagina.
9. Mensajes en `form_messages.dart` (preparado para l10n); nada de texto de error dentro de los inputs.

## Esqueleto
```dart
// presentation/forms/login_form_state.dart
class LoginFormState extends Equatable {
  const LoginFormState({
    this.email = const Email.pure(),
    this.password = const Password.pure(),
    this.status = FormzSubmissionStatus.initial,
    this.failure,
  });
  final Email email;
  final Password password;
  final FormzSubmissionStatus status;
  final Failure? failure;

  bool get isValid => Formz.validate([email, password]);
  bool get isSubmitting => status.isInProgress;

  LoginFormState copyWith({/* ... */}) => /* ... */;
  @override
  List<Object?> get props => [email, password, status, failure];
}

// presentation/providers/login_form_provider.dart
@riverpod
class LoginForm extends _$LoginForm {
  @override
  LoginFormState build() => const LoginFormState();

  void setEmail(String v) => state = state.copyWith(email: Email.dirty(v));
  void setPassword(String v) => state = state.copyWith(password: Password.dirty(v));

  Future<void> submit() async {
    state = state.copyWith(email: Email.dirty(state.email.value), password: Password.dirty(state.password.value));
    if (!state.isValid || state.isSubmitting) return;
    state = state.copyWith(status: FormzSubmissionStatus.inProgress);
    final result = await ref.read(loginUseCaseProvider)(Credentials(state.email.value, state.password.value));
    state = result.fold(
      (f) => state.copyWith(status: FormzSubmissionStatus.failure, failure: f),
      (_) => state.copyWith(status: FormzSubmissionStatus.success),
    );
  }
}

// pagina: ref.listen(loginFormProvider.select((s) => s.status), (_, s) { /* snackbar / go */ });
```
Pagina: `AppTextField(label: 'Correo', errorText: form.email.errorText, onChanged: notifier.setEmail)`.

## Lo que hace cumplir el harness
`formz` prohibido en `domain/` y `data/`; `BuildContext` prohibido en `presentation/providers/`; sin variables globales mutables; sin `Map` con `'success'`; `Widget _helper()` prohibido; archivos <= 200 lineas.
Lo demas (dirty en submit, tests del notifier) lo verifica el revisor con el checkpoint **C15**.
