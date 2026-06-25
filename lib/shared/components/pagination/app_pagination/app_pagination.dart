import 'package:flutter/material.dart';
import 'package:gctl_apps/app/theme/dimensions/app_dimensions.dart';

class AppPagination extends StatelessWidget {
  const AppPagination({
    super.key,
    required this.currentPage,
    required this.totalPages,
    required this.onPageChanged,
    this.totalItems,
    this.pageSize = 20,
    this.showPageInfo = true,
    this.showFirstLast = true,
  });

  final int currentPage;
  final int totalPages;
  final ValueChanged<int> onPageChanged;
  final int? totalItems;
  final int pageSize;
  final bool showPageInfo;
  final bool showFirstLast;

  bool get _hasPrevious => currentPage > 1;
  bool get _hasNext => currentPage < totalPages;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        if (showFirstLast)
          IconButton(
            icon: const Icon(Icons.first_page),
            onPressed: _hasPrevious ? () => onPageChanged(1) : null,
          ),
        IconButton(
          icon: const Icon(Icons.chevron_left),
          onPressed: _hasPrevious ? () => onPageChanged(currentPage - 1) : null,
        ),
        if (showPageInfo)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: AppDimensions.spacingMd),
            child: Text(
              totalItems != null
                  ? 'Page $currentPage of $totalPages ($totalItems items)'
                  : 'Page $currentPage of $totalPages',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        IconButton(
          icon: const Icon(Icons.chevron_right),
          onPressed: _hasNext ? () => onPageChanged(currentPage + 1) : null,
        ),
        if (showFirstLast)
          IconButton(
            icon: const Icon(Icons.last_page),
            onPressed: _hasNext ? () => onPageChanged(totalPages) : null,
          ),
      ],
    );
  }
}
