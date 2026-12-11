import 'package:flutter_test/flutter_test.dart';
import 'package:register_help_app/features/map/data/place_search.dart';

void main() {
  test(
    'la consulta del usuario se vuelve segura para FTS5 (sin tildes, prefijos)',
    () {
      expect(
        PlaceSearch.toMatchQuery('  Hospital Verdí '),
        '"hospital"* "verdi"*',
      );
      expect(PlaceSearch.toMatchQuery('Abdón "OR" -x'), '"abdon"* "or"* "x"*');
      expect(PlaceSearch.toMatchQuery('  ¿? '), isNull);
    },
  );

  test(
    'busca en el indice empaquetado con el SQLite de la app (sqlite3mc + FTS5)',
    () {
      final search = PlaceSearch('assets/map/manabi_places.sqlite');
      addTearDown(search.close);
      expect(search.search('portoviejo').first.name, 'Portoviejo');
      expect(search.search('pedernal').first.name, 'Pedernales');
      final calderon = search.search('calderon');
      expect(calderon.map((p) => p.name), contains('Abdón Calderón'));
      expect(search.search('zzzzqx'), isEmpty);
    },
  );
}
