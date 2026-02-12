import 'package:muebly/config/api_environment.dart';

class Endpoints {
  Endpoints._();

  static String get baseUrl => ApiEnvironment.effectiveBaseUrl;

  static String get apiVersion => ApiEnvironment.current.apiVersion;

  static String get refreshToken => '$apiVersion/auth/refresh';
}
