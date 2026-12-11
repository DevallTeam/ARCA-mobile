import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:register_help_app/app/theme/app_colors.dart';
import 'package:register_help_app/features/map/domain/entities/map_entities.dart';

/// Pin con etiqueta: verde = ubicacion del registro, rojo = lugar de entrega,
/// gris = lectura GPS original (cuando la ubicacion se ajusto a mano).
Marker pinMarker(
  BuildContext context,
  MapPoint p,
  String label,
  MapMarkerKind kind,
) {
  final color = switch (kind) {
    MapMarkerKind.entrega => AppColors.danger,
    MapMarkerKind.registro => AppColors.seed,
    MapMarkerKind.gps => const Color(0xFF5F6B73),
  };
  return Marker(
    point: LatLng(p.lat, p.lng),
    width: 160,
    height: 72,
    alignment: Alignment.topCenter,
    child: _Pin(label: label, color: color, icon: Icons.location_on_rounded),
  );
}

/// Lugar encontrado con el buscador.
Marker placeMarker(BuildContext context, MapPoint p, String label) => Marker(
  point: LatLng(p.lat, p.lng),
  width: 160,
  height: 72,
  alignment: Alignment.topCenter,
  child: _Pin(
    label: label,
    color: const Color(0xFF1F7FA6),
    icon: Icons.place_rounded,
  ),
);

class _Pin extends StatelessWidget {
  const _Pin({required this.label, required this.color, required this.icon});

  final String label;
  final Color color;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
        Icon(icon, color: color, size: 40),
      ],
    );
  }
}
