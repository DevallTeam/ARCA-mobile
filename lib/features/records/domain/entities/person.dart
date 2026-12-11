import 'package:equatable/equatable.dart';

final class Person extends Equatable {
  const Person({
    required this.docTipo,
    required this.docNum,
    required this.nombres,
    required this.edad,
    required this.sexo,
    required this.cond,
    this.celular,
    this.estado,
  });

  final String docTipo;
  final String docNum;
  final String nombres;
  final int edad;
  final String sexo;
  final List<String> cond;
  final String? celular;

  /// Solo miembros: presente | desaparecido | fallecido.
  final String? estado;

  bool get hasDoc => docTipo != 'sin_doc' && docNum.isNotEmpty;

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
