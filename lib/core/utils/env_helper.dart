
import 'package:flutter_dotenv/flutter_dotenv.dart';

class Env {
  static String get baseUrl =>
      dotenv.env['WEATHER_BASE_URL'] ?? '';

  static String get apiKey =>
      dotenv.env['WEATHER_API_KEY'] ?? '';
}
