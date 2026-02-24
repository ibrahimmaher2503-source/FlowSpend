import 'package:supabase_flutter/supabase_flutter.dart';

import 'app_config.dart';

class SupabaseConfig {
  static Future<void> init() async {
    await Supabase.initialize(
      url: AppConfig.supabaseUrl,
      anonKey: AppConfig.supabaseAnonKey,
      authOptions: const FlutterAuthClientOptions(
        authFlowType: AuthFlowType.pkce,
      ),
      realtimeClientOptions: const RealtimeClientOptions(eventsPerSecond: 2),
      storageOptions: const StorageClientOptions(retryAttempts: 3),
    );
  }

  static SupabaseClient get client => Supabase.instance.client;

  static Future<Session?> refreshSession() async {
    try {
      final response = await client.auth.refreshSession();
      return response.session;
    } catch (_) {
      return null;
    }
  }

  // Private constructor
  SupabaseConfig._();
}
