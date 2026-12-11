import 'package:equatable/equatable.dart';

final class RecordContext extends Equatable {
  const RecordContext({
    required this.evento,
    required this.punto,
    required this.canton,
    required this.parroquia,
    required this.comunidad,
    this.sitio,
  });

  final String evento;
  final String punto;
  final String? sitio;
  final String canton;
  final String parroquia;
  final String comunidad;

  @override
  List<Object?> get props => [
    evento,
    punto,
    sitio,
    canton,
    parroquia,
    comunidad,
  ];
}

final class Housing extends Equatable {
  const Housing({
    required this.danoViv,
    required this.ubic,
    this.tenencia,
    this.bienes = const [],
    this.direccion,
  });

  final String danoViv;
  final String? tenencia;
  final String ubic;
  final List<String> bienes;
  final String? direccion;

  @override
  List<Object?> get props => [danoViv, tenencia, ubic, bienes, direccion];
}

final class Livelihood extends Equatable {
  const Livelihood({
    required this.medio,
    required this.afMv,
    this.perd = const [],
  });

  final String medio;
  final String afMv;
  final List<String> perd;

  @override
  List<Object?> get props => [medio, afMv, perd];
}

/// Valor de `tipos` cuando la familia no recibio ayuda (excluyente con los demas).
const sinAyuda = 'ninguna';

/// Ayuda entregada por una organizacion (texto libre). Si no recibio, `tipos` es `['ninguna']`
/// y `organizacion` queda vacia.
final class AidGiven extends Equatable {
  const AidGiven({
    required this.organizacion,
    required this.tipos,
    this.detalle,
  });

  final String organizacion;
  final List<String> tipos;
  final String? detalle;

  bool get recibio => !tipos.contains(sinAyuda);

  @override
  List<Object?> get props => [organizacion, tipos, detalle];
}

/// Donde desea recibir la ayuda. `misma`: en el punto GPS del registro; si no, un punto
/// elegido en el mapa y/o una referencia escrita (al menos uno).
final class DeliveryPlace extends Equatable {
  const DeliveryPlace({
    required this.misma,
    this.lat,
    this.lng,
    this.referencia,
  });

  final bool misma;
  final double? lat;
  final double? lng;
  final String? referencia;

  bool get hasPoint => lat != null && lng != null;

  @override
  List<Object?> get props => [misma, lat, lng, referencia];
}

/// Punto que el registrador eligio a mano en el mapa para corregir la ubicacion del registro.
/// El GPS real se conserva aparte para poder auditarlo.
final class ManualPoint extends Equatable {
  const ManualPoint(this.lat, this.lng);

  final double lat;
  final double lng;

  @override
  List<Object?> get props => [lat, lng];
}
