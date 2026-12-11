import 'package:equatable/equatable.dart';

final class DeviceProfile extends Equatable {
  const DeviceProfile({this.registrador = '', this.onboardingDone = false});

  /// Nombre de quien registra en este telefono (se guarda en cada registro).
  final String registrador;
  final bool onboardingDone;

  DeviceProfile copyWith({String? registrador, bool? onboardingDone}) =>
      DeviceProfile(
        registrador: registrador ?? this.registrador,
        onboardingDone: onboardingDone ?? this.onboardingDone,
      );

  @override
  List<Object?> get props => [registrador, onboardingDone];
}
