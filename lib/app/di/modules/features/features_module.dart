import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:gctl_apps/app/di/injection/service_locator.dart';
import 'package:gctl_apps/shared/auth/framework/auth_service.dart';
import 'package:gctl_apps/shared/auth/session/session_manager.dart';
import 'package:gctl_apps/shared/auth/tokens/token_manager.dart';
import 'package:gctl_apps/shared/permissions/framework/permission_service.dart';

void registerFeaturesModule() {
  sl.registerLazySingleton<TokenManager>(
    () => TokenManager(secureStorage: sl()),
  );

  sl.registerLazySingleton<SessionManager>(
    () => SessionManager(tokenManager: sl()),
  );

  sl.registerLazySingleton<AuthService>(
    () => AuthServiceImpl(
      apiClient: sl(),
      tokenManager: sl(),
      sessionManager: sl(),
      appConfig: sl(),
    ),
  );

  sl.registerLazySingleton<PermissionService>(
    () => PermissionService(sessionManager: sl()),
  );

  sl.registerLazySingleton<Connectivity>(() => Connectivity());
}
