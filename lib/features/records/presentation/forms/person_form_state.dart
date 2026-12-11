import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';
import 'package:register_help_app/features/records/domain/entities/person.dart';
import 'package:register_help_app/shared/forms/age_input.dart';
import 'package:register_help_app/shared/forms/choice.dart';
import 'package:register_help_app/shared/forms/draft_inputs.dart';
import 'package:register_help_app/shared/forms/doc_number.dart';
import 'package:register_help_app/shared/forms/phone_input.dart';
import 'package:register_help_app/shared/forms/required_text.dart';

/// Campos de una persona (jefe/a de hogar o miembro).
final class PersonFormState extends Equatable {
  const PersonFormState({
    this.docTipo = const Choice.pure('cedula'),
    this.docNum = const DocNumber.pure(),
    this.nombres = const RequiredText.pure(),
    this.edad = const AgeInput.pure(),
    this.sexo = const Choice.pure(),
    this.cond = const MultiChoiceInput.dirty(['ninguna'], noneValue: 'ninguna'),
    this.celular = const PhoneInput.pure(),
    this.estado = 'presente',
  });

  final Choice docTipo;
  final DocNumber docNum;
  final RequiredText nombres;
  final AgeInput edad;
  final Choice sexo;
  final MultiChoiceInput cond;
  final PhoneInput celular;
  final String estado;

  List<FormzInput<dynamic, dynamic>> get _inputs => [
    docTipo,
    docNum,
    nombres,
    edad,
    sexo,
    cond,
    celular,
  ];
  bool get isValid => Formz.validate(_inputs);

  /// Marca todos los campos como tocados para que se vean sus errores.
  PersonFormState touched() => PersonFormState(
    docTipo: Choice.dirty(docTipo.value),
    docNum: DocNumber.dirty(docNum.value, docTipo.value),
    nombres: RequiredText.dirty(nombres.value),
    edad: AgeInput.dirty(edad.value),
    sexo: Choice.dirty(sexo.value),
    cond: cond.dirtyWith(cond.value),
    celular: PhoneInput.dirty(celular.value),
    estado: estado,
  );

  PersonFormState withDocTipo(String tipo) => copyWith(
    docTipo: Choice.dirty(tipo),
    docNum: tipo == 'sin_doc'
        ? const DocNumber.pure('sin_doc')
        : DocNumber.dirty(docNum.value, tipo),
  );

  PersonFormState copyWith({
    Choice? docTipo,
    DocNumber? docNum,
    RequiredText? nombres,
    AgeInput? edad,
    Choice? sexo,
    MultiChoiceInput? cond,
    PhoneInput? celular,
    String? estado,
  }) => PersonFormState(
    docTipo: docTipo ?? this.docTipo,
    docNum: docNum ?? this.docNum,
    nombres: nombres ?? this.nombres,
    edad: edad ?? this.edad,
    sexo: sexo ?? this.sexo,
    cond: cond ?? this.cond,
    celular: celular ?? this.celular,
    estado: estado ?? this.estado,
  );

  /// Documento efectivo (vacio si no tiene).
  String get doc => docTipo.value == 'sin_doc' ? '' : docNum.value.trim();

  Person toPerson({required bool isHead}) => Person(
    docTipo: docTipo.value,
    docNum: doc,
    nombres: nombres.value.trim(),
    edad: edad.years ?? 0,
    sexo: sexo.value,
    cond: cond.value.isEmpty ? const ['ninguna'] : cond.value,
    celular: isHead && celular.value.trim().isNotEmpty
        ? celular.value.trim()
        : null,
    estado: isHead ? null : estado,
  );

  Map<String, Object?> toDraft() => {
    'docTipo': docTipo.value,
    'docNum': docNum.value,
    'nombres': nombres.value,
    'edad': edad.value,
    'sexo': sexo.value,
    'cond': cond.value,
    'celular': celular.value,
    'estado': estado,
  };

  factory PersonFormState.fromDraft(Map<String, dynamic> d) {
    final tipo = d['docTipo'] as String? ?? 'cedula';
    return PersonFormState(
      docTipo: Choice.dirty(tipo),
      docNum: draftDocNumber(d['docNum'], tipo),
      nombres: draftText(d['nombres']),
      edad: draftAge(d['edad']),
      sexo: draftChoice(d['sexo']),
      cond: MultiChoiceInput.dirty([
        for (final c in (d['cond'] as List<dynamic>? ?? const ['ninguna']))
          c as String,
      ], noneValue: 'ninguna'),
      celular: draftPhone(d['celular']),
      estado: d['estado'] as String? ?? 'presente',
    );
  }

  @override
  List<Object?> get props => [
    docTipo,
    docNum,
    nombres,
    edad,
    sexo,
    cond,
    celular,
    estado,
  ];
}
