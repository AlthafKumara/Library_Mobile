import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  static void init() {
    // Any other synchronous app init if needed
  }

  static String get baseUrl {
    return dotenv.env['BASE_URL'] ?? 'http://localhost:8080';
  }
}
