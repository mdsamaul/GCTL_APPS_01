import 'package:flutter/material.dart';
import 'package:gctl_apps/app/theme/dimensions/app_dimensions.dart';
import 'package:gctl_apps/shared/components/cards/app_card/app_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const stats = [
      ('Users', '120', Icons.people_outline),
      ('Products', '450', Icons.inventory_2_outlined),
      ('Sales', '89', Icons.point_of_sale_outlined),
      ('Reports', '12', Icons.bar_chart_outlined),
    ];

    return Padding(
      padding: const EdgeInsets.all(AppDimensions.spacingMd),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Dashboard', style: Theme.of(context).textTheme.headlineMedium),
          const SizedBox(height: AppDimensions.spacingMd),
          GridView.count(
            shrinkWrap: true,
            crossAxisCount: 2,
            crossAxisSpacing: AppDimensions.spacingMd,
            mainAxisSpacing: AppDimensions.spacingMd,
            childAspectRatio: 1.4,
            children: stats
                .map(
                  (item) => AppCard(
                    title: item.$1,
                    trailing: Icon(item.$3),
                    child: Text(
                      item.$2,
                      style: Theme.of(context).textTheme.displaySmall,
                    ),
                  ),
                )
                .toList(),
          ),
        ],
      ),
    );
  }
}
