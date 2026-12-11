// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_form_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Formulario del nombre de quien registra (bienvenida y ajustes).

@ProviderFor(ProfileForm)
final profileFormProvider = ProfileFormProvider._();

/// Formulario del nombre de quien registra (bienvenida y ajustes).
final class ProfileFormProvider
    extends $NotifierProvider<ProfileForm, ProfileFormState> {
  /// Formulario del nombre de quien registra (bienvenida y ajustes).
  ProfileFormProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'profileFormProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$profileFormHash();

  @$internal
  @override
  ProfileForm create() => ProfileForm();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(ProfileFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<ProfileFormState>(value),
    );
  }
}

String _$profileFormHash() => r'e972fc58834300a83176c90abfd74315574e7e21';

/// Formulario del nombre de quien registra (bienvenida y ajustes).

abstract class _$ProfileForm extends $Notifier<ProfileFormState> {
  ProfileFormState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<ProfileFormState, ProfileFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<ProfileFormState, ProfileFormState>,
              ProfileFormState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
