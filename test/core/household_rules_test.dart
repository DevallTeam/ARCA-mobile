import 'package:flutter_test/flutter_test.dart';
import 'package:register_help_app/core/utils/household_rules.dart';

void main() {
  test('cédula válida e inválida', () {
    expect(isValidCedula('1710034065'), isTrue);
    expect(isValidCedula('0926687856'), isTrue);
    expect(isValidCedula('1710034066'), isFalse);
    expect(isValidCedula('171003406'), isFalse);
    expect(isValidCedula('17100a4065'), isFalse);
  });

  test('grupos de edad', () {
    const cases = {
      0: '00-04',
      4: '00-04',
      5: '05-11',
      12: '12-17',
      18: '18-29',
      30: '30-64',
      65: '65+',
    };
    cases.forEach((age, group) => expect(ageGroup(age), group));
  });

  test('clasificación igual al formulario original', () {
    expect(classify('total', 'ninguna', []), 'damnificado');
    expect(classify('sin_dano', 'total', []), 'damnificado');
    expect(classify('parcial', 'ninguna', []), 'afectado');
    expect(classify('sin_dano', 'ninguna', ['ropa']), 'afectado');
    expect(classify('sin_dano', 'ninguna', ['ninguno']), 'sin_afectacion');
    expect(classify('sin_dano', 'ninguna', []), 'sin_afectacion');
  });

  test('código de hogar', () {
    expect(householdId('1710034065', 'abcdef12-0000'), '1710034065');
    expect(householdId('', 'abcdef12-0000'), 'SD-abcdef12');
  });
}
