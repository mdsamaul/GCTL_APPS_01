import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:gctl_apps/app/di/injection/service_locator.dart';
import 'package:gctl_apps/app/router/routes/route_paths.dart';
import 'package:gctl_apps/shared/auth/framework/auth_service.dart';

class AppShell extends StatelessWidget {
  const AppShell({super.key, required this.child});

  final Widget child;

  static const _navItems = [
    (icon: Icons.dashboard_outlined, label: 'Dashboard', path: RoutePaths.dashboard),
    (icon: Icons.people_outline, label: 'Users', path: RoutePaths.users),
    (icon: Icons.badge_outlined, label: 'Employees', path: RoutePaths.employees),
    (icon: Icons.groups_outlined, label: 'Customers', path: RoutePaths.customers),
    (icon: Icons.inventory_2_outlined, label: 'Products', path: RoutePaths.products),
    (icon: Icons.warehouse_outlined, label: 'Inventory', path: RoutePaths.inventory),
    (icon: Icons.point_of_sale_outlined, label: 'Sales', path: RoutePaths.sales),
    (icon: Icons.bar_chart_outlined, label: 'Reports', path: RoutePaths.reports),
    (icon: Icons.settings_outlined, label: 'Settings', path: RoutePaths.settings),
  ];

  @override
  Widget build(BuildContext context) {
    final currentPath = GoRouterState.of(context).matchedLocation;

    return Scaffold(
      appBar: AppBar(
        title: Text(_titleForPath(currentPath)),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () async {
              await sl<AuthService>().logout();
              if (context.mounted) context.go(RoutePaths.login);
            },
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text('GCTL Apps', style: TextStyle(color: Colors.white, fontSize: 24)),
                  Text('Enterprise Foundation', style: TextStyle(color: Colors.white70)),
                ],
              ),
            ),
            ..._navItems.map(
              (item) => ListTile(
                leading: Icon(item.icon),
                title: Text(item.label),
                selected: currentPath == item.path,
                onTap: () {
                  Navigator.pop(context);
                  context.go(item.path);
                },
              ),
            ),
          ],
        ),
      ),
      body: child,
    );
  }

  String _titleForPath(String path) {
    for (final item in _navItems) {
      if (item.path == path) return item.label;
    }
    return 'GCTL Apps';
  }
}
