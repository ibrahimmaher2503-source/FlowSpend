import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Remote data source for Supabase Auth operations.
class AuthRemoteDs {
  final GoTrueClient _auth;

  AuthRemoteDs(SupabaseClient client) : _auth = client.auth;

  /// Sign in with Google OAuth via PKCE flow.
  Future<bool> signInWithGoogle() async {
    final result = await _auth.signInWithOAuth(
      OAuthProvider.google,
      redirectTo: 'io.flowspend://login-callback',
    );
    return result;
  }

  /// Sign out completely.
  Future<void> signOut() => _auth.signOut();

  /// Current authenticated user (null if none).
  User? get currentUser => _auth.currentUser;

  /// Current session (null if expired or none).
  Session? get currentSession => _auth.currentSession;

  /// Stream of auth state changes.
  Stream<AuthState> get onAuthStateChange => _auth.onAuthStateChange;

  /// Try to refresh the current session.
  Future<Session?> refreshSession() async {
    try {
      final response = await _auth.refreshSession();
      return response.session;
    } catch (_) {
      return null;
    }
  }
}

final authRemoteDsProvider = Provider<AuthRemoteDs>((ref) {
  return AuthRemoteDs(Supabase.instance.client);
});
