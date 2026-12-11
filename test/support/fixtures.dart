import 'package:register_help_app/core/location/geo_fix.dart';
import 'package:register_help_app/features/records/domain/entities/aid_record.dart';
import 'package:register_help_app/features/records/domain/entities/person.dart';
import 'package:register_help_app/features/records/domain/entities/record_sections.dart';

const testDevice = '11111111-1111-4111-8111-111111111111';

String testId(int n) =>
    '00000000-0000-4000-8000-${n.toString().padLeft(12, '0')}';

AidRecord buildRecord({
  int n = 1,
  String docNum = '1710034065',
  String org = 'Cruz Roja',
  List<Person> members = const [],
  String canton = '1301',
  DateTime? createdAt,
  String? id,
  String? deviceId,
  AidGiven? ayuda,
  DeliveryPlace? entrega,
  ManualPoint? ubicacionAjustada,
}) {
  final at = createdAt ?? DateTime(2026, 12, 9, 10, n % 60);
  return AidRecord(
    id: id ?? testId(n),
    deviceId: deviceId ?? testDevice,
    registrador: 'Ana',
    formVersion: '1.0.0',
    startedAt: at.subtract(const Duration(minutes: 5)),
    endedAt: at,
    createdAt: at,
    context: RecordContext(
      evento: 'inundacion',
      punto: 'vivienda',
      canton: canton,
      parroquia: '130150',
      comunidad: 'Centro',
    ),
    head: Person(
      docTipo: 'cedula',
      docNum: docNum,
      nombres: 'Maria Perez $n',
      edad: 34,
      sexo: 'mujer',
      cond: const ['ninguna'],
      celular: '0991234567',
    ),
    members: members,
    vivienda: const Housing(
      danoViv: 'parcial',
      ubic: 'vivienda',
      bienes: ['ropa'],
    ),
    medioVida: const Livelihood(
      medio: 'comercio',
      afMv: 'parcial',
      perd: ['local'],
    ),
    nec: const ['alimentos'],
    ayuda:
        ayuda ??
        AidGiven(
          organizacion: org,
          tipos: const ['alimentos'],
          detalle: '1 kit',
        ),
    gps: GeoFix(lat: -1.05, lng: -80.45, accuracy: 10, capturedAt: at),
    entrega: entrega,
    ubicacionAjustada: ubicacionAjustada,
  );
}
