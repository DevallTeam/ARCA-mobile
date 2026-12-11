import 'package:drift/drift.dart';

/// Un registro de ayuda guardado en el telefono. `payload` es el JSON exacto que recibe la API.
class LocalRecords extends Table {
  TextColumn get id => text()();
  TextColumn get payload => text()();
  DateTimeColumn get createdAt => dateTime()();
  TextColumn get canton => text()();
  TextColumn get parroquia => text()();
  TextColumn get evento => text()();
  TextColumn get organizacion => text()();
  TextColumn get clasif => text()();
  TextColumn get headNombre => text()();
  TextColumn get headDoc => text()();
  IntColumn get personas => integer()();

  /// Documentos de todo el hogar como `|doc1|doc2|` para busqueda y deteccion de repetidos.
  TextColumn get docs => text()();

  /// Texto en minusculas sin tildes para buscar.
  TextColumn get searchText => text()();

  /// pending | syncing | synced | error
  TextColumn get syncStatus => text().withDefault(const Constant('pending'))();
  IntColumn get attempts => integer().withDefault(const Constant(0))();
  TextColumn get lastError => text().nullable()();
  DateTimeColumn get syncedAt => dateTime().nullable()();

  /// El usuario lo elimino; si ya estaba en el servidor se borra alla antes de quitarlo.
  BoolColumn get deleteRequested =>
      boolean().withDefault(const Constant(false))();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

class KvEntries extends Table {
  TextColumn get key => text()();
  TextColumn get value => text()();

  @override
  Set<Column<Object>> get primaryKey => {key};
}
