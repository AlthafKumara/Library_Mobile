import 'package:hive_flutter/hive_flutter.dart';

class HiveService {
  static const String _cacheBox = 'cache';

  Box get _cache => Hive.box(_cacheBox);

  T? getCache<T>(String key) => _cache.get(key) as T?;
  Future<void> setCache(String key, dynamic value) => _cache.put(key, value);
  Future<void> clearCache() => _cache.clear();
}
