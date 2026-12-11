import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:register_help_app/core/database/app_database.dart';
import 'package:register_help_app/core/utils/text_utils.dart';
import 'package:register_help_app/features/records/data/models/aid_record_model.dart';
import 'package:register_help_app/features/records/domain/entities/aid_record.dart';
import 'package:register_help_app/features/records/domain/entities/record_filters.dart';
import 'package:register_help_app/features/records/domain/entities/record_summary.dart';

class RecordsLocalDataSource {
  RecordsLocalDataSource(this._db);

  final AppDatabase _db;

  Future<void> save(AidRecord r) {
    final docs = r.people.where((p) => p.hasDoc).map((p) => p.docNum).toSet();
    final search = normalizeText(
      [
        r.head.nombres,
        r.head.docNum,
        ...r.members.expand((m) => [m.nombres, m.docNum]),
        r.context.comunidad,
        r.ayuda.organizacion,
        r.registrador ?? '',
      ].join(' '),
    );
    return _db
        .into(_db.localRecords)
        .insert(
          LocalRecordsCompanion.insert(
            id: r.id,
            payload: jsonEncode(AidRecordModel.toJson(r)),
            createdAt: r.createdAt,
            canton: r.context.canton,
            parroquia: r.context.parroquia,
            evento: r.context.evento,
            organizacion: r.ayuda.organizacion,
            clasif: r.clasif,
            headNombre: r.head.nombres,
            headDoc: r.head.hasDoc ? r.head.docNum : '',
            personas: r.nPersonas,
            docs: docs.isEmpty ? '' : '|${docs.join('|')}|',
            searchText: search,
          ),
        );
  }

  Expression<bool> _where(
    $LocalRecordsTable t,
    RecordTab? tab,
    RecordFilters f,
  ) {
    Expression<bool> e = t.deleteRequested.equals(false);
    if (tab == RecordTab.synced) e = e & t.syncStatus.equals('synced');
    if (tab == RecordTab.local) e = e & t.syncStatus.equals('synced').not();
    final q = normalizeText(f.query);
    if (q.isNotEmpty) {
      e = e & t.searchText.like('%${_esc(q)}%', escapeChar: r'\');
    }
    if (f.canton != null) e = e & t.canton.equals(f.canton!);
    if (f.evento != null) e = e & t.evento.equals(f.evento!);
    if (f.clasif != null) e = e & t.clasif.equals(f.clasif!);
    final org = normalizeText(f.organizacion);
    if (org.isNotEmpty) {
      e = e & t.organizacion.lower().like('%${_esc(org)}%', escapeChar: r'\');
    }
    if (f.from != null) {
      e =
          e &
          t.createdAt.isBiggerOrEqualValue(
            DateTime(f.from!.year, f.from!.month, f.from!.day),
          );
    }
    if (f.to != null) {
      e =
          e &
          t.createdAt.isSmallerThanValue(
            DateTime(f.to!.year, f.to!.month, f.to!.day + 1),
          );
    }
    return e;
  }

  String _esc(String s) =>
      s.replaceAll(r'\', r'\\').replaceAll('%', r'\%').replaceAll('_', r'\_');

  Stream<List<RecordSummary>> watch(RecordTab tab, RecordFilters f) {
    final q = _db.select(_db.localRecords)
      ..where((t) => _where(t, tab, f))
      ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]);
    return q.watch().map((rows) => rows.map(_summary).toList());
  }

  RecordSummary _summary(LocalRecord r) => RecordSummary(
    id: r.id,
    createdAt: r.createdAt,
    headNombre: r.headNombre,
    headDoc: r.headDoc,
    canton: r.canton,
    evento: r.evento,
    organizacion: r.organizacion,
    clasif: r.clasif,
    personas: r.personas,
    status: SyncStatus.parse(r.syncStatus),
    lastError: r.lastError,
    syncedAt: r.syncedAt,
  );

  Future<RecordSummary?> summary(String id) async {
    final row = await (_db.select(
      _db.localRecords,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    return row == null ? null : _summary(row);
  }

  Future<AidRecord?> find(String id) async {
    final row = await (_db.select(
      _db.localRecords,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    if (row == null) return null;
    return AidRecordModel.fromJson(
      jsonDecode(row.payload) as Map<String, dynamic>,
    );
  }

  /// Sin sincronizar (o en vuelo): se borra ya. Sincronizado: queda marcado para borrarse en el servidor.
  Future<void> delete(String id) => _db.transaction(() async {
    final row = await (_db.select(
      _db.localRecords,
    )..where((t) => t.id.equals(id))).getSingleOrNull();
    if (row == null) return;
    final remoteMayExist =
        row.syncStatus == 'synced' || row.syncStatus == 'syncing';
    if (remoteMayExist) {
      await (_db.update(_db.localRecords)..where((t) => t.id.equals(id))).write(
        const LocalRecordsCompanion(deleteRequested: Value(true)),
      );
    } else {
      await (_db.delete(_db.localRecords)..where((t) => t.id.equals(id))).go();
    }
  });

  Future<int> countByDoc(String docNum) async {
    final c = _db.localRecords.id.count();
    final q = _db.selectOnly(_db.localRecords)
      ..addColumns([c])
      ..where(
        _db.localRecords.deleteRequested.equals(false) &
            _db.localRecords.docs.like('%|$docNum|%'),
      );
    return (await q.getSingle()).read(c) ?? 0;
  }

  Stream<int> watchPendingCount() {
    final t = _db.localRecords;
    final c = t.id.count();
    final q = _db.selectOnly(t)
      ..addColumns([c])
      ..where(
        t.syncStatus.isIn(['pending', 'syncing']) |
            t.deleteRequested.equals(true),
      );
    return q.watchSingle().map((r) => r.read(c) ?? 0);
  }

  Future<List<AidRecord>> all(RecordTab? tab, RecordFilters f) async {
    final rows =
        await (_db.select(_db.localRecords)
              ..where((t) => _where(t, tab, f))
              ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
            .get();
    return [
      for (final r in rows)
        AidRecordModel.fromJson(jsonDecode(r.payload) as Map<String, dynamic>),
    ];
  }
}
