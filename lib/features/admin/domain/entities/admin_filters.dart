import 'package:equatable/equatable.dart';

final class AdminFilters extends Equatable {
  const AdminFilters({
    this.q = '',
    this.canton,
    this.evento,
    this.organizacion = '',
    this.clasif,
    this.from,
    this.to,
  });

  final String q;
  final String? canton;
  final String? evento;
  final String organizacion;
  final String? clasif;
  final DateTime? from;
  final DateTime? to;

  bool get isActive =>
      canton != null ||
      evento != null ||
      organizacion.isNotEmpty ||
      clasif != null ||
      from != null ||
      to != null;

  static const _keep = Object();

  AdminFilters copyWith({
    String? q,
    Object? canton = _keep,
    Object? evento = _keep,
    String? organizacion,
    Object? clasif = _keep,
    Object? from = _keep,
    Object? to = _keep,
  }) => AdminFilters(
    q: q ?? this.q,
    canton: identical(canton, _keep) ? this.canton : canton as String?,
    evento: identical(evento, _keep) ? this.evento : evento as String?,
    organizacion: organizacion ?? this.organizacion,
    clasif: identical(clasif, _keep) ? this.clasif : clasif as String?,
    from: identical(from, _keep) ? this.from : from as DateTime?,
    to: identical(to, _keep) ? this.to : to as DateTime?,
  );

  String _day(DateTime d) =>
      '${d.year.toString().padLeft(4, '0')}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  /// Parametros de query del backend.
  Map<String, String> toQuery() => {
    if (q.trim().isNotEmpty) 'q': q.trim(),
    'canton': ?canton,
    'evento': ?evento,
    if (organizacion.trim().isNotEmpty) 'organizacion': organizacion.trim(),
    'clasif': ?clasif,
    if (from != null) 'from': _day(from!),
    if (to != null) 'to': _day(to!),
  };

  @override
  List<Object?> get props => [
    q,
    canton,
    evento,
    organizacion,
    clasif,
    from,
    to,
  ];
}
