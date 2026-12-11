import 'package:register_help_app/shared/forms/age_input.dart';
import 'package:register_help_app/shared/forms/choice.dart';
import 'package:register_help_app/shared/forms/doc_number.dart';
import 'package:register_help_app/shared/forms/email.dart';
import 'package:register_help_app/shared/forms/password.dart';
import 'package:register_help_app/shared/forms/phone_input.dart';
import 'package:register_help_app/shared/forms/required_text.dart';

/// Unico lugar que traduce errores (enum) a texto. Usa `displayError`: null mientras el campo esta `pure`.
extension RequiredTextMessage on RequiredText {
  String? get errorText => switch (displayError) {
    RequiredTextError.empty => 'Este campo es obligatorio',
    RequiredTextError.tooLong => 'Máximo $maxLength caracteres',
    null => null,
  };
}

extension EmailMessage on Email {
  String? get errorText => switch (displayError) {
    EmailError.empty => 'Ingresa tu correo',
    EmailError.invalid => 'Correo no válido',
    null => null,
  };
}

extension PasswordMessage on Password {
  String? get errorText =>
      displayError == null ? null : 'Ingresa tu contraseña';
}

extension ChoiceMessage on Choice {
  String? get errorText =>
      displayError == null ? null : 'Selecciona una opción';
}

extension MultiChoiceMessage on MultiChoiceInput {
  String? get errorText => switch (displayError) {
    MultiChoiceError.empty => 'Selecciona al menos una opción',
    MultiChoiceError.exclusive => '«Ninguna» no se combina con otras opciones',
    null => null,
  };
}

extension DocNumberMessage on DocNumber {
  String? get errorText => switch (displayError) {
    DocNumberError.empty => 'Ingresa el número de documento',
    DocNumberError.cedulaLength => 'La cédula debe tener 10 dígitos',
    DocNumberError.invalid => 'Documento no válido (3 a 20 letras o números)',
    null => null,
  };
}

extension AgeMessage on AgeInput {
  String? get errorText => switch (displayError) {
    AgeError.empty => 'Ingresa la edad',
    AgeError.range => 'Entre 0 y 115 años',
    null => null,
  };
}

extension PhoneMessage on PhoneInput {
  String? get errorText =>
      displayError == null ? null : 'Debe iniciar con 09 y tener 10 dígitos';
}
