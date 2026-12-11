/// Opcion de una lista cerrada del formulario. `parent` enlaza parroquia -> canton.
final class Option {
  const Option(this.value, this.label, {this.parent});

  final String value;
  final String label;
  final String? parent;
}
