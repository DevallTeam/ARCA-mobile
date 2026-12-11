import 'package:equatable/equatable.dart';
import 'package:register_help_app/core/location/geo_fix.dart';
import 'package:register_help_app/core/utils/household_rules.dart';
import 'package:register_help_app/features/records/domain/entities/person.dart';
import 'package:register_help_app/features/records/domain/entities/record_sections.dart';

/// Registro de ayuda completo. Es inmutable: solo se crea y se elimina, nunca se edita.
final class AidRecord extends Equatable {
  const AidRecord({
    required this.id,
    required this.deviceId,
    required this.formVersion,
    required this.startedAt,
    required this.endedAt,
    required this.createdAt,
    required this.context,
    required this.head,
    required this.members,
    required this.vivienda,
    required this.medioVida,
    required this.nec,
    required this.ayuda,
    required this.gps,
    this.registrador,
    this.obs,
    this.entrega,
    this.ubicacionAjustada,
  });

  final String id;
  final String deviceId;
  final String? registrador;
  final String formVersion;
  final DateTime startedAt;
  final DateTime endedAt;
  final DateTime createdAt;
  final RecordContext context;
  final Person head;
  final List<Person> members;
  final Housing vivienda;
  final Livelihood medioVida;
  final List<String> nec;
  final String? obs;
  final AidGiven ayuda;
  final GeoFix gps;

  /// Lugar donde desea recibir la ayuda (null en registros anteriores a este campo).
  final DeliveryPlace? entrega;

  /// Ubicacion corregida a mano en el mapa (null = se usa el GPS tal cual).
  final ManualPoint? ubicacionAjustada;

  /// Ubicacion efectiva del registro: la ajustada si existe, si no la del GPS.
  double get lat => ubicacionAjustada?.lat ?? gps.lat;
  double get lng => ubicacionAjustada?.lng ?? gps.lng;

  List<Person> get people => [head, ...members];
  int get nPersonas => people.length;
  String get idHogar => householdId(head.hasDoc ? head.docNum : '', id);
  String get clasif =>
      classify(vivienda.danoViv, medioVida.afMv, vivienda.bienes);
  int get menores5 => people.where((p) => p.edad < 5).length;
  int get menores18 => people.where((p) => p.edad < 18).length;
  int get mayores65 => people.where((p) => p.edad >= 65).length;

  @override
  List<Object?> get props => [
    id,
    deviceId,
    createdAt,
    head,
    members,
    context,
    vivienda,
    medioVida,
    nec,
    obs,
    ayuda,
    gps,
    entrega,
    ubicacionAjustada,
  ];
}
