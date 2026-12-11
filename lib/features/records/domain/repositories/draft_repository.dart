abstract interface class DraftRepository {
  Future<String?> load();
  Future<void> save(String json);
  Future<void> clear();
}
