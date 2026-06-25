import 'package:flutter/material.dart';
import 'package:gctl_apps/app/bootstrap/app_bootstrap.dart';
import 'package:gctl_apps/shared/components/cards/app_card/app_card.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final config = AppBootstrap.config;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          AppCard(
            title: 'App Settings',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('App: ${config.appName}'),
                Text('Environment: ${config.env.environment.name}'),
                Text('API: ${config.apiBaseUrl}'),
                Text('Locale: ${config.defaultLocale}'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
