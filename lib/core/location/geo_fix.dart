import 'package:equatable/equatable.dart';

/// Coordenada capturada por GPS (no requiere internet).
final class GeoFix extends Equatable {
  const GeoFix({
    required this.lat,
    required this.lng,
    required this.capturedAt,
    this.accuracy,
    this.mocked = false,
  });

  final double lat;
  final double lng;
  final double? accuracy;
  final DateTime capturedAt;
  final bool mocked;

  Duration get age => DateTime.now().difference(capturedAt);

  @override
  List<Object?> get props => [lat, lng, accuracy, capturedAt, mocked];
}
