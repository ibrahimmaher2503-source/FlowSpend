import 'package:flutter_dotenv/flutter_dotenv.dart';

class AppConfig {
  static Future<void> init() async {
    await dotenv.load(fileName: '.env');
  }

  static String get supabaseUrl => dotenv.env['SUPABASE_URL'] ?? '';
  static String get supabaseAnonKey => dotenv.env['SUPABASE_ANON_KEY'] ?? '';

  static String get geminiApiKey => dotenv.env['GEMINI_API_KEY'] ?? '';
  static String get goldApiKey => dotenv.env['GOLD_API_KEY'] ?? '';
  static String get exchangeRateApiKey =>
      dotenv.env['EXCHANGE_RATE_API_KEY'] ?? '';

  // Private constructor
  AppConfig._();
}
