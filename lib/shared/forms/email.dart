import 'package:formz/formz.dart';

enum EmailError { empty, invalid }

class Email extends FormzInput<String, EmailError> {
  const Email.pure() : super.pure('');
  const Email.dirty([super.value = '']) : super.dirty();

  static final _re = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');

  @override
  EmailError? validator(String value) {
    final v = value.trim();
    if (v.isEmpty) return EmailError.empty;
    return _re.hasMatch(v) ? null : EmailError.invalid;
  }
}
