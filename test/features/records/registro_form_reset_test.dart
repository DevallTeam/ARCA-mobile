import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:register_help_app/core/error/failure.dart';
import 'package:register_help_app/core/location/geo_fix.dart';
import 'package:register_help_app/core/location/location_service.dart';
import 'package:register_help_app/core/providers/core_providers.dart';
import 'package:register_help_app/features/records/domain/repositories/draft_repository.dart';
import 'package:register_help_app/features/records/domain/usecases/draft_usecases.dart';
import 'package:register_help_app/features/records/presentation/forms/registro_form_state.dart';
import 'package:register_help_app/features/records/presentation/providers/records_providers.dart';
import 'package:register_help_app/features/records/presentation/providers/registro_form_provider.dart';
import 'package:register_help_app/shared/forms/choice.dart';
import 'package:register_help_app/shared/forms/required_text.dart';

class _FakeLocation implements LocationService {
  final fix = GeoFix(lat: -1, lng: -80, capturedAt: DateTime.now());
  @override
  Future<GpsPermission> status() async => GpsPermission.granted;
  @override
  Future<GpsPermission> request() async => GpsPermission.granted;
  @override
  Future<Either<Failure, GeoFix>> capture({
    Duration timeout = const Duration(seconds: 25),
  }) async => right(fix);
  @override
  Future<void> openSettings(GpsPermission reason) async {}
}

class _MemDrafts implements DraftRepository {
  String? value;
  @override
  Future<String?> load() async => value;
  @override
  Future<void> save(String json) async => value = json;
  @override
  Future<void> clear() async => value = null;
}

void main() {
  test('startNew deja el formulario vacio (sin precargar lugar ni organizacion) y conserva el GPS', () async {
    final location = _FakeLocation();
    final c = ProviderContainer(
      overrides: [
        locationServiceProvider.overrideWithValue(location),
        draftUseCasesProvider.overrideWithValue(DraftUseCases(_MemDrafts())),
      ],
    );
    addTearDown(c.dispose);
    final sub = c.listen(registroFormProvider, (_, _) {});
    addTearDown(sub.close);
    final form = c.read(registroFormProvider.notifier);
    await Future<void>.delayed(Duration.zero);

    form
      ..setConsent('no')
      ..updateContext(
        (ctx) => ctx.copyWith(
          evento: const Choice.dirty('inundacion'),
          canton: const Choice.dirty('portoviejo'),
          comunidad: const RequiredText.dirty('La Florida'),
        ),
      )
      ..updateAid(
        (a) => a.copyWith(organizacion: const RequiredText.dirty('Cruz Roja')),
      )
      ..next();
    expect(c.read(registroFormProvider).context.evento.value, 'inundacion');

    await form.startNew();
    final s = c.read(registroFormProvider);
    expect(s.step, RegistroStep.consent);
    expect(s.consent, 'si'); // valor por defecto
    expect(s.context.evento.value, isEmpty);
    expect(s.context.canton.value, isEmpty);
    expect(s.context.comunidad.value, isEmpty);
    expect(s.aid.organizacion.value, isEmpty);
    expect(s.gps, location.fix);
  });
}
