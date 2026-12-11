// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'registro_form_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning
/// Formulario de un registro de ayuda (asistente por pasos). Sin `BuildContext`; la pagina solo pinta.

@ProviderFor(RegistroForm)
final registroFormProvider = RegistroFormProvider._();

/// Formulario de un registro de ayuda (asistente por pasos). Sin `BuildContext`; la pagina solo pinta.
final class RegistroFormProvider
    extends $NotifierProvider<RegistroForm, RegistroFormState> {
  /// Formulario de un registro de ayuda (asistente por pasos). Sin `BuildContext`; la pagina solo pinta.
  RegistroFormProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'registroFormProvider',
        isAutoDispose: false,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$registroFormHash();

  @$internal
  @override
  RegistroForm create() => RegistroForm();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(RegistroFormState value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<RegistroFormState>(value),
    );
  }
}

String _$registroFormHash() => r'6a808bbc563744fe4ea4a3520ffeeaebd476e384';

/// Formulario de un registro de ayuda (asistente por pasos). Sin `BuildContext`; la pagina solo pinta.

abstract class _$RegistroForm extends $Notifier<RegistroFormState> {
  RegistroFormState build();
  @$mustCallSuper
  @override
  WhenComplete runBuild() {
    final ref = this.ref as $Ref<RegistroFormState, RegistroFormState>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<RegistroFormState, RegistroFormState>,
              RegistroFormState,
              Object?,
              Object?
            >;
    return element.handleCreate(ref, build);
  }
}
