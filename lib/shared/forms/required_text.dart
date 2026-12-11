import 'package:formz/formz.dart';

enum RequiredTextError { empty, tooLong }

class RequiredText extends FormzInput<String, RequiredTextError> {
  const RequiredText.pure({this.maxLength = 120}) : super.pure('');
  const RequiredText.dirty([super.value = '', this.maxLength = 120])
    : super.dirty();

  final int maxLength;

  @override
  RequiredTextError? validator(String value) {
    final v = value.trim();
    if (v.isEmpty) return RequiredTextError.empty;
    if (v.length > maxLength) return RequiredTextError.tooLong;
    return null;
  }
}
