import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';
import 'package:register_help_app/shared/forms/choice.dart';
import 'package:register_help_app/shared/forms/required_text.dart';

/// E. Necesidades inmediatas.
final class NeedsForm extends Equatable {
  const NeedsForm({
    this.nec = const MultiChoiceInput.pure(
      noneValue: 'ninguna',
      required: true,
    ),
    this.obs = '',
  });

  final MultiChoiceInput nec;
  final String obs;

  bool get isValid => Formz.validate([nec]);

  NeedsForm touched() => NeedsForm(nec: nec.dirtyWith(nec.value), obs: obs);

  NeedsForm copyWith({MultiChoiceInput? nec, String? obs}) =>
      NeedsForm(nec: nec ?? this.nec, obs: obs ?? this.obs);

  @override
  List<Object?> get props => [nec, obs];
}

/// F. Ayuda entregada (organizacion en texto libre) y lugar donde desea recibirla.
///
/// "No recibió ayuda" (`ninguna`) es excluyente y vuelve opcional la organizacion.
/// El lugar de entrega por defecto es la ubicacion actual; si no, se pide un punto en el
/// mapa o una referencia escrita.
final class AidForm extends Equatable {
  const AidForm({
    this.organizacion = const RequiredText.pure(),
    this.tipos = const MultiChoiceInput.pure(
      noneValue: 'ninguna',
      required: true,
    ),
    this.detalle = '',
    this.entregaMisma = true,
    this.entregaLat,
    this.entregaLng,
    this.entregaRef = '',
    this.entregaTouched = false,
  });

  final RequiredText organizacion;
  final MultiChoiceInput tipos;
  final String detalle;
  final bool entregaMisma;
  final double? entregaLat;
  final double? entregaLng;
  final String entregaRef;
  final bool entregaTouched;

  bool get recibio => !tipos.value.contains('ninguna');
  bool get hasEntregaPoint => entregaLat != null && entregaLng != null;
  bool get entregaValid =>
      entregaMisma || hasEntregaPoint || entregaRef.trim().isNotEmpty;

  /// El error del lugar de entrega se muestra solo tras intentar continuar.
  bool get showEntregaError => entregaTouched && !entregaValid;

  bool get isValid =>
      tipos.isValid && (!recibio || organizacion.isValid) && entregaValid;

  AidForm touched() => copyWith(
    organizacion: RequiredText.dirty(organizacion.value),
    tipos: tipos.dirtyWith(tipos.value),
    entregaTouched: true,
  );

  AidForm copyWith({
    RequiredText? organizacion,
    MultiChoiceInput? tipos,
    String? detalle,
    bool? entregaMisma,
    double? entregaLat,
    double? entregaLng,
    bool clearEntregaPoint = false,
    String? entregaRef,
    bool? entregaTouched,
  }) => AidForm(
    organizacion: organizacion ?? this.organizacion,
    tipos: tipos ?? this.tipos,
    detalle: detalle ?? this.detalle,
    entregaMisma: entregaMisma ?? this.entregaMisma,
    entregaLat: clearEntregaPoint ? null : (entregaLat ?? this.entregaLat),
    entregaLng: clearEntregaPoint ? null : (entregaLng ?? this.entregaLng),
    entregaRef: entregaRef ?? this.entregaRef,
    entregaTouched: entregaTouched ?? this.entregaTouched,
  );

  @override
  List<Object?> get props => [
    organizacion,
    tipos,
    detalle,
    entregaMisma,
    entregaLat,
    entregaLng,
    entregaRef,
    entregaTouched,
  ];
}
