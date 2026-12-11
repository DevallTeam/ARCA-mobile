import 'package:formz/formz.dart';

enum AgeError { empty, range }

class AgeInput extends FormzInput<String, AgeError> {
  const AgeInput.pure() : super.pure('');
  const AgeInput.dirty([super.value = '']) : super.dirty();

  int? get years => int.tryParse(value.trim());

  @override
  AgeError? validator(String value) {
    final v = value.trim();
    if (v.isEmpty) return AgeError.empty;
    final n = int.tryParse(v);
    return n == null || n < 0 || n > 115 ? AgeError.range : null;
  }
}
