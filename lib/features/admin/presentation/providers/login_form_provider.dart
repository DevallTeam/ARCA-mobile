import 'package:formz/formz.dart';
import 'package:register_help_app/features/admin/presentation/forms/login_form_state.dart';
import 'package:register_help_app/features/admin/presentation/providers/admin_providers.dart';
import 'package:register_help_app/shared/forms/email.dart';
import 'package:register_help_app/shared/forms/password.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'login_form_provider.g.dart';

@riverpod
class LoginForm extends _$LoginForm {
  @override
  LoginFormState build() => const LoginFormState();

  void setEmail(String v) => state = state.copyWith(
    email: Email.dirty(v),
    status: FormzSubmissionStatus.initial,
  );
  void setPassword(String v) => state = state.copyWith(
    password: Password.dirty(v),
    status: FormzSubmissionStatus.initial,
  );

  Future<void> submit() async {
    state = state.copyWith(
      email: Email.dirty(state.email.value),
      password: Password.dirty(state.password.value),
    );
    if (!state.isValid || state.isSubmitting) return;
    state = state.copyWith(status: FormzSubmissionStatus.inProgress);
    final result = await ref
        .read(adminUseCasesProvider)
        .login(state.email.value, state.password.value);
    result.fold(
      (f) => state = state.copyWith(
        status: FormzSubmissionStatus.failure,
        failure: f,
      ),
      (_) {
        ref.read(adminSessionProvider.notifier).signedIn();
        state = state.copyWith(status: FormzSubmissionStatus.success);
      },
    );
  }
}
