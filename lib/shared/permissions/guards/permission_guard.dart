import 'package:flutter/material.dart';
import 'package:gctl_apps/app/di/injection/service_locator.dart';
import 'package:gctl_apps/shared/permissions/framework/permission_service.dart';
import 'package:gctl_apps/shared/permissions/policies/permission_policy.dart';
import 'package:gctl_apps/shared/widgets/empty/app_empty.dart';

class PermissionGuard extends StatelessWidget {
  const PermissionGuard({
    super.key,
    required this.child,
    this.policy = const PermissionPolicy(),
    this.fallback,
  });

  final Widget child;
  final PermissionPolicy policy;
  final Widget? fallback;

  @override
  Widget build(BuildContext context) {
    final canAccess = sl<PermissionService>().canAccess(policy);

    if (canAccess) return child;

    return fallback ??
        const AppEmpty(
          message: 'You do not have permission to view this content',
          icon: Icons.lock_outline,
        );
  }
}
