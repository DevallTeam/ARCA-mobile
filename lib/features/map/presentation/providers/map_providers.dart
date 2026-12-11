import 'package:flutter/foundation.dart';
import 'package:register_help_app/features/map/data/map_files.dart';
import 'package:register_help_app/features/map/data/place_search.dart';
import 'package:register_help_app/features/map/domain/entities/map_entities.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:vector_map_tiles_pmtiles/vector_map_tiles_pmtiles.dart';

part 'map_providers.g.dart';

/// Copia (una vez) los archivos del mapa a la carpeta de la app.
@Riverpod(keepAlive: true)
Future<MapFiles> mapFiles(Ref ref) => MapFiles.ensure();

/// Teselas vectoriales de Manabi desde el archivo local: no usa internet.
@Riverpod(keepAlive: true)
Future<PmTilesVectorTileProvider> mapTiles(Ref ref) async {
  final files = await ref.watch(mapFilesProvider.future);
  final provider = await PmTilesVectorTileProvider.fromSource(files.tilesPath);
  debugPrint(
    '[MAPA] teselas listas: zoom ${provider.minimumZoom}-${provider.maximumZoom}',
  );
  return provider;
}

@Riverpod(keepAlive: true)
Future<PlaceSearch> placeSearch(Ref ref) async {
  final files = await ref.watch(mapFilesProvider.future);
  final search = PlaceSearch(files.placesPath);
  ref.onDispose(search.close);
  return search;
}

/// Resultados para el texto escrito (vacio si tiene menos de 2 letras).
@riverpod
Future<List<Place>> placeResults(Ref ref, String query) async {
  if (query.trim().length < 2) return const [];
  final search = await ref.watch(placeSearchProvider.future);
  return search.search(query);
}
