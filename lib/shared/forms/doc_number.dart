import 'package:formz/formz.dart';

enum DocNumberError { empty, cedulaLength, invalid }

/// Numero de documento segun el tipo (`cedula`, `otro_doc`, `sin_doc`).
/// La verificacion del digito de la cedula es solo una advertencia, no un error.
class DocNumber extends FormzInput<String, DocNumberError> {
  const DocNumber.pure([this.tipo = 'cedula']) : super.pure('');
  const DocNumber.dirty([super.value = '', this.tipo = 'cedula'])
    : super.dirty();

  final String tipo;

  @override
  DocNumberError? validator(String value) {
    if (tipo == 'sin_doc') return null;
    final v = value.trim();
    if (v.isEmpty) return DocNumberError.empty;
    if (tipo == 'cedula') {
      return RegExp(r'^[0-9]{10}$').hasMatch(v)
          ? null
          : DocNumberError.cedulaLength;
    }
    return RegExp(r'^[A-Za-z0-9-]{3,20}$').hasMatch(v)
        ? null
        : DocNumberError.invalid;
  }
}
