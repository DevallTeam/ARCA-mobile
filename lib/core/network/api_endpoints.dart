/// Unico lugar con rutas HTTP. Documentadas en `.ai/docs/api.md`.
abstract final class ApiEndpoints {
  static const ping = '/sync/ping';
  static const syncRecords = '/sync/records';
  static String syncRecord(String id) => '/sync/records/$id';
  static const login = '/auth/login';
  static const me = '/auth/me';
  static const adminStats = '/admin/stats';
  static const adminRecords = '/admin/records';
  static String adminRecord(String id) => '/admin/records/$id';
  static const adminDuplicates = '/admin/duplicates';
  static String adminDuplicate(String tipo, String num) =>
      '/admin/duplicates/$tipo/$num';
  static const adminExport = '/admin/export.xlsx';
}
