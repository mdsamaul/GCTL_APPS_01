import 'package:flutter/material.dart';
import 'package:gctl_apps/shared/widgets/layout/feature_placeholder_screen.dart';

class ProductsScreen extends StatelessWidget {
  const ProductsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeaturePlaceholderScreen(
      title: 'Products',
      icon: Icons.inventory_2_outlined,
    );
  }
}
