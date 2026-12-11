import 'package:formz/formz.dart';
import 'package:register_help_app/core/error/failure.dart';
import 'package:register_help_app/features/device/presentation/forms/profile_form_state.dart';
import 'package:register_help_app/features/device/presentation/providers/device_providers.dart';
import 'package:register_help_app/shared/forms/required_text.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'profile_form_provider.g.dart';

/// Formulario del nombre de quien registra (bienvenida y ajustes).
@riverpod
class ProfileForm extends _$ProfileForm {
  @override
  ProfileFormState build() {
    final current = ref.read(deviceProfileControllerProvider).registrador;
    return ProfileFormState(
      name: current.isEmpty
          ? const RequiredText.pure(maxLength: 80)
          : RequiredText.dirty(current, 80),
    );
  }

  void setName(String v) => state = state.copyWith(
    name: RequiredText.dirty(v, 80),
    status: FormzSubmissionStatus.initial,
  );

  Future<void> submit() async {
    state = state.copyWith(name: RequiredText.dirty(state.name.value, 80));
    if (!state.isValid || state.isSubmitting) return;
    state = state.copyWith(status: FormzSubmissionStatus.inProgress);
    final ok = await ref
        .read(deviceProfileControllerProvider.notifier)
        .saveName(state.name.value);
    state = ok
        ? state.copyWith(status: FormzSubmissionStatus.success)
        : state.copyWith(
            status: FormzSubmissionStatus.failure,
            failure: const StorageFailure(),
          );
  }
}
