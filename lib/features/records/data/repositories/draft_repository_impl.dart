import 'package:register_help_app/core/database/app_database.dart';
import 'package:register_help_app/features/records/domain/repositories/draft_repository.dart';

class DraftRepositoryImpl implements DraftRepository {
  const DraftRepositoryImpl(this._db);
  final AppDatabase _db;

  static const _draftKey = 'registro_draft';

  /// Clave de una version anterior que precargaba lugar/organizacion; se borra al limpiar.
  static const _legacyLastKey = 'registro_last_used';

  @override
  Future<String?> load() => _db.getKv(_draftKey);

  @override
  Future<void> save(String json) => _db.setKv(_draftKey, json);

  @override
  Future<void> clear() async {
    await _db.deleteKv(_draftKey);
    await _db.deleteKv(_legacyLastKey);
  }
}
