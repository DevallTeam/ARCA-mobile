import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

/// Archivos del mapa offline de Manabi, empaquetados en el APK (`assets/map/`).
///
/// El lector de PMTiles y SQLite necesitan un archivo real (acceso aleatorio), asi que se
/// copian una sola vez a la carpeta privada de la app. Cambia [dataVersion] al regenerar
/// los archivos (`tool/map/`) para que se vuelvan a copiar.
class MapFiles {
  const MapFiles({required this.tilesPath, required this.placesPath});

  static const dataVersion = '20261211';
  static const _tilesAsset = 'assets/map/manabi.pmtiles';
  static const _placesAsset = 'assets/map/manabi_places.sqlite';

  final String tilesPath;
  final String placesPath;

  static Future<MapFiles> ensure() async {
    final base = await getApplicationSupportDirectory();
    final dir = Directory(p.join(base.path, 'map', dataVersion));
    if (!dir.existsSync()) {
      // Borra versiones anteriores para no acumular espacio.
      final parent = Directory(p.join(base.path, 'map'));
      if (parent.existsSync()) await parent.delete(recursive: true);
      await dir.create(recursive: true);
    }
    final tiles = await _copy(_tilesAsset, p.join(dir.path, 'manabi.pmtiles'));
    final places = await _copy(_placesAsset, p.join(dir.path, 'places.sqlite'));
    return MapFiles(tilesPath: tiles, placesPath: places);
  }

  static Future<String> _copy(String asset, String target) async {
    final file = File(target);
    if (file.existsSync() && file.lengthSync() > 0) return target;
    final data = await rootBundle.load(asset);
    // Se escribe a un temporal y se renombra: si la app se cierra a medias no queda un archivo roto.
    final tmp = File('$target.part');
    await tmp.writeAsBytes(
      data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes),
      flush: true,
    );
    await tmp.rename(target);
    return target;
  }
}
