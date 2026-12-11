import 'package:flutter_test/flutter_test.dart';
import 'package:register_help_app/features/records/data/models/aid_record_model.dart';
import 'package:register_help_app/features/records/domain/entities/record_sections.dart';

import '../../support/fixtures.dart';

void main() {
  test('las fechas se serializan en UTC con zona (el servidor rechaza fechas sin zona)', () {
    final json = AidRecordModel.toJson(buildRecord());
    for (final k in ['startedAt', 'endedAt', 'createdAt']) {
      expect(json[k], matches(RegExp(r'Z$')), reason: k);
    }
    expect((json['gps']! as Map)['capturedAt'], matches(RegExp(r'Z$')));
  });

  test('ida y vuelta conserva el registro', () {
    final r = buildRecord(n: 3);
    final back = AidRecordModel.fromJson(AidRecordModel.toJson(r));
    expect(back.id, r.id);
    expect(back.head, r.head);
    expect(back.createdAt.toUtc(), r.createdAt.toUtc());
    expect(back.ayuda, r.ayuda);
    expect(back.gps.lat, r.gps.lat);
  });

  test('sin documento no se envia numero', () {
    final json = AidRecordModel.toJson(buildRecord(docNum: ''));
    expect((json['head']! as Map)['docNum'], '');
  });

  test('sin ayuda: organizacion y detalle van nulos y "ninguna" sola', () {
    final json = AidRecordModel.toJson(
      buildRecord(
        ayuda: const AidGiven(
          organizacion: 'X',
          tipos: ['ninguna'],
          detalle: 'y',
        ),
      ),
    );
    expect(json['ayuda'], {
      'organizacion': null,
      'tipos': ['ninguna'],
      'detalle': null,
    });
  });

  test(
    'lugar de entrega: el mismo no envia punto; otro lugar ida y vuelta',
    () {
      final misma = AidRecordModel.toJson(
        buildRecord(
          entrega: const DeliveryPlace(
            misma: true,
            lat: 1,
            lng: 2,
            referencia: 'z',
          ),
        ),
      );
      expect(misma['entrega'], {
        'mismaUbicacion': true,
        'lat': null,
        'lng': null,
        'referencia': null,
      });
      const otro = DeliveryPlace(
        misma: false,
        lat: -1.06,
        lng: -80.46,
        referencia: 'Casa de la hermana',
      );
      final back = AidRecordModel.fromJson(
        AidRecordModel.toJson(buildRecord(entrega: otro)),
      );
      expect(back.entrega, otro);
      // Registros guardados antes de este campo no lo traen.
      expect(
        AidRecordModel.fromJson(AidRecordModel.toJson(buildRecord())).entrega,
        isNull,
      );
    },
  );

  test('ubicacion ajustada: ida y vuelta y la efectiva gana al GPS', () {
    final r = buildRecord(ubicacionAjustada: const ManualPoint(-1.05, -80.45));
    final json = AidRecordModel.toJson(r);
    expect(json['ubicacionAjustada'], {'lat': -1.05, 'lng': -80.45});
    final back = AidRecordModel.fromJson(json);
    expect(back.ubicacionAjustada, const ManualPoint(-1.05, -80.45));
    expect(back.lat, -1.05);
    expect(back.gps.lat, r.gps.lat);
    final sin = AidRecordModel.fromJson(AidRecordModel.toJson(buildRecord()));
    expect(sin.ubicacionAjustada, isNull);
    expect(sin.lat, sin.gps.lat);
  });
}
