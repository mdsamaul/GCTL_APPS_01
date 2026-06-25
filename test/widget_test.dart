import 'package:flutter_test/flutter_test.dart';
import 'package:gctl_apps/app/config/app_config/app_config.dart';
import 'package:gctl_apps/app/config/env/env_config.dart';

void main() {
  test('AppConfig uses env values', () {
    const config = AppConfig(env: EnvConfig.dev);
    expect(config.appName, 'GCTL Apps (Dev)');
    expect(config.apiBaseUrl, contains('dev-api'));
  });
}
