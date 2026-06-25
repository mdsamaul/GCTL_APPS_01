import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:gctl_apps/app/config/app_config/app_config.dart';
import 'package:gctl_apps/app/config/env/env_config.dart';
import 'package:gctl_apps/app/di/injection/service_locator.dart';
import 'package:gctl_apps/app/di/register/register_dependencies.dart';
import 'package:gctl_apps/core/utils/logger/app_logger.dart';
import 'package:gctl_apps/shared/auth/session/session_manager.dart';

abstract final class AppBootstrap {
  static late AppConfig config;
  static late AppLogger logger;

  static Future<void> init({EnvConfig? envConfig}) async {
    WidgetsFlutterBinding.ensureInitialized();

    await SystemChrome.setPreferredOrientations([
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ]);

    config = AppConfig(env: envConfig ?? EnvConfig.fromEnvironment());
    await registerDependencies(envConfig: config.env);

    logger = sl<AppLogger>();
    logger.info('App initialized: ${config.appName}');

    await sl<SessionManager>().init();
  }
}
