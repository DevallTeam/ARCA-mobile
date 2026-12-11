import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/app/theme/app_colors.dart';
import 'package:register_help_app/core/catalog/catalog.dart';
import 'package:register_help_app/core/error/failure_mapper.dart';
import 'package:register_help_app/core/utils/date_format.dart';
import 'package:register_help_app/features/admin/domain/entities/admin_detail.dart';
import 'package:register_help_app/features/admin/presentation/providers/admin_providers.dart';
import 'package:register_help_app/features/map/domain/entities/map_entities.dart';
import 'package:register_help_app/features/map/presentation/widgets/show_on_map_button.dart';
import 'package:register_help_app/shared/widgets/app_card.dart';
import 'package:register_help_app/shared/widgets/app_states.dart';
import 'package:register_help_app/shared/widgets/key_value_row.dart';

/// Detalle de un registro. El panel es de solo lectura: no hay editar ni eliminar.
class AdminDetallePage extends ConsumerWidget {
  const AdminDetallePage({super.key, required this.id});

  final String id;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final detail = ref.watch(adminRecordProvider(id));
    return Scaffold(
      appBar: AppBar(title: const Text('Registro')),
      body: detail.when(
        loading: () => const AppLoading(),
        error: (e, _) => AppErrorView(
          message: failureMessage(e),
          onRetry: () => ref.invalidate(adminRecordProvider(id)),
        ),
        data: (d) => _Body(d: d),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({required this.d});

  final AdminRecordDetail d;

  @override
  Widget build(BuildContext context) {
    final created = DateTime.parse(d.text('createdAt'));
    final lat = d.number('lat');
    final lng = d.number('lng');
    final oLat = d.number('gpsLatOriginal');
    final oLng = d.number('gpsLngOriginal');
    final gpsOriginal =
        d.fields['ubicacionAjustada'] == true && oLat != null && oLng != null
        ? MapPoint(oLat.toDouble(), oLng.toDouble())
        : null;
    final recibio = d.fields['recibioAyuda'] as bool? ?? true;
    final eLat = d.number('entregaLat');
    final eLng = d.number('entregaLng');
    final entrega =
        d.fields['entregaMisma'] == false && eLat != null && eLng != null
        ? MapPoint(eLat.toDouble(), eLng.toDouble())
        : null;
    return ListView(
      // Margen extra para que el ultimo boton no quede bajo la barra de navegacion del sistema.
      padding: EdgeInsets.fromLTRB(
        16,
        8,
        16,
        32 + MediaQuery.paddingOf(context).bottom,
      ),
      children: [
        Row(
          children: [
            StatusPill(
              label: clasificacionLabels[d.text('clasif')] ?? d.text('clasif'),
              color: AppColors.classif(d.text('clasif')),
            ),
            const Spacer(),
            Text(
              'Solo lectura',
              style: Theme.of(context).textTheme.labelMedium,
            ),
          ],
        ),
        const SizedBox(height: 12),
        SectionCard(
          title: 'Ayuda entregada',
          icon: Icons.volunteer_activism_outlined,
          child: Column(
            children: [
              KeyValueRow('Recibió ayuda', recibio ? 'Sí' : 'No'),
              if (recibio) ...[
                KeyValueRow('Organización', d.text('organizacion')),
                KeyValueRow(
                  'Tipo',
                  labelsOf(ayudaOptions, d.list('ayudaTipos')),
                ),
                KeyValueRow('Detalle', d.text('ayudaDetalle')),
              ],
              KeyValueRow('Desea recibir en', _entregaText(d)),
              KeyValueRow('Fecha', formatDateTime(created)),
              KeyValueRow('Registró', d.text('registrador')),
              KeyValueRow('Código hogar', d.text('idHogar')),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SectionCard(
          title: 'Dónde',
          icon: Icons.place_outlined,
          child: Column(
            children: [
              KeyValueRow('Evento', labelOf(eventoOptions, d.text('evento'))),
              KeyValueRow('Lugar', labelOf(puntoOptions, d.text('punto'))),
              KeyValueRow('Sitio', d.text('sitio')),
              KeyValueRow('Cantón', labelOf(cantonOptions, d.text('canton'))),
              KeyValueRow(
                'Parroquia',
                labelOf(parroquiaOptions, d.text('parroquia')),
              ),
              KeyValueRow('Comunidad', d.text('comunidad')),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SectionCard(
          title: 'Personas (${d.persons.length})',
          icon: Icons.groups_outlined,
          child: Column(
            children: [
              for (final (i, p) in d.persons.indexed) ...[
                if (i > 0) const Divider(height: 20),
                _PersonRow(p: p),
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
                labelOf(danoVivOptions, d.text('danoViv')),
              ),
              KeyValueRow(
                'Tenencia',
                labelOf(tenenciaOptions, d.text('tenencia')),
              ),
              KeyValueRow('Duerme en', labelOf(ubicOptions, d.text('ubic'))),
              KeyValueRow(
                'Bienes perdidos',
                labelsOf(bienesOptions, d.list('bienes')),
              ),
              KeyValueRow('Actividad', labelOf(medioOptions, d.text('medio'))),
              KeyValueRow('Afectación', labelOf(afMvOptions, d.text('afMv'))),
              KeyValueRow('Necesidades', labelsOf(necOptions, d.list('nec'))),
              KeyValueRow('Observaciones', d.text('obs')),
            ],
          ),
        ),
        if (lat != null && lng != null) ...[
          const SizedBox(height: 12),
          SectionCard(
            title: 'Ubicación',
            icon: Icons.my_location,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                KeyValueRow(
                  'Coordenadas',
                  '${lat.toStringAsFixed(6)}, ${lng.toStringAsFixed(6)}',
                ),
                if (gpsOriginal != null) ...[
                  const KeyValueRow('Origen', 'Ajustada a mano en el mapa'),
                  KeyValueRow(
                    'GPS original',
                    '${gpsOriginal.lat.toStringAsFixed(6)}, ${gpsOriginal.lng.toStringAsFixed(6)}',
                  ),
                ],
                KeyValueRow(
                  'Precisión',
                  d.number('gpsAccuracy') == null
                      ? ''
                      : '±${d.number('gpsAccuracy')!.round()} m',
                ),
                const SizedBox(height: 8),
                ShowOnMapButton(
                  registro: MapPoint(lat.toDouble(), lng.toDouble()),
                  gpsOriginal: gpsOriginal,
                  entrega: entrega,
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _PersonRow extends StatelessWidget {
  const _PersonRow({required this.p});

  final AdminPerson p;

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
                p.nombres,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
            if (p.ayudasRecibidas > 1)
              StatusPill(
                label: 'Ayuda ×${p.ayudasRecibidas}',
                color: AppColors.danger,
                icon: Icons.repeat,
              )
            else if (p.vecesRegistrado > 1)
              StatusPill(
                label: 'Registro ×${p.vecesRegistrado}',
                color: AppColors.warning,
                icon: Icons.content_copy_rounded,
              ),
            if (p.position == 0) ...[
              const SizedBox(width: 6),
              const StatusPill(label: 'Jefe/a', color: AppColors.seed),
            ],
          ],
        ),
        KeyValueRow(
          'Documento',
          p.docNum.isEmpty
              ? 'Sin documento'
              : '${labelOf(docOptions, p.docTipo)} ${p.docNum}${p.cedOk == false ? ' (verificador no válido)' : ''}',
        ),
        KeyValueRow(
          'Edad / sexo',
          '${p.edad} años · ${labelOf(sexoOptions, p.sexo)}',
        ),
        KeyValueRow('Condiciones', labelsOf(condOptions, p.cond)),
        KeyValueRow('Situación', labelOf(estadoOptions, p.estado)),
        KeyValueRow('Celular', p.celular ?? ''),
      ],
    );
  }
}

String _entregaText(AdminRecordDetail d) {
  final misma = d.fields['entregaMisma'] as bool?;
  if (misma == null) return '';
  if (misma) return 'El mismo lugar del registro';
  return [
    if (d.number('entregaLat') != null) 'Punto en el mapa',
    if (d.text('entregaReferencia').isNotEmpty) d.text('entregaReferencia'),
  ].join(' · ');
}
