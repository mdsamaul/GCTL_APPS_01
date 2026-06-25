import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gctl_apps/app/di/injection/service_locator.dart';
import 'package:gctl_apps/app/bootstrap/app_bootstrap.dart';
import 'package:gctl_apps/app/localization/delegates/app_localizations_delegate.dart';
import 'package:gctl_apps/app/router/app_router.dart';
import 'package:gctl_apps/app/theme/app_theme.dart';
import 'package:gctl_apps/shared/auth/session/session_manager.dart';

class GctlApp extends ConsumerWidget {
  const GctlApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = AppRouter.createRouter(refreshListenable: sl<SessionManager>());

    return MaterialApp.router(
      title: AppBootstrap.config.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.light,
      locale: Locale(AppBootstrap.config.defaultLocale),
      supportedLocales: AppLocalizationsDelegate.supportedLocales,
      localizationsDelegates: AppLocalizationsDelegate.localizationsDelegates,
      routerConfig: router,
    );
  }
}
