abstract final class ApiEndpoints {
  static const String auth = '/auth';
  static const String login = '$auth/login';
  static const String logout = '$auth/logout';
  static const String refreshToken = '$auth/refresh';
  static const String me = '$auth/me';

  static const String users = '/users';
  static const String employees = '/employees';
  static const String customers = '/customers';
  static const String products = '/products';
  static const String inventory = '/inventory';
  static const String sales = '/sales';
  static const String reports = '/reports';
  static const String settings = '/settings';
  static const String dashboard = '/dashboard';
}
