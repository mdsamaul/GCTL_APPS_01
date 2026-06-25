import 'package:gctl_apps/core/constants/storage/storage_constants.dart';
import 'package:hive_flutter/hive_flutter.dart';

class HiveStorageService {
  Box<dynamic>? _appBox;
  Box<dynamic>? _settingsBox;
  Box<dynamic>? _cacheBox;

  Future<void> init() async {
    await Hive.initFlutter();
    _appBox = await Hive.openBox<dynamic>(StorageConstants.hiveBoxName);
    _settingsBox =
        await Hive.openBox<dynamic>(StorageConstants.hiveSettingsBox);
    _cacheBox = await Hive.openBox<dynamic>(StorageConstants.hiveCacheBox);
  }

  Box<dynamic> get appBox =>
      _appBox ?? (throw StateError('HiveStorageService not initialized'));

  Box<dynamic> get settingsBox =>
      _settingsBox ?? (throw StateError('HiveStorageService not initialized'));

  Box<dynamic> get cacheBox =>
      _cacheBox ?? (throw StateError('HiveStorageService not initialized'));

  Future<void> write({
    required String key,
    required dynamic value,
    Box<dynamic>? box,
  }) async {
    await (box ?? appBox).put(key, value);
  }

  T? read<T>({required String key, Box<dynamic>? box}) {
    return (box ?? appBox).get(key) as T?;
  }

  Future<void> delete({required String key, Box<dynamic>? box}) async {
    await (box ?? appBox).delete(key);
  }

  Future<void> clear({Box<dynamic>? box}) async {
    await (box ?? appBox).clear();
  }
}
