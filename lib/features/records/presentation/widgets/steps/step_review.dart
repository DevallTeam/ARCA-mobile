import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/app/theme/app_colors.dart';
import 'package:register_help_app/core/catalog/catalog.dart';
import 'package:register_help_app/core/utils/household_rules.dart';
import 'package:register_help_app/features/map/domain/entities/map_entities.dart';
import 'package:register_help_app/features/map/presentation/widgets/show_on_map_button.dart';
import 'package:register_help_app/features/records/presentation/forms/needs_aid_form.dart';
import 'package:register_help_app/features/records/presentation/providers/registro_form_provider.dart';
import 'package:register_help_app/features/records/presentation/widgets/gps_card.dart';
import 'package:register_help_app/features/records/presentation/widgets/step_scaffold.dart';
import 'package:register_help_app/shared/widgets/app_card.dart';

class StepReview extends ConsumerWidget {
  const StepReview({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final s = ref.watch(registroFormProvider);
    final members = s.hayMas.value == 'si' ? s.members : const [];
    final ages = [
      s.head.edad.years ?? 0,
      ...members.map((m) => m.edad.years ?? 0),
    ];
    final clasif = classify(
      s.housing.danoViv.value,
      s.livelihood.afMv.value,
      s.housing.bienes,
    );
    final doc = s.head.doc;
    return StepScaffold(
      title: 'Resumen',
      subtitle: 'Revisa y guarda',
      icon: Icons.fact_check_outlined,
      children: [
        SectionCard(
          title: s.head.nombres.value.trim(),
          icon: Icons.family_restroom_outlined,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                doc.isEmpty ? 'Sin documento' : 'Documento $doc',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 4),
              Text(
                '${ages.length} personas · ${ages.where((a) => a < 5).length} menores de 5 · '
                '${ages.where((a) => a < 18).length} menores de 18 · ${ages.where((a) => a >= 65).length} de 65 o más',
                style: theme.textTheme.bodyMedium,
              ),
              const SizedBox(height: 12),
              StatusPill(
                label: clasificacionLabels[clasif] ?? clasif,
                color: AppColors.classif(clasif),
                icon: Icons.flag_outlined,
              ),
            ],
          ),
        ),
        SectionCard(
          title: s.aid.recibio
              ? s.aid.organizacion.value.trim()
              : 'No recibió ayuda',
          icon: Icons.volunteer_activism_outlined,
          child: Text(
            [
              if (s.aid.recibio) labelsOf(ayudaOptions, s.aid.tipos.value),
              if (s.aid.recibio && s.aid.detalle.trim().isNotEmpty)
                s.aid.detalle.trim(),
              'Entrega: ${_entregaText(s.aid)}',
            ].join('\n'),
            style: theme.textTheme.bodyMedium,
          ),
        ),
        SectionCard(
          title: labelOf(cantonOptions, s.context.canton.value),
          icon: Icons.place_outlined,
          child: Text(
            '${labelOf(parroquiaOptions, s.context.parroquia.value)} · ${s.context.comunidad.value.trim()}\n'
            '${labelOf(eventoOptions, s.context.evento.value)}',
            style: theme.textTheme.bodyMedium,
          ),
        ),
        const GpsCard(),
        if (s.ajuste != null)
          Text(
            'Ubicación del registro ajustada a mano en el mapa: '
            '${s.ajuste!.lat.toStringAsFixed(5)}, ${s.ajuste!.lng.toStringAsFixed(5)}',
            style: theme.textTheme.bodySmall,
          ),
        ShowOnMapButton(
          registro: s.registroPoint == null
              ? null
              : MapPoint(s.registroPoint!.lat, s.registroPoint!.lng),
          gpsOriginal: s.ajuste == null || s.gps == null
              ? null
              : MapPoint(s.gps!.lat, s.gps!.lng),
          entrega: s.aid.entregaMisma || !s.aid.hasEntregaPoint
              ? null
              : MapPoint(s.aid.entregaLat!, s.aid.entregaLng!),
        ),
        Text(
          'Los registros no se pueden editar después; solo eliminar. Revisa que todo esté correcto.',
          style: theme.textTheme.bodySmall?.copyWith(
            color: theme.colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}

String _entregaText(AidForm a) {
  if (a.entregaMisma) return 'en el mismo lugar del registro';
  return [
    if (a.hasEntregaPoint) 'punto marcado en el mapa',
    if (a.entregaRef.trim().isNotEmpty) a.entregaRef.trim(),
  ].join(' · ');
}
