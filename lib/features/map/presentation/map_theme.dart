// Las capas del tema v4 no se exportan; se usan tal cual y solo se corrige el texto.
// ignore: implementation_imports
import 'package:vector_map_tiles_pmtiles/src/themes/v4/_package.dart' as v4;
import 'package:vector_map_tiles_pmtiles/vector_map_tiles_pmtiles.dart';
import 'package:vector_tile_renderer/vector_tile_renderer.dart' show Theme;

/// Tema claro de Protomaps v4 adaptado para funcionar sin internet y en español.
///
/// El tema original arma los nombres con expresiones `format` e `is-supported-script`
/// (y en ingles, `name:en`) que el renderizador de Flutter no soporta, asi que descartaba
/// todas las etiquetas. Aqui cada `text-field` pasa a "nombre en español o nombre local",
/// y `text-font` a una fuente fija. Tampoco se cargan los iconos (sprites), que vienen
/// de internet.
Theme buildOfflineMapTheme() =>
    ProtomapsThemes().build([for (final l in v4.themeLight) _fixLayer(l)]);

const _label = [
  'coalesce',
  ['get', 'name:es'],
  ['get', 'pgf:name'],
  ['get', 'name'],
];

Map<String, Object> _fixLayer(Map<String, Object> layer) {
  final layout = layer['layout'];
  if (layout is! Map || !layout.containsKey('text-field')) return layer;
  return {
    ...layer,
    'layout': {
      ...layout.cast<String, Object>(),
      'text-field': _label,
      'text-font': const ['Noto Sans Regular'],
    },
  };
}
