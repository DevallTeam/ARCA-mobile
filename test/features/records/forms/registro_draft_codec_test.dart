import 'package:flutter_test/flutter_test.dart';
import 'package:register_help_app/features/records/domain/entities/record_sections.dart';
import 'package:register_help_app/features/records/presentation/forms/form_sections.dart';
import 'package:register_help_app/features/records/presentation/forms/needs_aid_form.dart';
import 'package:register_help_app/features/records/presentation/forms/person_form_state.dart';
import 'package:register_help_app/features/records/presentation/forms/registro_draft_codec.dart';
import 'package:register_help_app/features/records/presentation/forms/registro_form_state.dart';
import 'package:register_help_app/shared/forms/choice.dart';
import 'package:register_help_app/shared/forms/doc_number.dart';
import 'package:register_help_app/shared/forms/required_text.dart';

void main() {
  test('al restaurar, lo vacio queda sin tocar (sin errores) y lo lleno se conserva', () {
    final original = RegistroFormState(
      startedAt: DateTime(2026, 12, 10),
      step: RegistroStep.head,
      context: const ContextForm(
        evento: Choice.dirty('inundacion'),
        canton: Choice.dirty('portoviejo'),
        comunidad: RequiredText.dirty('Centro'),
      ),
      head: const PersonFormState(docNum: DocNumber.dirty('1710034065')),
      aid: const AidForm(entregaMisma: false, entregaRef: 'Junto a la tienda'),
      ajuste: const ManualPoint(-1.05, -80.45),
    );

    final s = RegistroDraftCodec.decode(RegistroDraftCodec.encode(original));

    // Lleno: se mantiene como tocado y con su valor.
    expect(s.step, RegistroStep.head);
    expect(s.context.evento.value, 'inundacion');
    expect(s.context.evento.isPure, isFalse);
    expect(s.context.comunidad.value, 'Centro');
    expect(s.head.docNum.value, '1710034065');
    expect(s.aid.entregaMisma, isFalse);
    expect(s.aid.entregaRef, 'Junto a la tienda');
    expect(s.ajuste, const ManualPoint(-1.05, -80.45));

    // Vacio: sin tocar, para que los pasos siguientes no aparezcan en rojo.
    expect(s.context.punto.isPure, isTrue);
    expect(s.head.nombres.isPure, isTrue);
    expect(s.head.edad.isPure, isTrue);
    expect(s.head.sexo.isPure, isTrue);
    expect(s.hayMas.isPure, isTrue);
    expect(s.housing.danoViv.isPure, isTrue);
    expect(s.livelihood.medio.isPure, isTrue);
    expect(s.needs.nec.isPure, isTrue);
    expect(s.aid.tipos.isPure, isTrue);
    expect(s.aid.organizacion.isPure, isTrue);
  });
}
