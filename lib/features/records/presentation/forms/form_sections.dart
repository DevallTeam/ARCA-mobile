import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';
import 'package:register_help_app/shared/forms/choice.dart';
import 'package:register_help_app/shared/forms/required_text.dart';

/// A. Donde se registra.
final class ContextForm extends Equatable {
  const ContextForm({
    this.evento = const Choice.pure(),
    this.punto = const Choice.pure(),
    this.sitio = '',
    this.canton = const Choice.pure(),
    this.parroquia = const Choice.pure(),
    this.comunidad = const RequiredText.pure(),
  });

  final Choice evento;
  final Choice punto;
  final String sitio;
  final Choice canton;
  final Choice parroquia;
  final RequiredText comunidad;

  bool get isValid =>
      Formz.validate([evento, punto, canton, parroquia, comunidad]);
  bool get needsSitio => punto.value == 'albergue' || punto.value == 'punto';

  ContextForm touched() => ContextForm(
    evento: Choice.dirty(evento.value),
    punto: Choice.dirty(punto.value),
    sitio: sitio,
    canton: Choice.dirty(canton.value),
    parroquia: Choice.dirty(parroquia.value),
    comunidad: RequiredText.dirty(comunidad.value),
  );

  ContextForm copyWith({
    Choice? evento,
    Choice? punto,
    String? sitio,
    Choice? canton,
    Choice? parroquia,
    RequiredText? comunidad,
  }) => ContextForm(
    evento: evento ?? this.evento,
    punto: punto ?? this.punto,
    sitio: sitio ?? this.sitio,
    canton: canton ?? this.canton,
    parroquia: parroquia ?? this.parroquia,
    comunidad: comunidad ?? this.comunidad,
  );

  @override
  List<Object?> get props => [
    evento,
    punto,
    sitio,
    canton,
    parroquia,
    comunidad,
  ];
}

/// C. Vivienda y bienes.
final class HousingForm extends Equatable {
  const HousingForm({
    this.danoViv = const Choice.pure(),
    this.tenencia = '',
    this.ubic = const Choice.pure(),
    this.bienes = const [],
    this.direccion = '',
  });

  final Choice danoViv;
  final String tenencia;
  final Choice ubic;
  final List<String> bienes;
  final String direccion;

  bool get isValid => Formz.validate([danoViv, ubic]);
  bool get bienesValid => !(bienes.contains('ninguno') && bienes.length > 1);

  HousingForm touched() => HousingForm(
    danoViv: Choice.dirty(danoViv.value),
    tenencia: tenencia,
    ubic: Choice.dirty(ubic.value),
    bienes: bienes,
    direccion: direccion,
  );

  HousingForm copyWith({
    Choice? danoViv,
    String? tenencia,
    Choice? ubic,
    List<String>? bienes,
    String? direccion,
  }) => HousingForm(
    danoViv: danoViv ?? this.danoViv,
    tenencia: tenencia ?? this.tenencia,
    ubic: ubic ?? this.ubic,
    bienes: bienes ?? this.bienes,
    direccion: direccion ?? this.direccion,
  );

  @override
  List<Object?> get props => [danoViv, tenencia, ubic, bienes, direccion];
}

/// D. Medio de vida.
final class LivelihoodForm extends Equatable {
  const LivelihoodForm({
    this.medio = const Choice.pure(),
    this.afMv = const Choice.pure(),
    this.perd = const [],
  });

  final Choice medio;
  final Choice afMv;
  final List<String> perd;

  bool get isValid => Formz.validate([medio, afMv]);
  bool get asksLosses => afMv.value.isNotEmpty && afMv.value != 'ninguna';

  LivelihoodForm touched() => LivelihoodForm(
    medio: Choice.dirty(medio.value),
    afMv: Choice.dirty(afMv.value),
    perd: perd,
  );

  LivelihoodForm copyWith({Choice? medio, Choice? afMv, List<String>? perd}) =>
      LivelihoodForm(
        medio: medio ?? this.medio,
        afMv: afMv ?? this.afMv,
        perd: perd ?? this.perd,
      );

  @override
  List<Object?> get props => [medio, afMv, perd];
}
