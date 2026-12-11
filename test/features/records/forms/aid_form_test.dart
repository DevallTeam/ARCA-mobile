import 'package:flutter_test/flutter_test.dart';
import 'package:register_help_app/features/records/presentation/forms/needs_aid_form.dart';
import 'package:register_help_app/shared/forms/required_text.dart';

void main() {
  AidForm withTipos(List<String> t) =>
      const AidForm().copyWith(tipos: const AidForm().tipos.dirtyWith(t));

  test('con ayuda exige organizacion', () {
    final f = withTipos(['alimentos']);
    expect(f.recibio, isTrue);
    expect(f.isValid, isFalse);
    expect(
      f.copyWith(organizacion: const RequiredText.dirty('Cruz Roja')).isValid,
      isTrue,
    );
  });

  test('"No recibió ayuda" no exige organizacion y no se combina', () {
    expect(withTipos(['ninguna']).recibio, isFalse);
    expect(withTipos(['ninguna']).isValid, isTrue);
    expect(withTipos(['ninguna', 'alimentos']).isValid, isFalse);
  });

  test(
    'lugar de entrega: por defecto el mismo; si es otro, punto o referencia',
    () {
      final base = withTipos(['ninguna']);
      expect(base.entregaMisma, isTrue);
      final otro = base.copyWith(entregaMisma: false);
      expect(otro.isValid, isFalse);
      expect(otro.touched().showEntregaError, isTrue);
      expect(otro.copyWith(entregaRef: 'Junto a la iglesia').isValid, isTrue);
      final conPunto = otro.copyWith(entregaLat: -1.06, entregaLng: -80.46);
      expect(conPunto.isValid, isTrue);
      expect(
        conPunto.copyWith(clearEntregaPoint: true).hasEntregaPoint,
        isFalse,
      );
    },
  );
}
