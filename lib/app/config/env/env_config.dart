enum AppEnvironment { dev, staging, prod }

class EnvConfig {
  const EnvConfig({
    this.environment = AppEnvironment.dev,
    this.apiBaseUrl = '',
    this.enableLogging = true,
    this.appName = 'GCTL Apps',
  });

  final AppEnvironment environment;
  final String apiBaseUrl;
  final bool enableLogging;
  final String appName;

  bool get isDev => environment == AppEnvironment.dev;
  bool get isStaging => environment == AppEnvironment.staging;
  bool get isProd => environment == AppEnvironment.prod;

  static EnvConfig fromEnvironment() {
    const env = String.fromEnvironment('ENV', defaultValue: 'dev');
    return switch (env) {
      'prod' => prod,
      'staging' => staging,
      _ => dev,
    };
  }

  static const EnvConfig dev = EnvConfig(
    environment: AppEnvironment.dev,
    apiBaseUrl: 'https://dev-api.gctl.app/v1',
    enableLogging: true,
    appName: 'GCTL Apps (Dev)',
  );

  static const EnvConfig staging = EnvConfig(
    environment: AppEnvironment.staging,
    apiBaseUrl: 'https://staging-api.gctl.app/v1',
    enableLogging: true,
    appName: 'GCTL Apps (Staging)',
  );

  static const EnvConfig prod = EnvConfig(
    environment: AppEnvironment.prod,
    apiBaseUrl: 'https://api.gctl.app/v1',
    enableLogging: false,
    appName: 'GCTL Apps',
  );
}
