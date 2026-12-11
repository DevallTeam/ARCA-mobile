import 'package:register_help_app/core/location/geo_fix.dart';
import 'package:register_help_app/features/records/domain/entities/aid_record.dart';
import 'package:register_help_app/features/records/domain/entities/person.dart';
import 'package:register_help_app/features/records/domain/entities/record_sections.dart';

/// DTO: el JSON es identico al que valida el backend (`recordSchema`).
/// El servidor exige zona horaria: siempre UTC (`...Z`).
String _iso(DateTime d) => d.toUtc().toIso8601String();

abstract final class AidRecordModel {
  static Map<String, Object?> toJson(AidRecord r) => {
    'id': r.id,
    'deviceId': r.deviceId,
    'registrador': r.registrador,
    'formVersion': r.formVersion,
    'startedAt': _iso(r.startedAt),
    'endedAt': _iso(r.endedAt),
    'createdAt': _iso(r.createdAt),
    'consent': 'si',
    'context': {
      'evento': r.context.evento,
      'punto': r.context.punto,
      'sitio': r.context.sitio,
      'canton': r.context.canton,
      'parroquia': r.context.parroquia,
      'comunidad': r.context.comunidad,
    },
    'head': _person(r.head),
    'hayMas': r.members.isEmpty ? 'no' : 'si',
    'members': r.members.map(_person).toList(),
    'vivienda': {
      'danoViv': r.vivienda.danoViv,
      'tenencia': r.vivienda.tenencia,
      'ubic': r.vivienda.ubic,
      'bienes': r.vivienda.bienes,
      'direccion': r.vivienda.direccion,
    },
    'medioVida': {
      'medio': r.medioVida.medio,
      'afMv': r.medioVida.afMv,
      'perd': r.medioVida.perd,
    },
    'necesidades': {'nec': r.nec, 'obs': r.obs},
    'ayuda': {
      'organizacion': r.ayuda.recibio ? r.ayuda.organizacion : null,
      'tipos': r.ayuda.tipos,
      'detalle': r.ayuda.recibio ? r.ayuda.detalle : null,
    },
    'entrega': switch (r.entrega) {
      null => null,
      final e => {
        'mismaUbicacion': e.misma,
        'lat': e.misma ? null : e.lat,
        'lng': e.misma ? null : e.lng,
        'referencia': e.misma ? null : e.referencia,
      },
    },
    'ubicacionAjustada': switch (r.ubicacionAjustada) {
      null => null,
      final p => {'lat': p.lat, 'lng': p.lng},
    },
    'gps': {
      'lat': r.gps.lat,
      'lng': r.gps.lng,
      'accuracy': r.gps.accuracy,
      'capturedAt': _iso(r.gps.capturedAt),
      'mocked': r.gps.mocked,
    },
  };

  static Map<String, Object?> _person(Person p) => {
    'docTipo': p.docTipo,
    'docNum': p.docTipo == 'sin_doc' ? '' : p.docNum,
    'nombres': p.nombres,
    'edad': p.edad,
    'sexo': p.sexo,
    'cond': p.cond,
    'celular': p.celular,
    'estado': p.estado,
  };

  static AidRecord fromJson(Map<String, dynamic> j) {
    final ctx = j['context'] as Map<String, dynamic>;
    final viv = j['vivienda'] as Map<String, dynamic>;
    final mv = j['medioVida'] as Map<String, dynamic>;
    final nec = j['necesidades'] as Map<String, dynamic>;
    final ay = j['ayuda'] as Map<String, dynamic>;
    final gps = j['gps'] as Map<String, dynamic>;
    final ent = j['entrega'] as Map<String, dynamic>?;
    final adj = j['ubicacionAjustada'] as Map<String, dynamic>?;
    return AidRecord(
      id: j['id'] as String,
      deviceId: j['deviceId'] as String,
      registrador: j['registrador'] as String?,
      formVersion: j['formVersion'] as String,
      startedAt: DateTime.parse(j['startedAt'] as String),
      endedAt: DateTime.parse(j['endedAt'] as String),
      createdAt: DateTime.parse(j['createdAt'] as String),
      context: RecordContext(
        evento: ctx['evento'] as String,
        punto: ctx['punto'] as String,
        sitio: ctx['sitio'] as String?,
        canton: ctx['canton'] as String,
        parroquia: ctx['parroquia'] as String,
        comunidad: ctx['comunidad'] as String,
      ),
      head: _personFrom(j['head'] as Map<String, dynamic>),
      members: [
        for (final m in (j['members'] as List<dynamic>))
          _personFrom(m as Map<String, dynamic>),
      ],
      vivienda: Housing(
        danoViv: viv['danoViv'] as String,
        tenencia: viv['tenencia'] as String?,
        ubic: viv['ubic'] as String,
        bienes: _strings(viv['bienes']),
        direccion: viv['direccion'] as String?,
      ),
      medioVida: Livelihood(
        medio: mv['medio'] as String,
        afMv: mv['afMv'] as String,
        perd: _strings(mv['perd']),
      ),
      nec: _strings(nec['nec']),
      obs: nec['obs'] as String?,
      ayuda: AidGiven(
        organizacion: ay['organizacion'] as String? ?? '',
        tipos: _strings(ay['tipos']),
        detalle: ay['detalle'] as String?,
      ),
      gps: GeoFix(
        lat: (gps['lat'] as num).toDouble(),
        lng: (gps['lng'] as num).toDouble(),
        accuracy: (gps['accuracy'] as num?)?.toDouble(),
        capturedAt: DateTime.parse(gps['capturedAt'] as String),
        mocked: gps['mocked'] as bool? ?? false,
      ),
      entrega: ent == null
          ? null
          : DeliveryPlace(
              misma: ent['mismaUbicacion'] as bool,
              lat: (ent['lat'] as num?)?.toDouble(),
              lng: (ent['lng'] as num?)?.toDouble(),
              referencia: ent['referencia'] as String?,
            ),
      ubicacionAjustada: adj == null
          ? null
          : ManualPoint(
              (adj['lat'] as num).toDouble(),
              (adj['lng'] as num).toDouble(),
            ),
    );
  }

  static Person _personFrom(Map<String, dynamic> p) => Person(
    docTipo: p['docTipo'] as String,
    docNum: p['docNum'] as String? ?? '',
    nombres: p['nombres'] as String,
    edad: (p['edad'] as num).toInt(),
    sexo: p['sexo'] as String,
    cond: _strings(p['cond']),
    celular: p['celular'] as String?,
    estado: p['estado'] as String?,
  );

  static List<String> _strings(Object? v) => [
    for (final e in (v as List<dynamic>? ?? const [])) e as String,
  ];
}
