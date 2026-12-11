// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $LocalRecordsTable extends LocalRecords
    with TableInfo<$LocalRecordsTable, LocalRecord> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LocalRecordsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _payloadMeta = const VerificationMeta(
    'payload',
  );
  @override
  late final GeneratedColumn<String> payload = GeneratedColumn<String>(
    'payload',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _createdAtMeta = const VerificationMeta(
    'createdAt',
  );
  @override
  late final GeneratedColumn<DateTime> createdAt = GeneratedColumn<DateTime>(
    'created_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _cantonMeta = const VerificationMeta('canton');
  @override
  late final GeneratedColumn<String> canton = GeneratedColumn<String>(
    'canton',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _parroquiaMeta = const VerificationMeta(
    'parroquia',
  );
  @override
  late final GeneratedColumn<String> parroquia = GeneratedColumn<String>(
    'parroquia',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _eventoMeta = const VerificationMeta('evento');
  @override
  late final GeneratedColumn<String> evento = GeneratedColumn<String>(
    'evento',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _organizacionMeta = const VerificationMeta(
    'organizacion',
  );
  @override
  late final GeneratedColumn<String> organizacion = GeneratedColumn<String>(
    'organizacion',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _clasifMeta = const VerificationMeta('clasif');
  @override
  late final GeneratedColumn<String> clasif = GeneratedColumn<String>(
    'clasif',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _headNombreMeta = const VerificationMeta(
    'headNombre',
  );
  @override
  late final GeneratedColumn<String> headNombre = GeneratedColumn<String>(
    'head_nombre',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _headDocMeta = const VerificationMeta(
    'headDoc',
  );
  @override
  late final GeneratedColumn<String> headDoc = GeneratedColumn<String>(
    'head_doc',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _personasMeta = const VerificationMeta(
    'personas',
  );
  @override
  late final GeneratedColumn<int> personas = GeneratedColumn<int>(
    'personas',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _docsMeta = const VerificationMeta('docs');
  @override
  late final GeneratedColumn<String> docs = GeneratedColumn<String>(
    'docs',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _searchTextMeta = const VerificationMeta(
    'searchText',
  );
  @override
  late final GeneratedColumn<String> searchText = GeneratedColumn<String>(
    'search_text',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _syncStatusMeta = const VerificationMeta(
    'syncStatus',
  );
  @override
  late final GeneratedColumn<String> syncStatus = GeneratedColumn<String>(
    'sync_status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
    defaultValue: const Constant('pending'),
  );
  static const VerificationMeta _attemptsMeta = const VerificationMeta(
    'attempts',
  );
  @override
  late final GeneratedColumn<int> attempts = GeneratedColumn<int>(
    'attempts',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _lastErrorMeta = const VerificationMeta(
    'lastError',
  );
  @override
  late final GeneratedColumn<String> lastError = GeneratedColumn<String>(
    'last_error',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _syncedAtMeta = const VerificationMeta(
    'syncedAt',
  );
  @override
  late final GeneratedColumn<DateTime> syncedAt = GeneratedColumn<DateTime>(
    'synced_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _deleteRequestedMeta = const VerificationMeta(
    'deleteRequested',
  );
  @override
  late final GeneratedColumn<bool> deleteRequested = GeneratedColumn<bool>(
    'delete_requested',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("delete_requested" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    payload,
    createdAt,
    canton,
    parroquia,
    evento,
    organizacion,
    clasif,
    headNombre,
    headDoc,
    personas,
    docs,
    searchText,
    syncStatus,
    attempts,
    lastError,
    syncedAt,
    deleteRequested,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'local_records';
  @override
  VerificationContext validateIntegrity(
    Insertable<LocalRecord> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('payload')) {
      context.handle(
        _payloadMeta,
        payload.isAcceptableOrUnknown(data['payload']!, _payloadMeta),
      );
    } else if (isInserting) {
      context.missing(_payloadMeta);
    }
    if (data.containsKey('created_at')) {
      context.handle(
        _createdAtMeta,
        createdAt.isAcceptableOrUnknown(data['created_at']!, _createdAtMeta),
      );
    } else if (isInserting) {
      context.missing(_createdAtMeta);
    }
    if (data.containsKey('canton')) {
      context.handle(
        _cantonMeta,
        canton.isAcceptableOrUnknown(data['canton']!, _cantonMeta),
      );
    } else if (isInserting) {
      context.missing(_cantonMeta);
    }
    if (data.containsKey('parroquia')) {
      context.handle(
        _parroquiaMeta,
        parroquia.isAcceptableOrUnknown(data['parroquia']!, _parroquiaMeta),
      );
    } else if (isInserting) {
      context.missing(_parroquiaMeta);
    }
    if (data.containsKey('evento')) {
      context.handle(
        _eventoMeta,
        evento.isAcceptableOrUnknown(data['evento']!, _eventoMeta),
      );
    } else if (isInserting) {
      context.missing(_eventoMeta);
    }
    if (data.containsKey('organizacion')) {
      context.handle(
        _organizacionMeta,
        organizacion.isAcceptableOrUnknown(
          data['organizacion']!,
          _organizacionMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_organizacionMeta);
    }
    if (data.containsKey('clasif')) {
      context.handle(
        _clasifMeta,
        clasif.isAcceptableOrUnknown(data['clasif']!, _clasifMeta),
      );
    } else if (isInserting) {
      context.missing(_clasifMeta);
    }
    if (data.containsKey('head_nombre')) {
      context.handle(
        _headNombreMeta,
        headNombre.isAcceptableOrUnknown(data['head_nombre']!, _headNombreMeta),
      );
    } else if (isInserting) {
      context.missing(_headNombreMeta);
    }
    if (data.containsKey('head_doc')) {
      context.handle(
        _headDocMeta,
        headDoc.isAcceptableOrUnknown(data['head_doc']!, _headDocMeta),
      );
    } else if (isInserting) {
      context.missing(_headDocMeta);
    }
    if (data.containsKey('personas')) {
      context.handle(
        _personasMeta,
        personas.isAcceptableOrUnknown(data['personas']!, _personasMeta),
      );
    } else if (isInserting) {
      context.missing(_personasMeta);
    }
    if (data.containsKey('docs')) {
      context.handle(
        _docsMeta,
        docs.isAcceptableOrUnknown(data['docs']!, _docsMeta),
      );
    } else if (isInserting) {
      context.missing(_docsMeta);
    }
    if (data.containsKey('search_text')) {
      context.handle(
        _searchTextMeta,
        searchText.isAcceptableOrUnknown(data['search_text']!, _searchTextMeta),
      );
    } else if (isInserting) {
      context.missing(_searchTextMeta);
    }
    if (data.containsKey('sync_status')) {
      context.handle(
        _syncStatusMeta,
        syncStatus.isAcceptableOrUnknown(data['sync_status']!, _syncStatusMeta),
      );
    }
    if (data.containsKey('attempts')) {
      context.handle(
        _attemptsMeta,
        attempts.isAcceptableOrUnknown(data['attempts']!, _attemptsMeta),
      );
    }
    if (data.containsKey('last_error')) {
      context.handle(
        _lastErrorMeta,
        lastError.isAcceptableOrUnknown(data['last_error']!, _lastErrorMeta),
      );
    }
    if (data.containsKey('synced_at')) {
      context.handle(
        _syncedAtMeta,
        syncedAt.isAcceptableOrUnknown(data['synced_at']!, _syncedAtMeta),
      );
    }
    if (data.containsKey('delete_requested')) {
      context.handle(
        _deleteRequestedMeta,
        deleteRequested.isAcceptableOrUnknown(
          data['delete_requested']!,
          _deleteRequestedMeta,
        ),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LocalRecord map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LocalRecord(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      payload: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}payload'],
      )!,
      createdAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}created_at'],
      )!,
      canton: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}canton'],
      )!,
      parroquia: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}parroquia'],
      )!,
      evento: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}evento'],
      )!,
      organizacion: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}organizacion'],
      )!,
      clasif: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}clasif'],
      )!,
      headNombre: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}head_nombre'],
      )!,
      headDoc: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}head_doc'],
      )!,
      personas: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}personas'],
      )!,
      docs: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}docs'],
      )!,
      searchText: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}search_text'],
      )!,
      syncStatus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}sync_status'],
      )!,
      attempts: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}attempts'],
      )!,
      lastError: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_error'],
      ),
      syncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}synced_at'],
      ),
      deleteRequested: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}delete_requested'],
      )!,
    );
  }

  @override
  $LocalRecordsTable createAlias(String alias) {
    return $LocalRecordsTable(attachedDatabase, alias);
  }
}

