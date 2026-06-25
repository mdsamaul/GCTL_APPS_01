import 'package:gctl_apps/app/config/app_config/app_config.dart';
import 'package:gctl_apps/app/di/injection/service_locator.dart';
import 'package:gctl_apps/core/storage/cache/cache_manager.dart';
import 'package:gctl_apps/core/utils/logger/app_logger.dart';

void registerCoreModule(AppConfig config) {
  sl.registerLazySingleton<AppConfig>(() => config);
  sl.registerLazySingleton<AppLogger>(() => AppLogger());
  sl.registerLazySingleton<CacheManager>(() => CacheManager());
}
