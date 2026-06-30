import 'package:hive_flutter/hive_flutter.dart';

class LocalStorageService {
  static const String boxName = 'lok4code_box';

  Box get _box => Hive.box(boxName);

  Future<void> put<T>(String key, T value) async {
    await _box.put(key, value);
  }

  T? get<T>(String key) {
    return _box.get(key) as T?;
  }

  Future<void> delete(String key) async {
    await _box.delete(key);
  }

  Future<void> clear() async {
    await _box.clear();
  }
}
