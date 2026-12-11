import 'package:register_help_app/core/catalog/catalog_data.dart';
import 'package:register_help_app/core/catalog/option.dart';

export 'package:register_help_app/core/catalog/catalog_data.dart';
export 'package:register_help_app/core/catalog/option.dart';

/// Etiqueta legible de un valor en una lista; si no existe devuelve el valor.
String labelOf(List<Option> list, String? value) {
  if (value == null || value.isEmpty) return '';
  for (final o in list) {
    if (o.value == value) return o.label;
  }
  return value;
}

String labelsOf(List<Option> list, Iterable<String> values) =>
    values.map((v) => labelOf(list, v)).join(', ');

/// Parroquias de un canton, en orden alfabetico.
List<Option> parroquiasDe(String? canton) =>
    parroquiaOptions.where((p) => p.parent == canton).toList();

const clasificacionLabels = {
  'damnificado': 'Damnificado',
  'afectado': 'Afectado',
  'sin_afectacion': 'Sin afectación',
};
