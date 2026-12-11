import 'dart:async';

import 'package:formz/formz.dart';
import 'package:register_help_app/core/config/app_env.dart';
import 'package:register_help_app/core/error/failure.dart';
import 'package:register_help_app/core/providers/core_providers.dart';
import 'package:register_help_app/core/providers/location_providers.dart';
import 'package:register_help_app/core/usecase/usecase.dart';
import 'package:register_help_app/features/records/domain/entities/record_sections.dart';
import 'package:register_help_app/features/records/presentation/forms/form_sections.dart';
import 'package:register_help_app/features/records/presentation/forms/needs_aid_form.dart';
import 'package:register_help_app/features/records/presentation/forms/person_form_state.dart';
import 'package:register_help_app/features/records/presentation/forms/registro_draft_codec.dart';
import 'package:register_help_app/features/records/presentation/forms/registro_form_state.dart';
import 'package:register_help_app/features/records/presentation/forms/registro_record_builder.dart';
import 'package:register_help_app/features/records/presentation/providers/records_providers.dart';
import 'package:register_help_app/shared/forms/choice.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:uuid/uuid.dart';

part 'registro_form_provider.g.dart';

/// Formulario de un registro de ayuda (asistente por pasos). Sin `BuildContext`; la pagina solo pinta.
@Riverpod(keepAlive: true)
class RegistroForm extends _$RegistroForm {
  Timer? _draftTimer;

  @override
  RegistroFormState build() {
    ref.onDispose(() => _draftTimer?.cancel());
    listenSelf((_, next) => _scheduleDraft(next));
    Future.microtask(refreshGps);
    return RegistroFormState(startedAt: DateTime.now());
  }

  // --- borrador -----------------------------------------------------------------------------
  void _scheduleDraft(RegistroFormState s) {
    _draftTimer?.cancel();
    if (s.status.isSuccess || s.isSubmitting) return;
    final started =
        s.head.nombres.value.isNotEmpty ||
        s.head.docNum.value.isNotEmpty ||
        s.step.index >= RegistroStep.head.index;
    if (!started) return;
    _draftTimer = Timer(
      const Duration(milliseconds: 700),
      () => ref.read(draftUseCasesProvider).save(RegistroDraftCodec.encode(s)),
    );
  }

  Future<bool> hasDraft() async =>
      await ref.read(draftUseCasesProvider).load() != null;

  Future<void> restoreDraft() async {
    final raw = await ref.read(draftUseCasesProvider).load();
    if (raw == null) return;
    try {
      state = RegistroDraftCodec.decode(raw)
          .copyWith(gps: state.gps, gpsStatus: state.gpsStatus);
    } catch (_) {
      await discardDraft();
    }
  }

  Future<void> discardDraft() => ref.read(draftUseCasesProvider).clear();

  // --- navegacion ---------------------------------------------------------------------------
  void next() {
    final s = _touch(state, state.step);
    if (!s.stepValid(s.step)) {
      state = s;
      return;
    }
    final i = RegistroStep.values.indexOf(s.step);
    state = s.copyWith(step: RegistroStep.values[i + 1], clearFailure: true);
  }

  void back() {
    final i = RegistroStep.values.indexOf(state.step);
    if (i > 0) {
      state = state.copyWith(
        step: RegistroStep.values[i - 1],
        clearFailure: true,
      );
    }
  }

  RegistroFormState _touch(RegistroFormState s, RegistroStep step) =>
      switch (step) {
        RegistroStep.context => s.copyWith(context: s.context.touched()),
        RegistroStep.head => s.copyWith(head: s.head.touched()),
        RegistroStep.members => s.copyWith(
          hayMas: Choice.dirty(s.hayMas.value),
          members: [for (final m in s.members) m.touched()],
        ),
        RegistroStep.housing => s.copyWith(housing: s.housing.touched()),
        RegistroStep.livelihood => s.copyWith(
          livelihood: s.livelihood.touched(),
        ),
        RegistroStep.needs => s.copyWith(needs: s.needs.touched()),
        RegistroStep.aid => s.copyWith(aid: s.aid.touched()),
        _ => s,
      };

  // --- campos -------------------------------------------------------------------------------
  void setConsent(String v) => state = state.copyWith(consent: v);

  void updateContext(ContextForm Function(ContextForm) f) =>
      state = state.copyWith(context: f(state.context));
  void updateHousing(HousingForm Function(HousingForm) f) =>
      state = state.copyWith(housing: f(state.housing));
  void updateLivelihood(LivelihoodForm Function(LivelihoodForm) f) =>
      state = state.copyWith(livelihood: f(state.livelihood));
  void updateNeeds(NeedsForm Function(NeedsForm) f) =>
      state = state.copyWith(needs: f(state.needs));
  void updateAid(AidForm Function(AidForm) f) =>
      state = state.copyWith(aid: f(state.aid));

