import 'package:register_help_app/features/records/domain/repositories/draft_repository.dart';

/// Borrador del formulario (registro a medias).
class DraftUseCases {
  const DraftUseCases(this._repo);
  final DraftRepository _repo;

  Future<String?> load() => _repo.load();
  Future<void> save(String json) => _repo.save(json);
  Future<void> clear() => _repo.clear();
}
