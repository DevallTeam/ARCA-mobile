import 'package:register_help_app/core/location/geo_fix.dart';
import 'package:register_help_app/features/records/domain/entities/aid_record.dart';
import 'package:register_help_app/features/records/domain/entities/record_sections.dart';
import 'package:register_help_app/features/records/presentation/forms/registro_form_state.dart';

String? _blankToNull(String s) => s.trim().isEmpty ? null : s.trim();

/// Convierte el estado (ya validado) en la entidad que se guarda. Es una funcion pura para poder probarla.
AidRecord buildRecordFromForm(
  RegistroFormState s, {
  required String id,
  required String deviceId,
  required String registrador,
  required String formVersion,
  required DateTime now,
  required GeoFix gps,
}) {
  final withMembers = s.hayMas.value == 'si';
  return AidRecord(
    id: id,
    deviceId: deviceId,
    registrador: _blankToNull(registrador),
    formVersion: formVersion,
    startedAt: s.startedAt,
    endedAt: now,
    createdAt: now,
    context: RecordContext(
      evento: s.context.evento.value,
      punto: s.context.punto.value,
      sitio: s.context.needsSitio ? _blankToNull(s.context.sitio) : null,
      canton: s.context.canton.value,
      parroquia: s.context.parroquia.value,
      comunidad: s.context.comunidad.value.trim(),
    ),
    head: s.head.toPerson(isHead: true),
    members: withMembers
        ? [for (final m in s.members) m.toPerson(isHead: false)]
        : const [],
    vivienda: Housing(
      danoViv: s.housing.danoViv.value,
      tenencia: _blankToNull(s.housing.tenencia),
      ubic: s.housing.ubic.value,
      bienes: s.housing.bienes,
      direccion: _blankToNull(s.housing.direccion),
    ),
    medioVida: Livelihood(
      medio: s.livelihood.medio.value,
      afMv: s.livelihood.afMv.value,
      perd: s.livelihood.asksLosses ? s.livelihood.perd : const [],
    ),
    nec: s.needs.nec.value,
    obs: _blankToNull(s.needs.obs),
    ayuda: AidGiven(
      organizacion: s.aid.recibio ? s.aid.organizacion.value.trim() : '',
      tipos: s.aid.tipos.value,
      detalle: s.aid.recibio ? _blankToNull(s.aid.detalle) : null,
    ),
    gps: gps,
    ubicacionAjustada: s.ajuste,
    entrega: DeliveryPlace(
      misma: s.aid.entregaMisma,
      lat: s.aid.entregaMisma ? null : s.aid.entregaLat,
      lng: s.aid.entregaMisma ? null : s.aid.entregaLng,
      referencia: s.aid.entregaMisma ? null : _blankToNull(s.aid.entregaRef),
    ),
  );
}
