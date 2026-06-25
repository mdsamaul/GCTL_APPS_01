import 'package:flutter/material.dart';
import 'package:gctl_apps/shared/components/inputs/app_search/app_search.dart';
import 'package:gctl_apps/shared/components/pagination/app_pagination/app_pagination.dart';
import 'package:gctl_apps/shared/tables/app_table/app_table.dart';

class UsersScreen extends StatefulWidget {
  const UsersScreen({super.key});

  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  int _page = 1;
  final _searchController = TextEditingController();

  final _demoUsers = List.generate(
    25,
    (i) => _DemoUser(id: '${i + 1}', name: 'User ${i + 1}', email: 'user${i + 1}@gctl.app'),
  );

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const pageSize = 10;
    final filtered = _demoUsers
        .where((u) => u.name.toLowerCase().contains(_searchController.text.toLowerCase()))
        .toList();
    final totalPages = (filtered.length / pageSize).ceil().clamp(1, 999);
    final pageItems = filtered.skip((_page - 1) * pageSize).take(pageSize).toList();

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          AppSearch(
            controller: _searchController,
            hint: 'Search users...',
            onChanged: (_) => setState(() => _page = 1),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: AppTable<_DemoUser>(
              items: pageItems,
              columns: [
                AppTableColumn(label: 'ID', cellBuilder: (u) => Text(u.id)),
                AppTableColumn(label: 'Name', cellBuilder: (u) => Text(u.name)),
                AppTableColumn(label: 'Email', cellBuilder: (u) => Text(u.email)),
              ],
            ),
          ),
          AppPagination(
            currentPage: _page,
            totalPages: totalPages,
            totalItems: filtered.length,
            pageSize: pageSize,
            onPageChanged: (p) => setState(() => _page = p),
          ),
        ],
      ),
    );
  }
}

class _DemoUser {
  _DemoUser({required this.id, required this.name, required this.email});
  final String id;
  final String name;
  final String email;
}
