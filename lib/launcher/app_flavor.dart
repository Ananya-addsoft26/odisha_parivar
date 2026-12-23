/// Supported build environments for Odisha Paribar Mobile Application.
enum FlavorEnvironment {
  development,
  staging,
  production,
}

/// Global flavor configuration holding environment-specific API endpoints & flags.
class AppFlavor {
  AppFlavor._();

  static const String _customBaseUrl = String.fromEnvironment('API_BASE_URL');
  static FlavorEnvironment _environment = FlavorEnvironment.development;

  static FlavorEnvironment get environment => _environment;

  static void setFlavor(FlavorEnvironment env) {
    _environment = env;
  }

  static String get baseUrl {
    if (_customBaseUrl.isNotEmpty) {
      return _customBaseUrl;
    }
    switch (_environment) {
      case FlavorEnvironment.development:
        return 'https://dev-api.odishaparibar.odisha.gov.in/api/v1';
      case FlavorEnvironment.staging:
        return 'https://staging-api.odishaparibar.odisha.gov.in/api/v1';
      case FlavorEnvironment.production:
        return 'https://api.odishaparibar.odisha.gov.in/api/v1';
    }
  }

  /// Uses local mock auth in development when no real API_BASE_URL is configured.
  static bool get enableMockAuth =>
      _environment == FlavorEnvironment.development && _customBaseUrl.isEmpty;

  static String get appTitle {
    switch (_environment) {
      case FlavorEnvironment.development:
        return 'Odisha Paribar (Dev)';
      case FlavorEnvironment.staging:
        return 'Odisha Paribar (Staging)';
      case FlavorEnvironment.production:
        return 'Odisha Paribar';
    }
  }

  static bool get enableHttpLogs =>
      _environment != FlavorEnvironment.production;
}