class LocalRecord extends DataClass implements Insertable<LocalRecord> {
  final String id;
  final String payload;
  final DateTime createdAt;
  final String canton;
  final String parroquia;
  final String evento;
  final String organizacion;
  final String clasif;
  final String headNombre;
  final String headDoc;
  final int personas;

  /// Documentos de todo el hogar como `|doc1|doc2|` para busqueda y deteccion de repetidos.
  final String docs;

  /// Texto en minusculas sin tildes para buscar.
  final String searchText;

  /// pending | syncing | synced | error
  final String syncStatus;
  final int attempts;
  final String? lastError;
  final DateTime? syncedAt;

  /// El usuario lo elimino; si ya estaba en el servidor se borra alla antes de quitarlo.
  final bool deleteRequested;
  const LocalRecord({
    required this.id,
    required this.payload,
    required this.createdAt,
    required this.canton,
    required this.parroquia,
    required this.evento,
    required this.organizacion,
    required this.clasif,
    required this.headNombre,
    required this.headDoc,
    required this.personas,
    required this.docs,
    required this.searchText,
    required this.syncStatus,
    required this.attempts,
    this.lastError,
    this.syncedAt,
    required this.deleteRequested,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['payload'] = Variable<String>(payload);
    map['created_at'] = Variable<DateTime>(createdAt);
    map['canton'] = Variable<String>(canton);
    map['parroquia'] = Variable<String>(parroquia);
    map['evento'] = Variable<String>(evento);
    map['organizacion'] = Variable<String>(organizacion);
    map['clasif'] = Variable<String>(clasif);
    map['head_nombre'] = Variable<String>(headNombre);
    map['head_doc'] = Variable<String>(headDoc);
    map['personas'] = Variable<int>(personas);
    map['docs'] = Variable<String>(docs);
    map['search_text'] = Variable<String>(searchText);
    map['sync_status'] = Variable<String>(syncStatus);
    map['attempts'] = Variable<int>(attempts);
    if (!nullToAbsent || lastError != null) {
      map['last_error'] = Variable<String>(lastError);
    }
    if (!nullToAbsent || syncedAt != null) {
      map['synced_at'] = Variable<DateTime>(syncedAt);
    }
    map['delete_requested'] = Variable<bool>(deleteRequested);
    return map;
  }

  LocalRecordsCompanion toCompanion(bool nullToAbsent) {
    return LocalRecordsCompanion(
      id: Value(id),
      payload: Value(payload),
      createdAt: Value(createdAt),
      canton: Value(canton),
      parroquia: Value(parroquia),
      evento: Value(evento),
      organizacion: Value(organizacion),
      clasif: Value(clasif),
      headNombre: Value(headNombre),
      headDoc: Value(headDoc),
      personas: Value(personas),
      docs: Value(docs),
      searchText: Value(searchText),
      syncStatus: Value(syncStatus),
      attempts: Value(attempts),
      lastError: lastError == null && nullToAbsent
          ? const Value.absent()
          : Value(lastError),
      syncedAt: syncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(syncedAt),
      deleteRequested: Value(deleteRequested),
    );
  }

  factory LocalRecord.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LocalRecord(
      id: serializer.fromJson<String>(json['id']),
      payload: serializer.fromJson<String>(json['payload']),
      createdAt: serializer.fromJson<DateTime>(json['createdAt']),
      canton: serializer.fromJson<String>(json['canton']),
      parroquia: serializer.fromJson<String>(json['parroquia']),
      evento: serializer.fromJson<String>(json['evento']),
      organizacion: serializer.fromJson<String>(json['organizacion']),
      clasif: serializer.fromJson<String>(json['clasif']),
      headNombre: serializer.fromJson<String>(json['headNombre']),
      headDoc: serializer.fromJson<String>(json['headDoc']),
      personas: serializer.fromJson<int>(json['personas']),
      docs: serializer.fromJson<String>(json['docs']),
      searchText: serializer.fromJson<String>(json['searchText']),
      syncStatus: serializer.fromJson<String>(json['syncStatus']),
      attempts: serializer.fromJson<int>(json['attempts']),
      lastError: serializer.fromJson<String?>(json['lastError']),
      syncedAt: serializer.fromJson<DateTime?>(json['syncedAt']),
      deleteRequested: serializer.fromJson<bool>(json['deleteRequested']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'payload': serializer.toJson<String>(payload),
      'createdAt': serializer.toJson<DateTime>(createdAt),
      'canton': serializer.toJson<String>(canton),
      'parroquia': serializer.toJson<String>(parroquia),
      'evento': serializer.toJson<String>(evento),
      'organizacion': serializer.toJson<String>(organizacion),
      'clasif': serializer.toJson<String>(clasif),
      'headNombre': serializer.toJson<String>(headNombre),
      'headDoc': serializer.toJson<String>(headDoc),
      'personas': serializer.toJson<int>(personas),
      'docs': serializer.toJson<String>(docs),
      'searchText': serializer.toJson<String>(searchText),
      'syncStatus': serializer.toJson<String>(syncStatus),
      'attempts': serializer.toJson<int>(attempts),
      'lastError': serializer.toJson<String?>(lastError),
      'syncedAt': serializer.toJson<DateTime?>(syncedAt),
      'deleteRequested': serializer.toJson<bool>(deleteRequested),
    };
  }

  LocalRecord copyWith({
    String? id,
    String? payload,
    DateTime? createdAt,
    String? canton,
    String? parroquia,
    String? evento,
    String? organizacion,
    String? clasif,
    String? headNombre,
    String? headDoc,
    int? personas,
    String? docs,
    String? searchText,
    String? syncStatus,
    int? attempts,
    Value<String?> lastError = const Value.absent(),
    Value<DateTime?> syncedAt = const Value.absent(),
    bool? deleteRequested,
  }) => LocalRecord(
    id: id ?? this.id,
    payload: payload ?? this.payload,
    createdAt: createdAt ?? this.createdAt,
    canton: canton ?? this.canton,
    parroquia: parroquia ?? this.parroquia,
    evento: evento ?? this.evento,
    organizacion: organizacion ?? this.organizacion,
    clasif: clasif ?? this.clasif,
    headNombre: headNombre ?? this.headNombre,
    headDoc: headDoc ?? this.headDoc,
    personas: personas ?? this.personas,
    docs: docs ?? this.docs,
    searchText: searchText ?? this.searchText,
    syncStatus: syncStatus ?? this.syncStatus,
    attempts: attempts ?? this.attempts,
    lastError: lastError.present ? lastError.value : this.lastError,
    syncedAt: syncedAt.present ? syncedAt.value : this.syncedAt,
    deleteRequested: deleteRequested ?? this.deleteRequested,
  );
  LocalRecord copyWithCompanion(LocalRecordsCompanion data) {
    return LocalRecord(
      id: data.id.present ? data.id.value : this.id,
      payload: data.payload.present ? data.payload.value : this.payload,
      createdAt: data.createdAt.present ? data.createdAt.value : this.createdAt,
      canton: data.canton.present ? data.canton.value : this.canton,
      parroquia: data.parroquia.present ? data.parroquia.value : this.parroquia,
      evento: data.evento.present ? data.evento.value : this.evento,
      organizacion: data.organizacion.present
          ? data.organizacion.value
          : this.organizacion,
      clasif: data.clasif.present ? data.clasif.value : this.clasif,
      headNombre: data.headNombre.present
          ? data.headNombre.value
          : this.headNombre,
      headDoc: data.headDoc.present ? data.headDoc.value : this.headDoc,
      personas: data.personas.present ? data.personas.value : this.personas,
      docs: data.docs.present ? data.docs.value : this.docs,
      searchText: data.searchText.present
          ? data.searchText.value
          : this.searchText,
      syncStatus: data.syncStatus.present
          ? data.syncStatus.value
          : this.syncStatus,
      attempts: data.attempts.present ? data.attempts.value : this.attempts,
      lastError: data.lastError.present ? data.lastError.value : this.lastError,
      syncedAt: data.syncedAt.present ? data.syncedAt.value : this.syncedAt,
      deleteRequested: data.deleteRequested.present
          ? data.deleteRequested.value
          : this.deleteRequested,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LocalRecord(')
          ..write('id: $id, ')
          ..write('payload: $payload, ')
          ..write('createdAt: $createdAt, ')
          ..write('canton: $canton, ')
          ..write('parroquia: $parroquia, ')
          ..write('evento: $evento, ')
          ..write('organizacion: $organizacion, ')
          ..write('clasif: $clasif, ')
          ..write('headNombre: $headNombre, ')
          ..write('headDoc: $headDoc, ')
          ..write('personas: $personas, ')
          ..write('docs: $docs, ')
          ..write('searchText: $searchText, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('attempts: $attempts, ')
          ..write('lastError: $lastError, ')
          ..write('syncedAt: $syncedAt, ')
          ..write('deleteRequested: $deleteRequested')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    payload,
    createdAt,
    canton,
    parroquia,
    evento,
    organizacion,
    clasif,
    headNombre,
    headDoc,
    personas,
    docs,
    searchText,
    syncStatus,
    attempts,
    lastError,
    syncedAt,
    deleteRequested,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LocalRecord &&
          other.id == this.id &&
          other.payload == this.payload &&
          other.createdAt == this.createdAt &&
          other.canton == this.canton &&
          other.parroquia == this.parroquia &&
          other.evento == this.evento &&
          other.organizacion == this.organizacion &&
          other.clasif == this.clasif &&
          other.headNombre == this.headNombre &&
          other.headDoc == this.headDoc &&
          other.personas == this.personas &&
          other.docs == this.docs &&
          other.searchText == this.searchText &&
          other.syncStatus == this.syncStatus &&
          other.attempts == this.attempts &&
          other.lastError == this.lastError &&
          other.syncedAt == this.syncedAt &&
          other.deleteRequested == this.deleteRequested);
}

class LocalRecordsCompanion extends UpdateCompanion<LocalRecord> {
  final Value<String> id;
  final Value<String> payload;
  final Value<DateTime> createdAt;
  final Value<String> canton;
  final Value<String> parroquia;
  final Value<String> evento;
  final Value<String> organizacion;
  final Value<String> clasif;
  final Value<String> headNombre;
  final Value<String> headDoc;
  final Value<int> personas;
  final Value<String> docs;
  final Value<String> searchText;
  final Value<String> syncStatus;
  final Value<int> attempts;
  final Value<String?> lastError;
  final Value<DateTime?> syncedAt;
  final Value<bool> deleteRequested;
  final Value<int> rowid;
  const LocalRecordsCompanion({
    this.id = const Value.absent(),
    this.payload = const Value.absent(),
    this.createdAt = const Value.absent(),
    this.canton = const Value.absent(),
    this.parroquia = const Value.absent(),
    this.evento = const Value.absent(),
    this.organizacion = const Value.absent(),
    this.clasif = const Value.absent(),
    this.headNombre = const Value.absent(),
    this.headDoc = const Value.absent(),
    this.personas = const Value.absent(),
    this.docs = const Value.absent(),
    this.searchText = const Value.absent(),
    this.syncStatus = const Value.absent(),
    this.attempts = const Value.absent(),
    this.lastError = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.deleteRequested = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LocalRecordsCompanion.insert({
    required String id,
    required String payload,
    required DateTime createdAt,
    required String canton,
    required String parroquia,
    required String evento,
    required String organizacion,
    required String clasif,
    required String headNombre,
    required String headDoc,
    required int personas,
    required String docs,
    required String searchText,
    this.syncStatus = const Value.absent(),
    this.attempts = const Value.absent(),
    this.lastError = const Value.absent(),
    this.syncedAt = const Value.absent(),
    this.deleteRequested = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       payload = Value(payload),
       createdAt = Value(createdAt),
       canton = Value(canton),
       parroquia = Value(parroquia),
       evento = Value(evento),
       organizacion = Value(organizacion),
       clasif = Value(clasif),
       headNombre = Value(headNombre),
       headDoc = Value(headDoc),
       personas = Value(personas),
       docs = Value(docs),
       searchText = Value(searchText);
  static Insertable<LocalRecord> custom({
    Expression<String>? id,
    Expression<String>? payload,
    Expression<DateTime>? createdAt,
    Expression<String>? canton,
    Expression<String>? parroquia,
    Expression<String>? evento,
    Expression<String>? organizacion,
    Expression<String>? clasif,
    Expression<String>? headNombre,
    Expression<String>? headDoc,
    Expression<int>? personas,
    Expression<String>? docs,
    Expression<String>? searchText,
    Expression<String>? syncStatus,
    Expression<int>? attempts,
    Expression<String>? lastError,
    Expression<DateTime>? syncedAt,
    Expression<bool>? deleteRequested,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (payload != null) 'payload': payload,
      if (createdAt != null) 'created_at': createdAt,
      if (canton != null) 'canton': canton,
      if (parroquia != null) 'parroquia': parroquia,
      if (evento != null) 'evento': evento,
      if (organizacion != null) 'organizacion': organizacion,
      if (clasif != null) 'clasif': clasif,
      if (headNombre != null) 'head_nombre': headNombre,
      if (headDoc != null) 'head_doc': headDoc,
      if (personas != null) 'personas': personas,
      if (docs != null) 'docs': docs,
      if (searchText != null) 'search_text': searchText,
      if (syncStatus != null) 'sync_status': syncStatus,
      if (attempts != null) 'attempts': attempts,
      if (lastError != null) 'last_error': lastError,
      if (syncedAt != null) 'synced_at': syncedAt,
      if (deleteRequested != null) 'delete_requested': deleteRequested,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LocalRecordsCompanion copyWith({
    Value<String>? id,
    Value<String>? payload,
    Value<DateTime>? createdAt,
    Value<String>? canton,
    Value<String>? parroquia,
    Value<String>? evento,
    Value<String>? organizacion,
    Value<String>? clasif,
    Value<String>? headNombre,
    Value<String>? headDoc,
    Value<int>? personas,
    Value<String>? docs,
    Value<String>? searchText,
    Value<String>? syncStatus,
    Value<int>? attempts,
    Value<String?>? lastError,
    Value<DateTime?>? syncedAt,
    Value<bool>? deleteRequested,
    Value<int>? rowid,
  }) {
    return LocalRecordsCompanion(
      id: id ?? this.id,
      payload: payload ?? this.payload,
      createdAt: createdAt ?? this.createdAt,
      canton: canton ?? this.canton,
      parroquia: parroquia ?? this.parroquia,
      evento: evento ?? this.evento,
      organizacion: organizacion ?? this.organizacion,
      clasif: clasif ?? this.clasif,
      headNombre: headNombre ?? this.headNombre,
      headDoc: headDoc ?? this.headDoc,
      personas: personas ?? this.personas,
      docs: docs ?? this.docs,
      searchText: searchText ?? this.searchText,
      syncStatus: syncStatus ?? this.syncStatus,
      attempts: attempts ?? this.attempts,
      lastError: lastError ?? this.lastError,
      syncedAt: syncedAt ?? this.syncedAt,
      deleteRequested: deleteRequested ?? this.deleteRequested,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (payload.present) {
      map['payload'] = Variable<String>(payload.value);
    }
    if (createdAt.present) {
      map['created_at'] = Variable<DateTime>(createdAt.value);
    }
    if (canton.present) {
      map['canton'] = Variable<String>(canton.value);
    }
    if (parroquia.present) {
      map['parroquia'] = Variable<String>(parroquia.value);
    }
    if (evento.present) {
      map['evento'] = Variable<String>(evento.value);
    }
    if (organizacion.present) {
      map['organizacion'] = Variable<String>(organizacion.value);
    }
    if (clasif.present) {
      map['clasif'] = Variable<String>(clasif.value);
    }
    if (headNombre.present) {
      map['head_nombre'] = Variable<String>(headNombre.value);
    }
    if (headDoc.present) {
      map['head_doc'] = Variable<String>(headDoc.value);
    }
    if (personas.present) {
      map['personas'] = Variable<int>(personas.value);
    }
    if (docs.present) {
      map['docs'] = Variable<String>(docs.value);
    }
    if (searchText.present) {
      map['search_text'] = Variable<String>(searchText.value);
    }
    if (syncStatus.present) {
      map['sync_status'] = Variable<String>(syncStatus.value);
    }
    if (attempts.present) {
      map['attempts'] = Variable<int>(attempts.value);
    }
    if (lastError.present) {
      map['last_error'] = Variable<String>(lastError.value);
    }
    if (syncedAt.present) {
      map['synced_at'] = Variable<DateTime>(syncedAt.value);
    }
    if (deleteRequested.present) {
      map['delete_requested'] = Variable<bool>(deleteRequested.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LocalRecordsCompanion(')
          ..write('id: $id, ')
          ..write('payload: $payload, ')
          ..write('createdAt: $createdAt, ')
          ..write('canton: $canton, ')
          ..write('parroquia: $parroquia, ')
          ..write('evento: $evento, ')
          ..write('organizacion: $organizacion, ')
          ..write('clasif: $clasif, ')
          ..write('headNombre: $headNombre, ')
          ..write('headDoc: $headDoc, ')
          ..write('personas: $personas, ')
          ..write('docs: $docs, ')
          ..write('searchText: $searchText, ')
          ..write('syncStatus: $syncStatus, ')
          ..write('attempts: $attempts, ')
          ..write('lastError: $lastError, ')
          ..write('syncedAt: $syncedAt, ')
          ..write('deleteRequested: $deleteRequested, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $KvEntriesTable extends KvEntries
    with TableInfo<$KvEntriesTable, KvEntry> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KvEntriesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _keyMeta = const VerificationMeta('key');
  @override
  late final GeneratedColumn<String> key = GeneratedColumn<String>(
    'key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<String> value = GeneratedColumn<String>(
    'value',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [key, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'kv_entries';
  @override
  VerificationContext validateIntegrity(
    Insertable<KvEntry> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('key')) {
      context.handle(
        _keyMeta,
        key.isAcceptableOrUnknown(data['key']!, _keyMeta),
      );
    } else if (isInserting) {
      context.missing(_keyMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
        _valueMeta,
        value.isAcceptableOrUnknown(data['value']!, _valueMeta),
      );
    } else if (isInserting) {
      context.missing(_valueMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {key};
  @override
  KvEntry map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KvEntry(
      key: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}key'],
      )!,
      value: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}value'],
      )!,
    );
  }

  @override
  $KvEntriesTable createAlias(String alias) {
    return $KvEntriesTable(attachedDatabase, alias);
  }
}

class KvEntry extends DataClass implements Insertable<KvEntry> {
  final String key;
  final String value;
  const KvEntry({required this.key, required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['key'] = Variable<String>(key);
    map['value'] = Variable<String>(value);
    return map;
  }

  KvEntriesCompanion toCompanion(bool nullToAbsent) {
    return KvEntriesCompanion(key: Value(key), value: Value(value));
  }

  factory KvEntry.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KvEntry(
      key: serializer.fromJson<String>(json['key']),
      value: serializer.fromJson<String>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'key': serializer.toJson<String>(key),
      'value': serializer.toJson<String>(value),
    };
  }

  KvEntry copyWith({String? key, String? value}) =>
      KvEntry(key: key ?? this.key, value: value ?? this.value);
  KvEntry copyWithCompanion(KvEntriesCompanion data) {
    return KvEntry(
      key: data.key.present ? data.key.value : this.key,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KvEntry(')
          ..write('key: $key, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(key, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KvEntry && other.key == this.key && other.value == this.value);
}

class KvEntriesCompanion extends UpdateCompanion<KvEntry> {
  final Value<String> key;
  final Value<String> value;
  final Value<int> rowid;
  const KvEntriesCompanion({
    this.key = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  KvEntriesCompanion.insert({
    required String key,
    required String value,
    this.rowid = const Value.absent(),
  }) : key = Value(key),
       value = Value(value);
  static Insertable<KvEntry> custom({
    Expression<String>? key,
    Expression<String>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (key != null) 'key': key,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  KvEntriesCompanion copyWith({
    Value<String>? key,
    Value<String>? value,
    Value<int>? rowid,
  }) {
    return KvEntriesCompanion(
      key: key ?? this.key,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (key.present) {
      map['key'] = Variable<String>(key.value);
    }
    if (value.present) {
      map['value'] = Variable<String>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KvEntriesCompanion(')
          ..write('key: $key, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $LocalRecordsTable localRecords = $LocalRecordsTable(this);
  late final $KvEntriesTable kvEntries = $KvEntriesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [localRecords, kvEntries];
}

typedef $$LocalRecordsTableCreateCompanionBuilder =
    LocalRecordsCompanion Function({
      required String id,
      required String payload,
      required DateTime createdAt,
      required String canton,
      required String parroquia,
      required String evento,
      required String organizacion,
      required String clasif,
      required String headNombre,
      required String headDoc,
      required int personas,
      required String docs,
      required String searchText,
      Value<String> syncStatus,
      Value<int> attempts,
      Value<String?> lastError,
      Value<DateTime?> syncedAt,
      Value<bool> deleteRequested,
      Value<int> rowid,
    });
typedef $$LocalRecordsTableUpdateCompanionBuilder =
    LocalRecordsCompanion Function({
      Value<String> id,
      Value<String> payload,
      Value<DateTime> createdAt,
      Value<String> canton,
      Value<String> parroquia,
      Value<String> evento,
      Value<String> organizacion,
      Value<String> clasif,
      Value<String> headNombre,
      Value<String> headDoc,
      Value<int> personas,
      Value<String> docs,
      Value<String> searchText,
      Value<String> syncStatus,
      Value<int> attempts,
      Value<String?> lastError,
      Value<DateTime?> syncedAt,
      Value<bool> deleteRequested,
      Value<int> rowid,
    });

class $$LocalRecordsTableFilterComposer
    extends Composer<_$AppDatabase, $LocalRecordsTable> {
  $$LocalRecordsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get canton => $composableBuilder(
    column: $table.canton,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get parroquia => $composableBuilder(
    column: $table.parroquia,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get evento => $composableBuilder(
    column: $table.evento,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get organizacion => $composableBuilder(
    column: $table.organizacion,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get clasif => $composableBuilder(
    column: $table.clasif,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get headNombre => $composableBuilder(
    column: $table.headNombre,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get headDoc => $composableBuilder(
    column: $table.headDoc,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get personas => $composableBuilder(
    column: $table.personas,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get docs => $composableBuilder(
    column: $table.docs,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get searchText => $composableBuilder(
    column: $table.searchText,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get attempts => $composableBuilder(
    column: $table.attempts,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get deleteRequested => $composableBuilder(
    column: $table.deleteRequested,
    builder: (column) => ColumnFilters(column),
  );
}

class $$LocalRecordsTableOrderingComposer
    extends Composer<_$AppDatabase, $LocalRecordsTable> {
  $$LocalRecordsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get payload => $composableBuilder(
    column: $table.payload,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get createdAt => $composableBuilder(
    column: $table.createdAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get canton => $composableBuilder(
    column: $table.canton,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get parroquia => $composableBuilder(
    column: $table.parroquia,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get evento => $composableBuilder(
    column: $table.evento,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get organizacion => $composableBuilder(
    column: $table.organizacion,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get clasif => $composableBuilder(
    column: $table.clasif,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get headNombre => $composableBuilder(
    column: $table.headNombre,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get headDoc => $composableBuilder(
    column: $table.headDoc,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get personas => $composableBuilder(
    column: $table.personas,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get docs => $composableBuilder(
    column: $table.docs,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get searchText => $composableBuilder(
    column: $table.searchText,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get attempts => $composableBuilder(
    column: $table.attempts,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastError => $composableBuilder(
    column: $table.lastError,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get deleteRequested => $composableBuilder(
    column: $table.deleteRequested,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$LocalRecordsTableAnnotationComposer
    extends Composer<_$AppDatabase, $LocalRecordsTable> {
  $$LocalRecordsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get payload =>
      $composableBuilder(column: $table.payload, builder: (column) => column);

  GeneratedColumn<DateTime> get createdAt =>
      $composableBuilder(column: $table.createdAt, builder: (column) => column);

  GeneratedColumn<String> get canton =>
      $composableBuilder(column: $table.canton, builder: (column) => column);

  GeneratedColumn<String> get parroquia =>
      $composableBuilder(column: $table.parroquia, builder: (column) => column);

  GeneratedColumn<String> get evento =>
      $composableBuilder(column: $table.evento, builder: (column) => column);

  GeneratedColumn<String> get organizacion => $composableBuilder(
    column: $table.organizacion,
    builder: (column) => column,
  );

  GeneratedColumn<String> get clasif =>
      $composableBuilder(column: $table.clasif, builder: (column) => column);

  GeneratedColumn<String> get headNombre => $composableBuilder(
    column: $table.headNombre,
    builder: (column) => column,
  );

  GeneratedColumn<String> get headDoc =>
      $composableBuilder(column: $table.headDoc, builder: (column) => column);

  GeneratedColumn<int> get personas =>
      $composableBuilder(column: $table.personas, builder: (column) => column);

  GeneratedColumn<String> get docs =>
      $composableBuilder(column: $table.docs, builder: (column) => column);

  GeneratedColumn<String> get searchText => $composableBuilder(
    column: $table.searchText,
    builder: (column) => column,
  );

  GeneratedColumn<String> get syncStatus => $composableBuilder(
    column: $table.syncStatus,
    builder: (column) => column,
  );

  GeneratedColumn<int> get attempts =>
      $composableBuilder(column: $table.attempts, builder: (column) => column);

  GeneratedColumn<String> get lastError =>
      $composableBuilder(column: $table.lastError, builder: (column) => column);

  GeneratedColumn<DateTime> get syncedAt =>
      $composableBuilder(column: $table.syncedAt, builder: (column) => column);

  GeneratedColumn<bool> get deleteRequested => $composableBuilder(
    column: $table.deleteRequested,
    builder: (column) => column,
  );
}

class $$LocalRecordsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $LocalRecordsTable,
          LocalRecord,
          $$LocalRecordsTableFilterComposer,
          $$LocalRecordsTableOrderingComposer,
          $$LocalRecordsTableAnnotationComposer,
          $$LocalRecordsTableCreateCompanionBuilder,
          $$LocalRecordsTableUpdateCompanionBuilder,
          (
            LocalRecord,
            BaseReferences<_$AppDatabase, $LocalRecordsTable, LocalRecord>,
          ),
          LocalRecord,
          PrefetchHooks Function()
        > {
  $$LocalRecordsTableTableManager(_$AppDatabase db, $LocalRecordsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LocalRecordsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LocalRecordsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LocalRecordsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> payload = const Value.absent(),
                Value<DateTime> createdAt = const Value.absent(),
                Value<String> canton = const Value.absent(),
                Value<String> parroquia = const Value.absent(),
                Value<String> evento = const Value.absent(),
                Value<String> organizacion = const Value.absent(),
                Value<String> clasif = const Value.absent(),
                Value<String> headNombre = const Value.absent(),
                Value<String> headDoc = const Value.absent(),
                Value<int> personas = const Value.absent(),
                Value<String> docs = const Value.absent(),
                Value<String> searchText = const Value.absent(),
                Value<String> syncStatus = const Value.absent(),
                Value<int> attempts = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<DateTime?> syncedAt = const Value.absent(),
                Value<bool> deleteRequested = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalRecordsCompanion(
                id: id,
                payload: payload,
                createdAt: createdAt,
                canton: canton,
                parroquia: parroquia,
                evento: evento,
                organizacion: organizacion,
                clasif: clasif,
                headNombre: headNombre,
                headDoc: headDoc,
                personas: personas,
                docs: docs,
                searchText: searchText,
                syncStatus: syncStatus,
                attempts: attempts,
                lastError: lastError,
                syncedAt: syncedAt,
                deleteRequested: deleteRequested,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String payload,
                required DateTime createdAt,
                required String canton,
                required String parroquia,
                required String evento,
                required String organizacion,
                required String clasif,
                required String headNombre,
                required String headDoc,
                required int personas,
                required String docs,
                required String searchText,
                Value<String> syncStatus = const Value.absent(),
                Value<int> attempts = const Value.absent(),
                Value<String?> lastError = const Value.absent(),
                Value<DateTime?> syncedAt = const Value.absent(),
                Value<bool> deleteRequested = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LocalRecordsCompanion.insert(
                id: id,
                payload: payload,
                createdAt: createdAt,
                canton: canton,
                parroquia: parroquia,
                evento: evento,
                organizacion: organizacion,
                clasif: clasif,
                headNombre: headNombre,
                headDoc: headDoc,
                personas: personas,
                docs: docs,
                searchText: searchText,
                syncStatus: syncStatus,
                attempts: attempts,
                lastError: lastError,
                syncedAt: syncedAt,
                deleteRequested: deleteRequested,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$LocalRecordsTable, LocalRecord>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $LocalRecordsTable,
                    LocalRecord
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$LocalRecordsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $LocalRecordsTable,
      LocalRecord,
      $$LocalRecordsTableFilterComposer,
      $$LocalRecordsTableOrderingComposer,
      $$LocalRecordsTableAnnotationComposer,
      $$LocalRecordsTableCreateCompanionBuilder,
      $$LocalRecordsTableUpdateCompanionBuilder,
      (
        LocalRecord,
        BaseReferences<_$AppDatabase, $LocalRecordsTable, LocalRecord>,
      ),
      LocalRecord,
      PrefetchHooks Function()
    >;
typedef $$KvEntriesTableCreateCompanionBuilder = KvEntriesCompanion Function({
  required String key,
  required String value,
  Value<int> rowid,
});
typedef $$KvEntriesTableUpdateCompanionBuilder = KvEntriesCompanion Function({
  Value<String> key,
  Value<String> value,
  Value<int> rowid,
});

class $$KvEntriesTableFilterComposer
    extends Composer<_$AppDatabase, $KvEntriesTable> {
  $$KvEntriesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnFilters(column),
  );
}

class $$KvEntriesTableOrderingComposer
    extends Composer<_$AppDatabase, $KvEntriesTable> {
  $$KvEntriesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get key => $composableBuilder(
    column: $table.key,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get value => $composableBuilder(
    column: $table.value,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$KvEntriesTableAnnotationComposer
    extends Composer<_$AppDatabase, $KvEntriesTable> {
  $$KvEntriesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get key =>
      $composableBuilder(column: $table.key, builder: (column) => column);

  GeneratedColumn<String> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);
}

class $$KvEntriesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $KvEntriesTable,
          KvEntry,
          $$KvEntriesTableFilterComposer,
          $$KvEntriesTableOrderingComposer,
          $$KvEntriesTableAnnotationComposer,
          $$KvEntriesTableCreateCompanionBuilder,
          $$KvEntriesTableUpdateCompanionBuilder,
          (KvEntry, BaseReferences<_$AppDatabase, $KvEntriesTable, KvEntry>),
          KvEntry,
          PrefetchHooks Function()
        > {
  $$KvEntriesTableTableManager(_$AppDatabase db, $KvEntriesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$KvEntriesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$KvEntriesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$KvEntriesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> key = const Value.absent(),
            Value<String> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => KvEntriesCompanion(key: key, value: value, rowid: rowid),
          createCompanionCallback: ({
            required String key,
            required String value,
            Value<int> rowid = const Value.absent(),
          }) => KvEntriesCompanion.insert(key: key, value: value, rowid: rowid),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$KvEntriesTable, KvEntry>(table),
                  BaseReferences<_$AppDatabase, $KvEntriesTable, KvEntry>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$KvEntriesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $KvEntriesTable,
      KvEntry,
      $$KvEntriesTableFilterComposer,
      $$KvEntriesTableOrderingComposer,
      $$KvEntriesTableAnnotationComposer,
      $$KvEntriesTableCreateCompanionBuilder,
      $$KvEntriesTableUpdateCompanionBuilder,
      (KvEntry, BaseReferences<_$AppDatabase, $KvEntriesTable, KvEntry>),
      KvEntry,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$LocalRecordsTableTableManager get localRecords =>
      $$LocalRecordsTableTableManager(_db, _db.localRecords);
  $$KvEntriesTableTableManager get kvEntries =>
      $$KvEntriesTableTableManager(_db, _db.kvEntries);
}
