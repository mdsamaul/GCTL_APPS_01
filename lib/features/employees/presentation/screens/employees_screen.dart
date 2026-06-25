import 'package:flutter/material.dart';
import 'package:gctl_apps/shared/widgets/layout/feature_placeholder_screen.dart';

class EmployeesScreen extends StatelessWidget {
  const EmployeesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const FeaturePlaceholderScreen(
      title: 'Employees',
      icon: Icons.badge_outlined,
    );
  }
}
