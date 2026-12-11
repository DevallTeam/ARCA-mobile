import 'package:fpdart/fpdart.dart';
import 'package:register_help_app/core/error/failure.dart';
import 'package:register_help_app/core/location/geo_fix.dart';
import 'package:register_help_app/core/location/location_service.dart';
import 'package:register_help_app/core/usecase/usecase.dart';

/// Pide permiso (si falta) y obtiene la coordenada actual. Funciona sin internet.
class CaptureLocationUseCase implements UseCase<GeoFix, NoParams> {
  const CaptureLocationUseCase(this._location);
  final LocationService _location;

  @override
  Future<Either<Failure, GeoFix>> call(NoParams params) => _location.capture();
}
