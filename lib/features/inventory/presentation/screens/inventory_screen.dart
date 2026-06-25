import 'package:flutter/material.dart';
import 'package:gctl_apps/shared/widgets/layout/feature_placeholder_screen.dart';

class InventoryScreen extends StatelessWidget {
  const InventoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeaturePlaceholderScreen(
      title: 'Inventory',
      icon: Icons.warehouse_outlined,
    );
  }
}
