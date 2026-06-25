import 'package:flutter/material.dart';
import 'package:gctl_apps/shared/widgets/layout/feature_placeholder_screen.dart';

class SalesScreen extends StatelessWidget {
  const SalesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeaturePlaceholderScreen(
      title: 'Sales',
      icon: Icons.point_of_sale_outlined,
    );
  }
}
