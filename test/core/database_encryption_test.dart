import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:register_help_app/core/database/app_database.dart';

void main() {
  late Directory dir;
  late File file;

  setUp(() {
    dir = Directory.systemTemp.createTempSync('enc_test');
    file = File('${dir.path}/test.db');
  });
  tearDown(() => dir.deleteSync(recursive: true));

  AppDatabase open(String? key) => AppDatabase(
    NativeDatabase(
      file,
      setup: (db) {
        if (key != null) db.execute("PRAGMA key = '$key';");
      },
    ),
  );

  test('la base se cifra con la llave y no se puede leer sin ella', () async {
    final db = open('llave-secreta-123');
    await db.setKv('dato', 'cedula 1710034065');
    await db.close();

    // El archivo no contiene el texto en claro.
    final bytes = file.readAsBytesSync();
    expect(String.fromCharCodes(bytes).contains('1710034065'), isFalse);

    // Con la llave correcta se lee.
    final ok = open('llave-secreta-123');
    expect(await ok.getKv('dato'), 'cedula 1710034065');
    await ok.close();

    // Sin llave o con otra, falla.
    final noKey = open(null);
    await expectLater(noKey.getKv('dato'), throwsA(anything));
    await noKey.close();
    final wrong = open('otra');
    await expectLater(wrong.getKv('dato'), throwsA(anything));
    await wrong.close();
  });

  test(
    'SQLite3 Multiple Ciphers esta cargado (PRAGMA cipher responde)',
    () async {
      final db = open('k');
      final rows = await db.customSelect('PRAGMA cipher;').get();
      expect(rows, isNotEmpty);
      await db.close();
    },
  );

  test('tablas existen', () async {
    final db = open('k');
    expect(await db.select(db.localRecords).get(), isEmpty);
    await db.close();
  });
}
