import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/app/theme/app_colors.dart';
import 'package:register_help_app/features/map/domain/entities/map_entities.dart';
import 'package:register_help_app/features/map/presentation/open_map.dart';
import 'package:register_help_app/features/records/domain/entities/record_sections.dart';
import 'package:register_help_app/features/records/presentation/providers/registro_form_provider.dart';
import 'package:register_help_app/shared/widgets/app_text_field.dart';
import 'package:register_help_app/shared/widgets/choice_group.dart';

/// Centro de Portoviejo: se usa si todavia no hay GPS para abrir el mapa.
const _fallbackCenter = MapPoint(-1.0546, -80.4545);

MapPoint _mp(ManualPoint p) => MapPoint(p.lat, p.lng);

/// Lugar donde desea recibir la ayuda.
/// - Siempre muestra la ubicacion del registro, que se puede ver o corregir en el mapa.
/// - Por defecto la entrega es en ese mismo punto; si la persona no esta en su residencia,
///   se desmarca y se elige otro punto y/o una referencia.
class DeliveryPlaceField extends ConsumerWidget {
  const DeliveryPlaceField({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final a = ref.watch(registroFormProvider.select((s) => s.aid));
    final form = ref.read(registroFormProvider.notifier);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FieldLabel(
          'Lugar donde desea recibir la ayuda',
          error: a.showEntregaError
              ? 'Marca el lugar en el mapa o escribe una referencia'
              : null,
        ),
        const SizedBox(height: 8),
        const _RegistroLocationCard(),
        const SizedBox(height: 4),
        CheckboxListTile(
          contentPadding: EdgeInsets.zero,
          controlAffinity: ListTileControlAffinity.leading,
          value: a.entregaMisma,
          onChanged: (v) =>
              form.updateAid((s) => s.copyWith(entregaMisma: v ?? true)),
          title: const Text('Recibe la ayuda en este mismo lugar'),
          subtitle: const Text('El punto de arriba'),
        ),
        if (!a.entregaMisma) const _OtherPlace(),
      ],
    );
  }
}

/// Ubicacion del registro (GPS o corregida a mano). Siempre visible.
class _RegistroLocationCard extends ConsumerWidget {
  const _RegistroLocationCard();

  Future<void> _adjust(BuildContext context, WidgetRef ref) async {
    final s = ref.read(registroFormProvider);
    final gps = s.gps == null ? null : MapPoint(s.gps!.lat, s.gps!.lng);
    final current = s.registroPoint;
    final picked = await openOfflineMap(
      context,
      MapArgs(
        center: gps ?? (current == null ? _fallbackCenter : _mp(current)),
        pick: true,
        title: 'Ubicación del registro',
        initialPick: current == null ? null : _mp(current),
        pickLabel: 'Registro',
        pickKind: MapMarkerKind.registro,
        pickHint: 'Toca el mapa donde se hace el registro',
        markers: [
          if (gps != null && s.ajuste != null)
            MapMarker(point: gps, label: 'GPS', kind: MapMarkerKind.gps),
        ],
      ),
    );
    if (picked == null) return;
    // Si confirma el mismo punto del GPS, no hay ajuste.
    ref
        .read(registroFormProvider.notifier)
        .setAjuste(picked == gps ? null : ManualPoint(picked.lat, picked.lng));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final s = ref.watch(registroFormProvider);
    final gps = s.gps;
    final ajuste = s.ajuste;
    final String detail;
    if (ajuste != null) {
      detail =
          'Ajustada en el mapa · ${ajuste.lat.toStringAsFixed(5)}, ${ajuste.lng.toStringAsFixed(5)}';
    } else if (gps != null) {
      final acc = gps.accuracy == null ? '' : ' · ±${gps.accuracy!.round()} m';
      detail =
          'GPS · ${gps.lat.toStringAsFixed(5)}, ${gps.lng.toStringAsFixed(5)}$acc';
    } else {
      detail = 'Esperando GPS… también puedes marcarla en el mapa';
    }
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 8, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.location_on_rounded, color: AppColors.seed),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Ubicación del registro',
                        style: theme.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(detail, style: theme.textTheme.bodySmall),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            Wrap(
              spacing: 4,
              children: [
                TextButton.icon(
                  onPressed: () => _adjust(context, ref),
                  icon: const Icon(Icons.edit_location_alt_outlined),
                  label: const Text('Ver o ajustar en el mapa'),
                ),
                if (ajuste != null && gps != null)
                  TextButton.icon(
                    onPressed: () =>
                        ref.read(registroFormProvider.notifier).setAjuste(null),
                    icon: const Icon(Icons.gps_fixed_rounded),
                    label: const Text('Usar el GPS'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// Otro lugar de entrega: punto en el mapa y/o referencia.
class _OtherPlace extends ConsumerWidget {
  const _OtherPlace();

  Future<void> _pick(BuildContext context, WidgetRef ref) async {
    final s = ref.read(registroFormProvider);
    final here = s.registroPoint;
    final center = here == null ? _fallbackCenter : _mp(here);
    final current = s.aid.hasEntregaPoint
        ? MapPoint(s.aid.entregaLat!, s.aid.entregaLng!)
        : null;
    final picked = await openOfflineMap(
      context,
      MapArgs(
        center: center,
        pick: true,
        title: 'Lugar de entrega',
        initialPick: current,
        markers: [
          if (here != null)
            MapMarker(
              point: center,
              label: 'Registro',
              kind: MapMarkerKind.registro,
            ),
        ],
      ),
    );
    if (picked == null) return;
    ref
        .read(registroFormProvider.notifier)
        .updateAid(
          (a) => a.copyWith(entregaLat: picked.lat, entregaLng: picked.lng),
        );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    final a = ref.watch(registroFormProvider.select((s) => s.aid));
    final form = ref.read(registroFormProvider.notifier);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 4),
        if (a.hasEntregaPoint)
          Card(
            margin: EdgeInsets.zero,
            child: ListTile(
              leading: Icon(
                Icons.location_on_rounded,
                color: theme.colorScheme.error,
              ),
              title: const Text('Lugar de entrega marcado'),
              subtitle: Text(
                '${a.entregaLat!.toStringAsFixed(5)}, ${a.entregaLng!.toStringAsFixed(5)}',
              ),
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    tooltip: 'Cambiar en el mapa',
                    onPressed: () => _pick(context, ref),
                    icon: const Icon(Icons.edit_location_alt_outlined),
                  ),
                  IconButton(
                    tooltip: 'Quitar punto',
                    onPressed: () => form.updateAid(
                      (s) => s.copyWith(clearEntregaPoint: true),
                    ),
                    icon: const Icon(Icons.close_rounded),
                  ),
                ],
              ),
            ),
          )
        else
          OutlinedButton.icon(
            onPressed: () => _pick(context, ref),
            icon: const Icon(Icons.map_outlined),
            label: const Text('Marcar lugar de entrega en el mapa'),
          ),
        const SizedBox(height: 12),
        AppTextField(
          label: 'Referencia o dirección',
          initialValue: a.entregaRef,
          maxLines: 2,
          hint: 'Ej. Casa de la hermana, junto a la iglesia de La Florida',
          textCapitalization: TextCapitalization.sentences,
          onChanged: (v) => form.updateAid((s) => s.copyWith(entregaRef: v)),
        ),
      ],
    );
  }
}
