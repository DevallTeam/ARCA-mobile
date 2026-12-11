import 'dart:async';

import 'package:fpdart/fpdart.dart';
import 'package:geolocator/geolocator.dart';
import 'package:register_help_app/core/error/failure.dart';
import 'package:register_help_app/core/location/geo_fix.dart';

enum GpsPermission { granted, denied, deniedForever, serviceOff }

abstract interface class LocationService {
  Future<GpsPermission> status();

  /// Pide el permiso si hace falta (no abre ajustes).
  Future<GpsPermission> request();

  /// Obtiene una posicion nueva; usa la ultima conocida si el GPS tarda (maximo 10 min de antigüedad).
  Future<Either<Failure, GeoFix>> capture({
    Duration timeout = const Duration(seconds: 25),
  });

  Future<void> openSettings(GpsPermission reason);
}

class GeolocatorLocationService implements LocationService {
  const GeolocatorLocationService();

  @override
  Future<GpsPermission> status() async {
    if (!await Geolocator.isLocationServiceEnabled()) {
      return GpsPermission.serviceOff;
    }
    return _map(await Geolocator.checkPermission());
  }

  @override
  Future<GpsPermission> request() async {
    var current = await status();
    if (current == GpsPermission.denied) {
      current = _map(await Geolocator.requestPermission());
      if (current == GpsPermission.granted &&
          !await Geolocator.isLocationServiceEnabled()) {
        return GpsPermission.serviceOff;
      }
    }
    return current;
  }

  @override
  Future<void> openSettings(GpsPermission reason) async {
    if (reason == GpsPermission.serviceOff) {
      await Geolocator.openLocationSettings();
    } else {
      await Geolocator.openAppSettings();
    }
  }

  @override
  Future<Either<Failure, GeoFix>> capture({
    Duration timeout = const Duration(seconds: 25),
  }) async {
    final permission = await request();
    switch (permission) {
      case GpsPermission.serviceOff:
        return left(
          const LocationFailure(
            'El GPS está apagado. Actívalo para guardar el registro.',
            canOpenSettings: true,
          ),
        );
      case GpsPermission.denied:
        return left(
          const LocationFailure(
            'Sin permiso de ubicación no se puede guardar el registro.',
          ),
        );
      case GpsPermission.deniedForever:
        return left(
          const LocationFailure(
            'El permiso de ubicación está bloqueado. Actívalo en los ajustes de la app.',
            canOpenSettings: true,
          ),
        );
      case GpsPermission.granted:
        break;
    }
    try {
      final p = await Geolocator.getCurrentPosition(
        locationSettings: LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: timeout,
        ),
      );
      return right(_toFix(p));
    } on TimeoutException {
      return _lastKnown();
    } catch (_) {
      return _lastKnown();
    }
  }

  Future<Either<Failure, GeoFix>> _lastKnown() async {
    try {
      final p = await Geolocator.getLastKnownPosition();
      if (p != null &&
          DateTime.now().difference(p.timestamp) <
              const Duration(minutes: 10)) {
        return right(_toFix(p));
      }
    } catch (_) {
      // Sin ultima posicion conocida: se informa abajo.
    }
    return left(
      const LocationFailure(
        'No se pudo obtener tu ubicación. Sal a un lugar abierto e inténtalo de nuevo.',
      ),
    );
  }

  GeoFix _toFix(Position p) => GeoFix(
    lat: p.latitude,
    lng: p.longitude,
    accuracy: p.accuracy,
    capturedAt: DateTime.now(),
    mocked: p.isMocked,
  );

  GpsPermission _map(LocationPermission p) => switch (p) {
    LocationPermission.always ||
    LocationPermission.whileInUse => GpsPermission.granted,
    LocationPermission.deniedForever => GpsPermission.deniedForever,
    _ => GpsPermission.denied,
  };
}
