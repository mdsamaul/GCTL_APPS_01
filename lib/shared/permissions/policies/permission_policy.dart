class PermissionPolicy {
  const PermissionPolicy({
    this.requiredPermissions = const [],
    this.requiredRoles = const [],
    this.requireAll = false,
  });

  final List<String> requiredPermissions;
  final List<String> requiredRoles;
  final bool requireAll;

  bool canAccess({
    required List<String> userPermissions,
    required List<String> userRoles,
  }) {
    if (userPermissions.contains('*') || userRoles.contains('admin')) {
      return true;
    }

    if (requiredPermissions.isEmpty && requiredRoles.isEmpty) return true;

    if (requireAll) {
      final hasPerms =
          requiredPermissions.every(userPermissions.contains);
      final hasRoles = requiredRoles.every(userRoles.contains);
      return hasPerms && hasRoles;
    }

    final hasAnyPerm =
        requiredPermissions.any(userPermissions.contains);
    final hasAnyRole = requiredRoles.any(userRoles.contains);
    return hasAnyPerm || hasAnyRole;
  }
}
