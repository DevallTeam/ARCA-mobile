import 'package:register_help_app/features/admin/domain/entities/admin_detail.dart';
import 'package:register_help_app/features/admin/domain/entities/admin_models.dart';

List<String> _strings(Object? v) => [
  for (final e in (v as List<dynamic>? ?? const [])) e.toString(),
];
List<Bucket> _buckets(Object? v) => [
  for (final e
      in (v as List<dynamic>? ?? const []).cast<Map<String, dynamic>>())
    Bucket(e['key'].toString(), (e['count'] as num).toInt()),
];

abstract final class AdminParsers {
  static AdminStats stats(Map<String, dynamic> j) => AdminStats(
    totals: {
      for (final e in (j['totals'] as Map<String, dynamic>).entries)
        e.key: (e.value as num).toInt(),
    },
    porClasificacion: _buckets(j['porClasificacion']),
    porCanton: _buckets(j['porCanton']),
    porEvento: _buckets(j['porEvento']),
    porOrganizacion: _buckets(j['porOrganizacion']),
    porDia: _buckets(j['porDia']),
    porNecesidad: _buckets(j['porNecesidad']),
    porTipoAyuda: _buckets(j['porTipoAyuda']),
  );

  static Paged<T> paged<T>(
    Map<String, dynamic> j,
    T Function(Map<String, dynamic>) item,
  ) => Paged(
    items: [
      for (final e
          in (j['items'] as List<dynamic>).cast<Map<String, dynamic>>())
        item(e),
    ],
    total: (j['total'] as num).toInt(),
    page: (j['page'] as num).toInt(),
    pageSize: (j['pageSize'] as num).toInt(),
  );

  static AdminRecordRow row(Map<String, dynamic> j) => AdminRecordRow(
    id: j['id'] as String,
    createdAt: DateTime.parse(j['createdAt'] as String),
    jefeNombre: j['jefeNombre'] as String? ?? '',
    jefeDocTipo: j['jefeDocTipo'] as String? ?? '',
    jefeDocNum: j['jefeDocNum'] as String? ?? '',
    canton: j['canton'] as String? ?? '',
    organizacion: j['organizacion'] as String? ?? '',
    clasif: j['clasif'] as String? ?? '',
    personas: (j['nPersonas'] as num?)?.toInt() ?? 1,
    vecesRegistrado: (j['vecesRegistrado'] as num?)?.toInt() ?? 1,
    ayudasRecibidas: (j['ayudasRecibidas'] as num?)?.toInt() ?? 1,
    recibioAyuda: j['recibioAyuda'] as bool? ?? true,
    registrador: j['registrador'] as String? ?? '',
    evento: j['evento'] as String? ?? '',
  );

  static DuplicateRow duplicate(Map<String, dynamic> j) => DuplicateRow(
    docTipo: j['docTipo'] as String,
    docNum: j['docNum'] as String,
    nombres: j['nombres'] as String? ?? '',
    registros: (j['registros'] as num?)?.toInt() ?? 2,
    ayudas: (j['ayudas'] as num).toInt(),
    organizaciones: _strings(j['organizaciones']),
    cantones: _strings(j['cantones']),
    primera: DateTime.parse(j['primera'] as String),
    ultima: DateTime.parse(j['ultima'] as String),
  );

  static HistoryItem history(Map<String, dynamic> j) => HistoryItem(
    recordId: j['recordId'] as String,
    createdAt: DateTime.parse(j['createdAt'] as String),
    organizacion: j['organizacion'] as String? ?? '',
    ayudaTipos: _strings(j['ayudaTipos']),
    canton: j['canton'] as String? ?? '',
    registrador: j['registrador'] as String? ?? '',
    comoJefe: j['comoJefe'] as bool? ?? false,
    recibioAyuda: j['recibioAyuda'] as bool? ?? true,
    detalle: j['ayudaDetalle'] as String?,
  );

  static AdminRecordDetail detail(Map<String, dynamic> j) {
    final persons = [
      for (final p
          in (j['persons'] as List<dynamic>).cast<Map<String, dynamic>>())
        AdminPerson(
          position: (p['position'] as num).toInt(),
          docTipo: p['docTipo'] as String? ?? '',
          docNum: p['docNum'] as String? ?? '',
          cedOk: p['cedOk'] as bool?,
          nombres: p['nombres'] as String? ?? '',
          edad: (p['edad'] as num).toInt(),
          sexo: p['sexo'] as String? ?? '',
          cond: _strings(p['cond']),
          celular: p['celular'] as String?,
          estado: p['estado'] as String?,
          vecesRegistrado: (p['vecesRegistrado'] as num?)?.toInt() ?? 1,
          ayudasRecibidas: (p['ayudasRecibidas'] as num?)?.toInt() ?? 1,
        ),
    ];
    return AdminRecordDetail(
      fields: Map<String, dynamic>.from(j)..remove('persons'),
      persons: persons,
    );
  }
}
