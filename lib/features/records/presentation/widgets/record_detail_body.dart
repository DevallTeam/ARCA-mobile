import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/app/theme/app_colors.dart';
import 'package:register_help_app/core/catalog/catalog.dart';
import 'package:register_help_app/core/utils/date_format.dart';
import 'package:register_help_app/features/map/domain/entities/map_entities.dart';
import 'package:register_help_app/features/map/presentation/widgets/show_on_map_button.dart';
import 'package:register_help_app/features/records/domain/entities/aid_record.dart';
import 'package:register_help_app/features/records/domain/entities/record_sections.dart';
import 'package:register_help_app/features/records/domain/entities/person.dart';
import 'package:register_help_app/shared/widgets/app_card.dart';
import 'package:register_help_app/shared/widgets/key_value_row.dart';

/// Detalle de solo lectura de un registro.
class RecordDetailBody extends StatelessWidget {
  const RecordDetailBody({super.key, required this.record, this.header});

  final AidRecord record;
  final Widget? header;

  @override
  Widget build(BuildContext context) {
    final r = record;
    return ListView(
      // Margen extra para que el ultimo boton no quede bajo la barra de navegacion del sistema.
      padding: EdgeInsets.fromLTRB(
        16,
        8,
        16,
        32 + MediaQuery.paddingOf(context).bottom,
      ),
      children: [
        if (header != null) ...[header!, const SizedBox(height: 12)],
        SectionCard(
          title: 'Ayuda entregada',
          icon: Icons.volunteer_activism_outlined,
          child: Column(
            children: [
              KeyValueRow('Recibió ayuda', r.ayuda.recibio ? 'Sí' : 'No'),
              if (r.ayuda.recibio) ...[
                KeyValueRow('Organización', r.ayuda.organizacion),
                KeyValueRow('Tipo', labelsOf(ayudaOptions, r.ayuda.tipos)),
                KeyValueRow('Detalle', r.ayuda.detalle ?? ''),
              ],
              KeyValueRow('Desea recibir en', deliveryText(r.entrega)),
              KeyValueRow('Fecha', formatDateTime(r.createdAt)),
              KeyValueRow('Registró', r.registrador ?? ''),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SectionCard(
          title: 'Dónde',
          icon: Icons.place_outlined,
          child: Column(
            children: [
              KeyValueRow('Evento', labelOf(eventoOptions, r.context.evento)),
              KeyValueRow('Lugar', labelOf(puntoOptions, r.context.punto)),
              KeyValueRow('Sitio', r.context.sitio ?? ''),
              KeyValueRow('Cantón', labelOf(cantonOptions, r.context.canton)),
              KeyValueRow(
                'Parroquia',
                labelOf(parroquiaOptions, r.context.parroquia),
              ),
              KeyValueRow('Comunidad', r.context.comunidad),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SectionCard(
          title: 'Personas (${r.nPersonas})',
          icon: Icons.groups_outlined,
          child: Column(
            children: [
              for (final (i, p) in r.people.indexed) ...[
                if (i > 0) const Divider(height: 20),
                _PersonTile(person: p, isHead: i == 0),
              ],
            ],
          ),
        ),
        const SizedBox(height: 12),
        SectionCard(
          title: 'Vivienda y medio de vida',
          icon: Icons.house_outlined,
          child: Column(
            children: [
              KeyValueRow(
                'Vivienda',
                labelOf(danoVivOptions, r.vivienda.danoViv),
              ),
              KeyValueRow(
                'Tenencia',
                labelOf(tenenciaOptions, r.vivienda.tenencia),
              ),
              KeyValueRow('Duerme en', labelOf(ubicOptions, r.vivienda.ubic)),
              KeyValueRow(
                'Bienes perdidos',
                labelsOf(bienesOptions, r.vivienda.bienes),
              ),
              KeyValueRow('Referencia', r.vivienda.direccion ?? ''),
              KeyValueRow(
                'Actividad',
                labelOf(medioOptions, r.medioVida.medio),
              ),
              KeyValueRow('Afectación', labelOf(afMvOptions, r.medioVida.afMv)),
              KeyValueRow('Pérdidas', labelsOf(perdOptions, r.medioVida.perd)),
              KeyValueRow('Necesidades', labelsOf(necOptions, r.nec)),
              KeyValueRow('Observaciones', r.obs ?? ''),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SectionCard(
          title: 'Ubicación',
          icon: Icons.my_location,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              KeyValueRow(
                'Coordenadas',
                '${r.lat.toStringAsFixed(6)}, ${r.lng.toStringAsFixed(6)}',
              ),
              if (r.ubicacionAjustada != null) ...[
                const KeyValueRow('Origen', 'Ajustada a mano en el mapa'),
                KeyValueRow(
                  'GPS original',
                  '${r.gps.lat.toStringAsFixed(6)}, ${r.gps.lng.toStringAsFixed(6)}',
                ),
              ],
              KeyValueRow(
                'Precisión',
                r.gps.accuracy == null ? '' : '±${r.gps.accuracy!.round()} m',
              ),
              KeyValueRow('Capturada', formatDateTime(r.gps.capturedAt)),
              if (r.gps.mocked)
                const KeyValueRow('Aviso', 'Ubicación simulada'),
              const SizedBox(height: 8),
              ShowOnMapButton(
                registro: MapPoint(r.lat, r.lng),
                gpsOriginal: r.ubicacionAjustada == null
                    ? null
                    : MapPoint(r.gps.lat, r.gps.lng),
                entrega: deliveryPoint(r.entrega),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PersonTile extends StatelessWidget {
  const _PersonTile({required this.person, required this.isHead});

  final Person person;
  final bool isHead;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                person.nombres,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            if (isHead)
              const StatusPill(label: 'Jefe/a', color: AppColors.seed),
          ],
        ),
        KeyValueRow(
          'Documento',
          person.hasDoc
              ? '${labelOf(docOptions, person.docTipo)} ${person.docNum}'
              : 'Sin documento',
        ),
        KeyValueRow(
          'Edad / sexo',
          '${person.edad} años · ${labelOf(sexoOptions, person.sexo)}',
        ),
        KeyValueRow('Condiciones', labelsOf(condOptions, person.cond)),
        KeyValueRow('Situación', labelOf(estadoOptions, person.estado)),
        KeyValueRow('Celular', person.celular ?? ''),
      ],
    );
  }
}

/// Texto del lugar de entrega para el detalle (vacio en registros anteriores al campo).
String deliveryText(DeliveryPlace? e) {
  if (e == null) return '';
  if (e.misma) return 'El mismo lugar del registro';
  return [
    if (e.hasPoint) 'Punto en el mapa',
    if ((e.referencia ?? '').trim().isNotEmpty) e.referencia!.trim(),
  ].join(' · ');
}

MapPoint? deliveryPoint(DeliveryPlace? e) =>
    e == null || e.misma || !e.hasPoint ? null : MapPoint(e.lat!, e.lng!);
