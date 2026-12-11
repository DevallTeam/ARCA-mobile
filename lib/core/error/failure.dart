import 'package:equatable/equatable.dart';

/// Errores funcionales que ve la UI. Nunca se expone `DioException`.
sealed class Failure extends Equatable {
  const Failure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}

final class NetworkFailure extends Failure {
  const NetworkFailure([super.message = 'Sin conexión con el servidor']);
}

/// 401: API key inválida o sesión de administrador vencida.
final class UnauthorizedFailure extends Failure {
  const UnauthorizedFailure([super.message = 'No autorizado']);
}

final class ServerFailure extends Failure {
  const ServerFailure(super.message, {this.statusCode});

  final int? statusCode;

  @override
  List<Object?> get props => [message, statusCode];
}

final class StorageFailure extends Failure {
  const StorageFailure([
    super.message = 'No se pudo guardar en el dispositivo',
  ]);
}

/// Falta un permiso o servicio (GPS) que el registro necesita.
final class LocationFailure extends Failure {
  const LocationFailure(super.message, {this.canOpenSettings = false});

  final bool canOpenSettings;

  @override
  List<Object?> get props => [message, canOpenSettings];
}

final class ValidationFailure extends Failure {
  const ValidationFailure(super.message);
}
