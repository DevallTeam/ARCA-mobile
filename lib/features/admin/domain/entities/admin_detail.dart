import 'package:equatable/equatable.dart';

final class AdminPerson extends Equatable {
  const AdminPerson({
    required this.position,
    required this.docTipo,
    required this.docNum,
    required this.nombres,
    required this.edad,
    required this.sexo,
    required this.cond,
    required this.vecesRegistrado,
    required this.ayudasRecibidas,
    this.cedOk,
    this.celular,
    this.estado,
  });

  final int position;
  final String docTipo;
  final String docNum;
  final bool? cedOk;
  final String nombres;
  final int edad;
  final String sexo;
  final List<String> cond;
  final String? celular;
  final String? estado;
  final int vecesRegistrado;
  final int ayudasRecibidas;

  @override
  List<Object?> get props => [position, docNum, nombres];
}

/// Registro tal como lo guarda el servidor (solo lectura).
final class AdminRecordDetail extends Equatable {
  const AdminRecordDetail({required this.fields, required this.persons});

  /// Columnas del registro (camelCase) tal cual las devuelve la API.
  final Map<String, dynamic> fields;
  final List<AdminPerson> persons;

  String text(String k) => (fields[k] as String?) ?? '';
  List<String> list(String k) => [
    for (final e in (fields[k] as List<dynamic>? ?? const [])) e as String,
  ];
  num? number(String k) => fields[k] as num?;

  @override
  List<Object?> get props => [fields['id']];
}
