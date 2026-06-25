import 'package:flutter/material.dart';
import 'package:gctl_apps/shared/components/cards/app_card/app_card.dart';
import 'package:gctl_apps/shared/widgets/empty/app_empty.dart';

class FeaturePlaceholderScreen extends StatelessWidget {
  const FeaturePlaceholderScreen({
    super.key,
    required this.title,
    this.description = 'Module ready for implementation',
    this.icon = Icons.layers_outlined,
  });

  final String title;
  final String description;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          AppCard(
            title: title,
            subtitle: description,
            trailing: Icon(icon, color: Theme.of(context).colorScheme.primary),
            child: AppEmpty(
              message: '$title module scaffold is ready.\nAdd your business logic in features/$title/',
              icon: icon,
            ),
          ),
        ],
      ),
    );
  }
}
