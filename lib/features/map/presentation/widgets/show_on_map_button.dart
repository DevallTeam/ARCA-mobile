import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/features/map/domain/entities/map_entities.dart';
import 'package:register_help_app/features/map/presentation/open_map.dart';

/// Boton "Ver en el mapa": centra el mapa offline en la ubicacion del registro y, si hay,
/// muestra tambien el lugar de entrega y la lectura GPS original si se ajusto a mano. Sin ubicacion queda deshabilitado.
class ShowOnMapButton extends StatelessWidget {
  const ShowOnMapButton({
    super.key,
    required this.registro,
    this.entrega,
    this.gpsOriginal,
    this.title = 'Ubicación del registro',
  });

  final MapPoint? registro;
  final MapPoint? entrega;

  /// Lectura GPS real, solo si la ubicacion del registro se ajusto a mano.
  final MapPoint? gpsOriginal;
  final String title;

  @override
  Widget build(BuildContext context) {
    final point = registro;
    return OutlinedButton.icon(
      onPressed: point == null
          ? null
          : () => openOfflineMap(
              context,
              MapArgs(
                center: point,
                title: title,
                markers: [
                  MapMarker(
                    point: point,
                    label: 'Registro',
                    kind: MapMarkerKind.registro,
                  ),
                  if (gpsOriginal != null && gpsOriginal != point)
                    MapMarker(
                      point: gpsOriginal!,
                      label: 'GPS original',
                      kind: MapMarkerKind.gps,
                    ),
                  if (entrega != null && entrega != point)
                    MapMarker(
                      point: entrega!,
                      label: 'Entrega',
                      kind: MapMarkerKind.entrega,
                    ),
                ],
              ),
            ),
      icon: const Icon(Icons.map_outlined),
      label: Text(
        point == null
            ? 'Esperando ubicación GPS…'
            : 'Ver en el mapa (sin internet)',
      ),
    );
  }
}
