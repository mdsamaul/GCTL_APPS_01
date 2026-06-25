import 'package:gctl_apps/app/config/app_config/app_config.dart';
import 'package:gctl_apps/app/config/env/env_config.dart';
import 'package:gctl_apps/app/di/injection/service_locator.dart';
import 'package:gctl_apps/app/di/modules/core/core_module.dart';
import 'package:gctl_apps/app/di/modules/features/features_module.dart';
import 'package:gctl_apps/app/di/modules/network/network_module.dart';
import 'package:gctl_apps/app/di/modules/storage/storage_module.dart';
import 'package:gctl_apps/shared/auth/session/session_manager.dart';

Future<void> registerDependencies({
  EnvConfig? envConfig,
}) async {
  if (sl.isRegistered<AppConfig>()) return;

  final env = envConfig ?? EnvConfig.fromEnvironment();
  final config = AppConfig(env: env);

  registerCoreModule(config);
  await registerStorageModule();
  registerFeaturesModule();
  registerNetworkModule(
    onUnauthorized: () => sl<SessionManager>().onUnauthorized(),
  );
}