  void updateHead(PersonFormState value) {
    state = state.copyWith(head: value);
    unawaited(_checkDoc(value));
  }

  void setHayMas(String v) {
    final members = v == 'no'
        ? <PersonFormState>[]
        : (state.members.isEmpty ? [const PersonFormState()] : state.members);
    state = state.copyWith(hayMas: Choice.dirty(v), members: members);
  }

  void addMember() => state = state.copyWith(
    members: [...state.members, const PersonFormState()],
  );

  void removeMember(int i) {
    final members = [...state.members]..removeAt(i);
    state = state.copyWith(
      members: members,
      hayMas: members.isEmpty ? const Choice.dirty('no') : null,
    );
  }

  void updateMember(int i, PersonFormState value) {
    final members = [...state.members]..[i] = value;
    state = state.copyWith(members: members);
    unawaited(_checkDoc(value));
  }

  /// Avisa si el documento ya recibio ayuda registrada en este telefono.
  Future<void> _checkDoc(PersonFormState p) async {
    final doc = p.doc;
    if (doc.isEmpty || !p.docNum.isValid || state.docUses.containsKey(doc)) {
      return;
    }
    final uses = await ref.read(countDocUsesUseCaseProvider)(doc);
    state = state.copyWith(docUses: {...state.docUses, doc: uses});
  }

  /// Corrige a mano la ubicacion del registro. `null` vuelve a usar el GPS.
  void setAjuste(ManualPoint? p) => state = p == null
      ? state.copyWith(clearAjuste: true)
      : state.copyWith(ajuste: p);

  // --- GPS ----------------------------------------------------------------------------------
  Future<void> refreshGps() async {
    if (state.gpsStatus == GpsFixStatus.loading) return;
    state = state.copyWith(gpsStatus: GpsFixStatus.loading, clearFailure: true);
    final r = await ref.read(captureLocationUseCaseProvider)(const NoParams());
    r.fold(
      (f) => state = state.copyWith(gpsStatus: GpsFixStatus.failed, failure: f),
      (fix) => state = state.copyWith(
        gps: fix,
        gpsStatus: GpsFixStatus.ready,
        clearFailure: true,
      ),
    );
    unawaited(ref.read(gpsStatusProvider.notifier).refresh());
  }

  // --- guardar ------------------------------------------------------------------------------
  Future<void> submit() async {
    if (state.isSubmitting) return;
    var s = state;
    for (final step in RegistroStep.values) {
      s = _touch(s, step);
    }
    final invalid = s.firstInvalidStep;
    if (invalid != null) {
      state = s.copyWith(
        step: invalid,
        status: FormzSubmissionStatus.failure,
        failure: const ValidationFailure('Revisa los campos marcados'),
      );
      return;
    }
    state = s.copyWith(
      status: FormzSubmissionStatus.inProgress,
      clearFailure: true,
    );

    var fix = state.gps;
    if (fix == null || fix.age > const Duration(minutes: 2)) {
      final r = await ref.read(captureLocationUseCaseProvider)(
        const NoParams(),
      );
      final failure = r.fold((f) => f, (_) => null);
      if (failure != null) {
        state = state.copyWith(
          status: FormzSubmissionStatus.failure,
          gpsStatus: GpsFixStatus.failed,
          failure: failure,
        );
        return;
      }
      fix = r.getRight().toNullable();
    }
    final record = buildRecordFromForm(
      state,
      id: const Uuid().v4(),
      deviceId: ref.read(deviceIdProvider),
      registrador: ref.read(registradorNameProvider),
      formVersion: AppEnv.formVersion,
      now: DateTime.now(),
      gps: fix!,
    );
    final saved = await ref.read(saveRecordUseCaseProvider)(record);
    await saved.fold(
      (f) async => state = state.copyWith(
        status: FormzSubmissionStatus.failure,
        failure: f,
      ),
      (_) async {
        await discardDraft();
        state = state.copyWith(
          status: FormzSubmissionStatus.success,
          gps: fix,
          gpsStatus: GpsFixStatus.ready,
        );
      },
    );
  }

  /// Deja el formulario vacio para el siguiente registro; solo conserva la ubicacion GPS ya tomada.
  Future<void> startNew() async {
    final gps = state.gps;
    state = RegistroFormState(
      startedAt: DateTime.now(),
      gps: gps,
      gpsStatus: gps == null ? GpsFixStatus.idle : GpsFixStatus.ready,
    );
  }
}
