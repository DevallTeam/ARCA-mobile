import 'package:equatable/equatable.dart';

enum RecordTab { local, synced }

final class RecordFilters extends Equatable {
  const RecordFilters({
    this.query = '',
    this.canton,
    this.evento,
    this.organizacion = '',
    this.clasif,
    this.from,
    this.to,
  });

  final String query;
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

  RecordFilters copyWith({
    String? query,
    Object? canton = _keep,
    Object? evento = _keep,
    String? organizacion,
    Object? clasif = _keep,
    Object? from = _keep,
    Object? to = _keep,
  }) => RecordFilters(
    query: query ?? this.query,
    canton: identical(canton, _keep) ? this.canton : canton as String?,
    evento: identical(evento, _keep) ? this.evento : evento as String?,
    organizacion: organizacion ?? this.organizacion,
    clasif: identical(clasif, _keep) ? this.clasif : clasif as String?,
    from: identical(from, _keep) ? this.from : from as DateTime?,
    to: identical(to, _keep) ? this.to : to as DateTime?,
  );

  static const _keep = Object();

  @override
  List<Object?> get props => [
    query,
    canton,
    evento,
    organizacion,
    clasif,
    from,
    to,
  ];
}
