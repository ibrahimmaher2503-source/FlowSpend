import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart' hide AuthException;
import '../core/errors/app_exception.dart';

/// Convenience accessor for the Supabase client singleton.
SupabaseClient get supabase => Supabase.instance.client;

/// Returns the current authenticated user's ID.
/// Throws [AuthException] if no user is authenticated.
String get currentUserId {
  final user = supabase.auth.currentUser;
  if (user == null) {
    throw const AuthException('No authenticated user');
  }
  return user.id;
}

/// Returns true if a valid user session exists.
bool get isAuthenticated => supabase.auth.currentSession != null;

/// Riverpod provider exposing the Supabase client for dependency injection.
final supabaseClientProvider = Provider<SupabaseClient>(
  (ref) => supabase,
);
