import 'package:dio/dio.dart';
import 'package:register_help_app/core/error/failure.dart';

/// Traduce cualquier excepcion a un [Failure]. Los repositorios son los unicos que la usan.
Failure mapToFailure(Object error) {
  if (error is Failure) return error;
  if (error is DioException) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
      case DioExceptionType.sendTimeout:
      case DioExceptionType.transformTimeout:
      case DioExceptionType.receiveTimeout:
      case DioExceptionType.connectionError:
        return const NetworkFailure();
      case DioExceptionType.badResponse:
        final code = error.response?.statusCode;
        if (code == 401) return const UnauthorizedFailure();
        return ServerFailure(
          _messageOf(error.response?.data) ?? 'Error del servidor',
          statusCode: code,
        );
      case DioExceptionType.cancel:
        return const NetworkFailure('Operación cancelada');
      case DioExceptionType.badCertificate:
      case DioExceptionType.unknown:
        return const NetworkFailure();
    }
  }
  return ServerFailure(error.toString());
}

String? _messageOf(Object? data) {
  if (data is Map && data['message'] != null) {
    final m = data['message'];
    return m is List ? m.join('\n') : m.toString();
  }
  return null;
}

/// Texto para mostrar en pantalla a partir de lo que lance un provider.
String failureMessage(Object error) => mapToFailure(error).message;
