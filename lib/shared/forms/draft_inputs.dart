import 'package:register_help_app/shared/forms/age_input.dart';
import 'package:register_help_app/shared/forms/choice.dart';
import 'package:register_help_app/shared/forms/doc_number.dart';
import 'package:register_help_app/shared/forms/phone_input.dart';
import 'package:register_help_app/shared/forms/required_text.dart';

/// Al restaurar un borrador, un campo vacio vuelve "pure" (sin mostrar error) y uno con valor
/// vuelve "dirty". Asi los pasos que aun no se tocaron no aparecen marcados en rojo.
Choice draftChoice(Object? v) {
  final s = v as String? ?? '';
  return s.isEmpty ? const Choice.pure() : Choice.dirty(s);
}

RequiredText draftText(Object? v) {
  final s = v as String? ?? '';
  return s.isEmpty ? const RequiredText.pure() : RequiredText.dirty(s);
}

AgeInput draftAge(Object? v) {
  final s = v as String? ?? '';
  return s.isEmpty ? const AgeInput.pure() : AgeInput.dirty(s);
}

PhoneInput draftPhone(Object? v) {
  final s = v as String? ?? '';
  return s.isEmpty ? const PhoneInput.pure() : PhoneInput.dirty(s);
}

DocNumber draftDocNumber(Object? v, String tipo) {
  final s = v as String? ?? '';
  return s.isEmpty ? DocNumber.pure(tipo) : DocNumber.dirty(s, tipo);
}

MultiChoiceInput draftMulti(
  List<String> values, {
  String? noneValue,
  bool required = false,
}) => values.isEmpty
    ? MultiChoiceInput.pure(noneValue: noneValue, required: required)
    : MultiChoiceInput.dirty(values, noneValue: noneValue, required: required);
