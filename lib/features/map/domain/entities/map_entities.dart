import 'package:equatable/equatable.dart';

/// Lugar del indice de busqueda offline (OpenStreetMap).
final class Place extends Equatable {
  const Place({
    required this.name,
    required this.kind,
    required this.lat,
    required this.lng,
  });

  final String name;

  /// Tipo legible: Ciudad, Recinto, Calle, Escuela...
  final String kind;
  final double lat;
  final double lng;

  @override
  List<Object?> get props => [name, kind, lat, lng];
}

/// Punto elegido o mostrado en el mapa.
final class MapPoint extends Equatable {
  const MapPoint(this.lat, this.lng);

  final double lat;
  final double lng;

  @override
  List<Object?> get props => [lat, lng];
}

/// `gps` = lectura GPS original cuando la ubicacion del registro se ajusto a mano.
enum MapMarkerKind { registro, entrega, gps }

final class MapMarker extends Equatable {
  const MapMarker({
    required this.point,
    required this.label,
    required this.kind,
  });

  final MapPoint point;
  final String label;
  final MapMarkerKind kind;

  @override
  List<Object?> get props => [point, label, kind];
}

/// Argumentos de la pantalla del mapa.
/// - Ver: `pick: false`, marcadores a mostrar.
/// - Elegir: `pick: true`; devuelve el [MapPoint] tocado al confirmar.
final class MapArgs extends Equatable {
  const MapArgs({
    required this.center,
    this.markers = const [],
    this.pick = false,
    this.title = 'Mapa',
    this.initialPick,
    this.pickLabel = 'Lugar de entrega',
    this.pickKind = MapMarkerKind.entrega,
    this.pickHint = 'Toca el mapa donde desea recibir la ayuda',
  });

  final MapPoint center;
  final List<MapMarker> markers;
  final bool pick;
  final String title;
  final MapPoint? initialPick;

  /// Etiqueta, color e indicacion del punto que se esta eligiendo.
  final String pickLabel;
  final MapMarkerKind pickKind;
  final String pickHint;

  @override
  List<Object?> get props => [
    center,
    markers,
    pick,
    title,
    initialPick,
    pickLabel,
    pickKind,
    pickHint,
  ];
}
