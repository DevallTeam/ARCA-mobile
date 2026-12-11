import 'package:register_help_app/core/database/app_database.dart';

class DeviceLocalDataSource {
  const DeviceLocalDataSource(this._db);
  final AppDatabase _db;

  static const _nameKey = 'registrador';
  static const _doneKey = 'onboarding_done';

  Future<String> registrador() async => await _db.getKv(_nameKey) ?? '';
  Future<bool> onboardingDone() async => await _db.getKv(_doneKey) == '1';
  Future<void> saveRegistrador(String name) => _db.setKv(_nameKey, name);
  Future<void> setOnboardingDone() => _db.setKv(_doneKey, '1');
}
