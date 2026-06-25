import 'package:flutter/material.dart';
import 'package:gctl_apps/shared/widgets/layout/feature_placeholder_screen.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeaturePlaceholderScreen(
      title: 'Reports',
      icon: Icons.bar_chart_outlined,
    );
  }
}
