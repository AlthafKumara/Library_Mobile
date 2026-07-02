import 'package:hive_flutter/hive_flutter.dart';

class HiveService {
  static const String _settingsBox = 'settings';
  static const String _cacheBox = 'cache';

  static const String keyThemeMode = 'theme_mode';
  static const String keyLastSync = 'last_sync';

  Box get _settings => Hive.box(_settingsBox);
  Box get _cache => Hive.box(_cacheBox);

  String? getThemeMode() => _settings.get(keyThemeMode);
  Future<void> setThemeMode(String mode) => _settings.put(keyThemeMode, mode);

  T? getCache<T>(String key) => _cache.get(key) as T?;
  Future<void> setCache(String key, dynamic value) => _cache.put(key, value);
  Future<void> clearCache() => _cache.clear();
}
