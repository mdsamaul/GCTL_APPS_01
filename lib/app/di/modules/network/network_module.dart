import 'package:dio/dio.dart';
import 'package:gctl_apps/app/config/app_config/app_config.dart';
import 'package:gctl_apps/app/di/injection/service_locator.dart';
import 'package:gctl_apps/core/network/client/api_client.dart';
import 'package:gctl_apps/core/storage/secure/secure_storage_service.dart';
import 'package:gctl_apps/core/utils/logger/app_logger.dart';
import 'package:gctl_apps/shared/auth/session/session_manager.dart';

void registerNetworkModule({
  void Function()? onUnauthorized,
}) {
  sl.registerLazySingleton<Dio>(
    () => ApiClient.createDio(
      baseUrl: sl<AppConfig>().apiBaseUrl,
      logger: sl<AppLogger>(),
      getAccessToken: () => sl<SecureStorageService>().getAccessToken(),
      onUnauthorized: onUnauthorized ?? sl<SessionManager>().onUnauthorized,
      enableLogging: sl<AppConfig>().enableLogging,
    ),
  );

  sl.registerLazySingleton<ApiClient>(
    () => ApiClient(dio: sl<Dio>(), logger: sl<AppLogger>()),
  );
}
