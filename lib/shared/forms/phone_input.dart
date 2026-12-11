import 'package:formz/formz.dart';

enum PhoneError { invalid }

/// Celular ecuatoriano opcional: vacio es valido; si se escribe debe ser `09` + 8 digitos.
class PhoneInput extends FormzInput<String, PhoneError> {
  const PhoneInput.pure() : super.pure('');
  const PhoneInput.dirty([super.value = '']) : super.dirty();

  @override
  PhoneError? validator(String value) {
    final v = value.trim();
    if (v.isEmpty) return null;
    return RegExp(r'^09[0-9]{8}$').hasMatch(v) ? null : PhoneError.invalid;
  }
}
