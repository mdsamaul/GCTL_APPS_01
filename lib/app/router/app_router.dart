import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:gctl_apps/app/di/injection/service_locator.dart';
import 'package:gctl_apps/app/router/guards/auth_guard.dart';
import 'package:gctl_apps/app/router/observers/app_route_observer.dart';
import 'package:gctl_apps/app/router/routes/route_paths.dart';
import 'package:gctl_apps/features/auth/presentation/screens/login_screen.dart';
import 'package:gctl_apps/features/auth/presentation/screens/splash_screen.dart';
import 'package:gctl_apps/features/customers/presentation/screens/customers_screen.dart';
import 'package:gctl_apps/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:gctl_apps/features/employees/presentation/screens/employees_screen.dart';
import 'package:gctl_apps/features/inventory/presentation/screens/inventory_screen.dart';
import 'package:gctl_apps/features/products/presentation/screens/products_screen.dart';
import 'package:gctl_apps/features/reports/presentation/screens/reports_screen.dart';
import 'package:gctl_apps/features/sales/presentation/screens/sales_screen.dart';
import 'package:gctl_apps/features/settings/presentation/screens/settings_screen.dart';
import 'package:gctl_apps/features/users/presentation/screens/users_screen.dart';
import 'package:gctl_apps/shared/auth/session/session_manager.dart';
import 'package:gctl_apps/shared/widgets/layout/app_shell.dart';

class AppRouter {
  AppRouter._();

  static final AppRouteObserver routeObserver = AppRouteObserver();

  static GoRouter createRouter({Listenable? refreshListenable}) {
    final authGuard = AuthGuard(sessionManager: sl<SessionManager>());

    return GoRouter(
      initialLocation: RoutePaths.splash,
      debugLogDiagnostics: true,
      refreshListenable: refreshListenable ?? sl<SessionManager>(),
      redirect: authGuard.redirect,
      observers: [routeObserver],
      routes: [
        GoRoute(
          path: RoutePaths.splash,
          name: RouteNames.splash,
          builder: (context, state) => const SplashScreen(),
        ),
        GoRoute(
          path: RoutePaths.login,
          name: RouteNames.login,
          builder: (context, state) => const LoginScreen(),
        ),
        ShellRoute(
          builder: (context, state, child) => AppShell(child: child),
          routes: [
            GoRoute(
              path: RoutePaths.dashboard,
              name: RouteNames.dashboard,
              builder: (context, state) => const DashboardScreen(),
            ),
            GoRoute(
              path: RoutePaths.users,
              name: RouteNames.users,
              builder: (context, state) => const UsersScreen(),
            ),
            GoRoute(
              path: RoutePaths.employees,
              name: RouteNames.employees,
              builder: (context, state) => const EmployeesScreen(),
            ),
            GoRoute(
              path: RoutePaths.customers,
              name: RouteNames.customers,
              builder: (context, state) => const CustomersScreen(),
            ),
            GoRoute(
              path: RoutePaths.products,
              name: RouteNames.products,
              builder: (context, state) => const ProductsScreen(),
            ),
            GoRoute(
              path: RoutePaths.inventory,
              name: RouteNames.inventory,
              builder: (context, state) => const InventoryScreen(),
            ),
            GoRoute(
              path: RoutePaths.sales,
              name: RouteNames.sales,
              builder: (context, state) => const SalesScreen(),
            ),
            GoRoute(
              path: RoutePaths.reports,
              name: RouteNames.reports,
              builder: (context, state) => const ReportsScreen(),
            ),
            GoRoute(
              path: RoutePaths.settings,
              name: RouteNames.settings,
              builder: (context, state) => const SettingsScreen(),
            ),
          ],
        ),
      ],
    );
  }
}
