import 'package:register_help_app/core/utils/text_utils.dart';
import 'package:register_help_app/features/map/domain/entities/map_entities.dart';
import 'package:sqlite3/sqlite3.dart';

/// Busqueda de lugares sin internet sobre el indice FTS5 generado por
/// `tool/map/build_search_index.py`. Ignora tildes y acepta palabras incompletas.
class PlaceSearch {
  PlaceSearch(String path) : _db = sqlite3.open(path, mode: OpenMode.readOnly);

  final Database _db;

  List<Place> search(String query, {int limit = 30}) {
    final match = toMatchQuery(query);
    if (match == null) return const [];
    final rows = _db.select(
      'SELECT p.name, p.kind, p.lat, p.lng FROM places_fts f '
      'JOIN places p ON p.id = f.rowid WHERE places_fts MATCH ? '
      'ORDER BY p.rank, length(p.name) LIMIT ?',
      [match, limit],
    );
    return [
      for (final r in rows)
        Place(
          name: r['name'] as String,
          kind: r['kind'] as String,
          lat: (r['lat'] as num).toDouble(),
          lng: (r['lng'] as num).toDouble(),
        ),
    ];
  }

  void close() => _db.close();

  /// "Hosp verdi" -> `"hosp"* "verdi"*`. Cada palabra entre comillas para que la sintaxis
  /// de FTS5 (AND, OR, -, comillas) escrita por el usuario no rompa la consulta.
  static String? toMatchQuery(String query) {
    final words = normalizeText(query)
        .split(RegExp(r'[^a-z0-9]+'))
        .where((w) => w.isNotEmpty)
        .take(6)
        .toList();
    if (words.isEmpty) return null;
    return words.map((w) => '"$w"*').join(' ');
  }
}
