import 'dart:convert';

import 'package:register_help_app/features/records/domain/entities/record_sections.dart';
import 'package:register_help_app/features/records/presentation/forms/form_sections.dart';
import 'package:register_help_app/features/records/presentation/forms/needs_aid_form.dart';
import 'package:register_help_app/features/records/presentation/forms/person_form_state.dart';
import 'package:register_help_app/features/records/presentation/forms/registro_form_state.dart';
import 'package:register_help_app/shared/forms/draft_inputs.dart';

/// Serializa el formulario a texto para el borrador automatico (se guarda en la base cifrada).
abstract final class RegistroDraftCodec {
  static String encode(RegistroFormState s) => jsonEncode({
    'startedAt': s.startedAt.toIso8601String(),
    'step': s.step.index,
    'ajuste': switch (s.ajuste) {
      null => null,
      final p => {'lat': p.lat, 'lng': p.lng},
    },
    'context': {
      'evento': s.context.evento.value,
      'punto': s.context.punto.value,
      'sitio': s.context.sitio,
      'canton': s.context.canton.value,
      'parroquia': s.context.parroquia.value,
      'comunidad': s.context.comunidad.value,
    },
    'head': s.head.toDraft(),
    'hayMas': s.hayMas.value,
    'members': [for (final m in s.members) m.toDraft()],
    'housing': {
      'danoViv': s.housing.danoViv.value,
      'tenencia': s.housing.tenencia,
      'ubic': s.housing.ubic.value,
      'bienes': s.housing.bienes,
      'direccion': s.housing.direccion,
    },
    'livelihood': {
      'medio': s.livelihood.medio.value,
      'afMv': s.livelihood.afMv.value,
      'perd': s.livelihood.perd,
    },
    'needs': {'nec': s.needs.nec.value, 'obs': s.needs.obs},
    'aid': {
      'organizacion': s.aid.organizacion.value,
      'tipos': s.aid.tipos.value,
      'detalle': s.aid.detalle,
      'entregaMisma': s.aid.entregaMisma,
      'entregaLat': s.aid.entregaLat,
      'entregaLng': s.aid.entregaLng,
      'entregaRef': s.aid.entregaRef,
    },
  });

  static RegistroFormState decode(String json) {
    final d = jsonDecode(json) as Map<String, dynamic>;
    List<String> strings(Object? v) => [
      for (final e in (v as List<dynamic>? ?? const [])) e as String,
    ];
    Map<String, dynamic> map(String k) =>
        (d[k] as Map<String, dynamic>? ?? const {});
    final c = map('context');
    final h = map('housing');
    final l = map('livelihood');
    final n = map('needs');
    final a = map('aid');
    final adj = d['ajuste'] as Map<String, dynamic>?;
    final step = (d['step'] as int? ?? 0).clamp(
      0,
      RegistroStep.values.length - 1,
    );
    return RegistroFormState(
      startedAt:
          DateTime.tryParse(d['startedAt'] as String? ?? '') ?? DateTime.now(),
      step: RegistroStep.values[step],
      ajuste: adj == null
          ? null
          : ManualPoint(
              (adj['lat'] as num).toDouble(),
              (adj['lng'] as num).toDouble(),
            ),
      context: ContextForm(
        evento: draftChoice(c['evento']),
        punto: draftChoice(c['punto']),
        sitio: c['sitio'] as String? ?? '',
        canton: draftChoice(c['canton']),
        parroquia: draftChoice(c['parroquia']),
        comunidad: draftText(c['comunidad']),
      ),
      head: PersonFormState.fromDraft(map('head')),
      hayMas: draftChoice(d['hayMas']),
      members: [
        for (final m in (d['members'] as List<dynamic>? ?? const []))
          PersonFormState.fromDraft(m as Map<String, dynamic>),
      ],
      housing: HousingForm(
        danoViv: draftChoice(h['danoViv']),
        tenencia: h['tenencia'] as String? ?? '',
        ubic: draftChoice(h['ubic']),
        bienes: strings(h['bienes']),
        direccion: h['direccion'] as String? ?? '',
      ),
      livelihood: LivelihoodForm(
        medio: draftChoice(l['medio']),
        afMv: draftChoice(l['afMv']),
        perd: strings(l['perd']),
      ),
      needs: NeedsForm(
        nec: draftMulti(
          strings(n['nec']),
          noneValue: 'ninguna',
          required: true,
        ),
        obs: n['obs'] as String? ?? '',
      ),
      aid: AidForm(
        organizacion: draftText(a['organizacion']),
        tipos: draftMulti(
          strings(a['tipos']),
          noneValue: 'ninguna',
          required: true,
        ),
        detalle: a['detalle'] as String? ?? '',
        entregaMisma: a['entregaMisma'] as bool? ?? true,
        entregaLat: (a['entregaLat'] as num?)?.toDouble(),
        entregaLng: (a['entregaLng'] as num?)?.toDouble(),
        entregaRef: a['entregaRef'] as String? ?? '',
      ),
    );
  }
}
