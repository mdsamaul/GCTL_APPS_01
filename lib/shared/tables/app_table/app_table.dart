import 'package:flutter/material.dart';

class AppTableColumn<T> {
  const AppTableColumn({
    required this.label,
    required this.cellBuilder,
    this.flex = 1,
    this.sortable = false,
    this.alignment = Alignment.centerLeft,
    this.width,
  });

  final String label;
  final Widget Function(T item) cellBuilder;
  final int flex;
  final bool sortable;
  final Alignment alignment;
  final double? width;
}

class AppTable<T> extends StatelessWidget {
  const AppTable({
    super.key,
    required this.columns,
    required this.items,
    this.onRowTap,
    this.isLoading = false,
    this.emptyMessage = 'No data found',
    this.headerColor,
    this.rowHeight = 52,
    this.showBorder = true,
    this.stripeRows = true,
    this.selectedIndex,
    this.onSort,
  });

  final List<AppTableColumn<T>> columns;
  final List<T> items;
  final ValueChanged<T>? onRowTap;
  final bool isLoading;
  final String emptyMessage;
  final Color? headerColor;
  final double rowHeight;
  final bool showBorder;
  final bool stripeRows;
  final int? selectedIndex;
  final void Function(int columnIndex)? onSort;

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    if (items.isEmpty) {
      return Center(child: Text(emptyMessage));
    }

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Container(
        decoration: showBorder
            ? BoxDecoration(
                border: Border.all(
                  color: Theme.of(context).dividerColor,
                ),
                borderRadius: BorderRadius.circular(8),
              )
            : null,
        child: DataTable(
          headingRowColor: WidgetStatePropertyAll(
            headerColor ?? Theme.of(context).colorScheme.surfaceContainerHighest,
          ),
          dataRowMinHeight: rowHeight,
          dataRowMaxHeight: rowHeight,
          columns: columns.asMap().entries.map((entry) {
            final col = entry.value;
            return DataColumn(
              label: Text(col.label),
              onSort: col.sortable
                  ? (_, _) => onSort?.call(entry.key)
                  : null,
            );
          }).toList(),
          rows: items.asMap().entries.map((entry) {
            final index = entry.key;
            final item = entry.value;
            return DataRow(
              selected: selectedIndex == index,
              onSelectChanged: onRowTap != null ? (_) => onRowTap!(item) : null,
              color: stripeRows && index.isOdd
                  ? WidgetStatePropertyAll(
                      Theme.of(context).colorScheme.surfaceContainerLow,
                    )
                  : null,
              cells: columns
                  .map((col) => DataCell(col.cellBuilder(item)))
                  .toList(),
            );
          }).toList(),
        ),
      ),
    );
  }
}
