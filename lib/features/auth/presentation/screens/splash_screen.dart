import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:gctl_apps/app/di/injection/service_locator.dart';
import 'package:gctl_apps/app/router/routes/route_paths.dart';
import 'package:gctl_apps/shared/auth/framework/auth_service.dart';
import 'package:gctl_apps/shared/widgets/loading/app_loading.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _bootstrap();
  }

  Future<void> _bootstrap() async {
    await Future<void>.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;

    final user = await sl<AuthService>().getCurrentUser();
    if (!mounted) return;

    if (user != null) {
      context.go(RoutePaths.dashboard);
    } else {
      context.go(RoutePaths.login);
    }
  }

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: AppLoading(message: 'Starting GCTL Apps...'),
    );
  }
}
