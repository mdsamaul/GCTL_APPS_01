import 'package:equatable/equatable.dart';

class AppRole extends Equatable {
  const AppRole({
    required this.id,
    required this.name,
    this.permissions = const [],
  });

  final String id;
  final String name;
  final List<String> permissions;

  @override
  List<Object?> get props => [id, name, permissions];
}

abstract final class AppRoles {
  static const admin = AppRole(
    id: 'admin',
    name: 'Administrator',
    permissions: ['*'],
  );

  static const manager = AppRole(
    id: 'manager',
    name: 'Manager',
    permissions: ['read', 'write', 'report'],
  );

  static const user = AppRole(
    id: 'user',
    name: 'User',
    permissions: ['read'],
  );
}
