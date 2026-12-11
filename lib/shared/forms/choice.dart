import 'package:formz/formz.dart';

enum ChoiceError { empty }

/// Seleccion unica obligatoria.
class Choice extends FormzInput<String, ChoiceError> {
  const Choice.pure([super.value = '']) : super.pure();
  const Choice.dirty([super.value = '']) : super.dirty();

  @override
  ChoiceError? validator(String value) =>
      value.isEmpty ? ChoiceError.empty : null;
}

enum MultiChoiceError { empty, exclusive }

/// Seleccion multiple; "ninguno" no se combina con otras opciones.
class MultiChoiceInput extends FormzInput<List<String>, MultiChoiceError> {
  const MultiChoiceInput.pure({this.noneValue, this.required = false})
    : super.pure(const []);
  const MultiChoiceInput.dirty(
    super.value, {
    this.noneValue,
    this.required = false,
  }) : super.dirty();

  final String? noneValue;
  final bool required;

  MultiChoiceInput dirtyWith(List<String> v) =>
      MultiChoiceInput.dirty(v, noneValue: noneValue, required: required);

  @override
  MultiChoiceError? validator(List<String> value) {
    if (required && value.isEmpty) return MultiChoiceError.empty;
    if (noneValue != null && value.contains(noneValue) && value.length > 1) {
      return MultiChoiceError.exclusive;
    }
    return null;
  }
}
