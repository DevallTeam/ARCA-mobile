import 'package:equatable/equatable.dart';

final class Bucket extends Equatable {
  const Bucket(this.key, this.count);
  final String key;
  final int count;

  @override
  List<Object?> get props => [key, count];
}

final class AdminStats extends Equatable {
  const AdminStats({
    required this.totals,
    required this.porClasificacion,
    required this.porCanton,
    required this.porEvento,
    required this.porOrganizacion,
    required this.porDia,
    required this.porNecesidad,
    required this.porTipoAyuda,
  });

  final Map<String, int> totals;
  final List<Bucket> porClasificacion;
  final List<Bucket> porCanton;
  final List<Bucket> porEvento;
  final List<Bucket> porOrganizacion;
  final List<Bucket> porDia;
  final List<Bucket> porNecesidad;
  final List<Bucket> porTipoAyuda;

  int total(String key) => totals[key] ?? 0;

  @override
  List<Object?> get props => [
    totals,
    porClasificacion,
    porCanton,
    porEvento,
    porOrganizacion,
    porDia,
    porNecesidad,
    porTipoAyuda,
  ];
}

final class Paged<T> extends Equatable {
  const Paged({
    required this.items,
    required this.total,
    required this.page,
    required this.pageSize,
  });

  final List<T> items;
  final int total;
  final int page;
  final int pageSize;

  int get pages => total == 0 ? 1 : (total / pageSize).ceil();

  @override
  List<Object?> get props => [items, total, page, pageSize];
}

final class AdminRecordRow extends Equatable {
  const AdminRecordRow({
    required this.id,
    required this.createdAt,
    required this.jefeNombre,
    required this.jefeDocTipo,
    required this.jefeDocNum,
    required this.canton,
    required this.organizacion,
    required this.clasif,
    required this.personas,
    required this.vecesRegistrado,
    required this.ayudasRecibidas,
    required this.recibioAyuda,
    required this.registrador,
    required this.evento,
  });

  final String id;
  final DateTime createdAt;
  final String jefeNombre;
  final String jefeDocTipo;
  final String jefeDocNum;
  final String canton;
  final String organizacion;
  final String clasif;
  final int personas;

  /// Veces que el documento del jefe/a aparece en registros (registro repetido si > 1).
  final int vecesRegistrado;

  /// En cuantos de esos registros recibio ayuda (ayuda repetida si > 1).
  final int ayudasRecibidas;
  final bool recibioAyuda;
  final String registrador;
  final String evento;

  @override
  List<Object?> get props => [id];
}

final class DuplicateRow extends Equatable {
  const DuplicateRow({
    required this.docTipo,
    required this.docNum,
    required this.nombres,
    required this.registros,
    required this.ayudas,
    required this.organizaciones,
    required this.cantones,
    required this.primera,
    required this.ultima,
  });

  final String docTipo;
  final String docNum;
  final String nombres;

  /// Registros en que aparece la persona (siempre > 1 en este reporte).
  final int registros;

  /// Registros en que si recibio ayuda.
  final int ayudas;
  bool get ayudaRepetida => ayudas > 1;
  final List<String> organizaciones;
  final List<String> cantones;
  final DateTime primera;
  final DateTime ultima;

  @override
  List<Object?> get props => [docTipo, docNum, registros, ayudas];
}

final class HistoryItem extends Equatable {
  const HistoryItem({
    required this.recordId,
    required this.createdAt,
    required this.organizacion,
    required this.ayudaTipos,
    required this.canton,
    required this.registrador,
    required this.comoJefe,
    required this.recibioAyuda,
    this.detalle,
  });

  final String recordId;
  final DateTime createdAt;
  final String organizacion;
  final List<String> ayudaTipos;
  final String canton;
  final String registrador;
  final bool comoJefe;
  final bool recibioAyuda;
  final String? detalle;

  @override
  List<Object?> get props => [recordId];
}
