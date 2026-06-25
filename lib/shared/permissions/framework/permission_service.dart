import 'package:gctl_apps/shared/auth/framework/auth_state.dart';
import 'package:gctl_apps/shared/auth/session/session_manager.dart';
import 'package:gctl_apps/shared/permissions/policies/permission_policy.dart';

class PermissionService {
  PermissionService({required this._sessionManager});

  final SessionManager _sessionManager;

  AuthUser? get _user => _sessionManager.state.user;

  bool hasPermission(String permission) {
    final user = _user;
    if (user == null) return false;
    if (user.permissions.contains('*')) return true;
    return user.permissions.contains(permission);
  }

  bool hasRole(String role) {
    final user = _user;
    if (user == null) return false;
    return user.roles.contains(role);
  }

  bool canAccess(PermissionPolicy policy) {
    final user = _user;
    if (user == null) return false;
    return policy.canAccess(
      userPermissions: user.permissions,
      userRoles: user.roles,
    );
  }

  bool canRead(String module) => hasPermission('$module:read') || hasPermission('read');
  bool canWrite(String module) => hasPermission('$module:write') || hasPermission('write');
  bool canDelete(String module) => hasPermission('$module:delete') || hasPermission('delete');
}
