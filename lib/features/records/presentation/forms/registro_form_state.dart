import 'package:equatable/equatable.dart';
import 'package:formz/formz.dart';
import 'package:register_help_app/core/error/failure.dart';
import 'package:register_help_app/core/location/geo_fix.dart';
import 'package:register_help_app/features/records/domain/entities/record_sections.dart';
import 'package:register_help_app/features/records/presentation/forms/form_sections.dart';
import 'package:register_help_app/features/records/presentation/forms/needs_aid_form.dart';
import 'package:register_help_app/features/records/presentation/forms/person_form_state.dart';
import 'package:register_help_app/shared/forms/choice.dart';

enum RegistroStep {
  consent,
  context,
  head,
  members,
  housing,
  livelihood,
  needs,
  aid,
  review,
}

enum GpsFixStatus { idle, loading, ready, failed }

final class RegistroFormState extends Equatable {
  const RegistroFormState({
    required this.startedAt,
    this.step = RegistroStep.consent,
    this.consent = 'si',
    this.context = const ContextForm(),
    this.head = const PersonFormState(),
    this.hayMas = const Choice.pure(),
    this.members = const [],
    this.housing = const HousingForm(),
    this.livelihood = const LivelihoodForm(),
    this.needs = const NeedsForm(),
    this.aid = const AidForm(),
    this.gps,
    this.ajuste,
    this.gpsStatus = GpsFixStatus.idle,
    this.docUses = const {},
    this.status = FormzSubmissionStatus.initial,
    this.failure,
  });

  final DateTime startedAt;
  final RegistroStep step;
  final String consent;
  final ContextForm context;
  final PersonFormState head;
  final Choice hayMas;
  final List<PersonFormState> members;
  final HousingForm housing;
  final LivelihoodForm livelihood;
  final NeedsForm needs;
  final AidForm aid;
  final GeoFix? gps;

  /// Correccion manual de la ubicacion del registro, elegida en el mapa.
  final ManualPoint? ajuste;
  final GpsFixStatus gpsStatus;

  /// Ubicacion efectiva del registro (ajustada o GPS); null si aun no hay GPS ni ajuste.
  ManualPoint? get registroPoint =>
      ajuste ?? (gps == null ? null : ManualPoint(gps!.lat, gps!.lng));

  /// Cuantas veces ya aparece un documento en este telefono (aviso de ayuda repetida).
  final Map<String, int> docUses;
  final FormzSubmissionStatus status;
  final Failure? failure;

  bool get isSubmitting => status.isInProgress;

  /// Documentos repetidos dentro del mismo hogar (jefe + miembros).
  Set<String> get duplicatedDocs {
    final seen = <String>{};
    final dup = <String>{};
    for (final d in [head.doc, ...members.map((m) => m.doc)]) {
      if (d.isNotEmpty && !seen.add(d)) dup.add(d);
    }
    return dup;
  }

  bool get membersValid =>
      hayMas.isValid &&
      (hayMas.value == 'no' ||
          (members.isNotEmpty && members.every((m) => m.isValid))) &&
      duplicatedDocs.isEmpty;

  bool stepValid(RegistroStep s) => switch (s) {
    RegistroStep.consent => consent == 'si',
    RegistroStep.context => context.isValid,
    RegistroStep.head => head.isValid,
    RegistroStep.members => membersValid,
    RegistroStep.housing => housing.isValid && housing.bienesValid,
    RegistroStep.livelihood => livelihood.isValid,
    RegistroStep.needs => needs.isValid,
    RegistroStep.aid => aid.isValid,
    RegistroStep.review => true,
  };

  RegistroStep? get firstInvalidStep {
    for (final s in RegistroStep.values) {
      if (!stepValid(s)) return s;
    }
    return null;
  }

  RegistroFormState copyWith({
    RegistroStep? step,
    String? consent,
    ContextForm? context,
    PersonFormState? head,
    Choice? hayMas,
    List<PersonFormState>? members,
    HousingForm? housing,
    LivelihoodForm? livelihood,
    NeedsForm? needs,
    AidForm? aid,
    GeoFix? gps,
    ManualPoint? ajuste,
    bool clearAjuste = false,
    GpsFixStatus? gpsStatus,
    Map<String, int>? docUses,
    FormzSubmissionStatus? status,
    Failure? failure,
    bool clearFailure = false,
  }) => RegistroFormState(
    startedAt: startedAt,
    step: step ?? this.step,
    consent: consent ?? this.consent,
    context: context ?? this.context,
    head: head ?? this.head,
    hayMas: hayMas ?? this.hayMas,
    members: members ?? this.members,
    housing: housing ?? this.housing,
    livelihood: livelihood ?? this.livelihood,
    needs: needs ?? this.needs,
    aid: aid ?? this.aid,
    gps: gps ?? this.gps,
    ajuste: clearAjuste ? null : (ajuste ?? this.ajuste),
    gpsStatus: gpsStatus ?? this.gpsStatus,
    docUses: docUses ?? this.docUses,
    status: status ?? this.status,
    failure: clearFailure ? null : (failure ?? this.failure),
  );

  @override
  List<Object?> get props => [
    startedAt,
    step,
    consent,
    context,
    head,
    hayMas,
    members,
    housing,
    livelihood,
    needs,
    aid,
    gps,
    ajuste,
    gpsStatus,
    docUses,
    status,
    failure,
  ];
}
