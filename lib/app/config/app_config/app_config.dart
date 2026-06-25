import 'package:gctl_apps/app/config/env/env_config.dart';
import 'package:gctl_apps/core/constants/app/app_constants.dart';

class AppConfig {
  const AppConfig({
    required this.env,
    this.pageSize = AppConstants.defaultPageSize,
    this.enableAnalytics = false,
    this.enableCrashReporting = false,
    this.defaultLocale = 'en',
    this.supportedLocales = const ['en', 'bn'],
  });

  final EnvConfig env;
  final int pageSize;
  final bool enableAnalytics;
  final bool enableCrashReporting;
  final String defaultLocale;
  final List<String> supportedLocales;

  String get appName => env.appName;
  String get apiBaseUrl => env.apiBaseUrl;
  bool get enableLogging => env.enableLogging;
}
