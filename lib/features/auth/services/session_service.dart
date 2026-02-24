import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supa;

import '../../../core/config/hive_config.dart';
import '../providers/auth_state.dart';

/// Service for checking, restoring, and managing session persistence.
///
/// Supabase handles token persistence automatically via flutter_secure_storage.
/// This service adds app-level session state checking for startup routing.
class SessionService {
  /// Check the current session state for startup routing.
  AppAuthState checkSession() {
    final session = supa.Supabase.instance.client.auth.currentSession;

    if (session == null) return const AuthUnauthenticated();

    // Check if token is expired
    if (session.isExpired) {
      return const AuthUnauthenticated(); // Will try refresh in auth provider
    }

    // Valid session — check onboarding
    final onboardingDone = _getOnboardingDone();
    if (!onboardingDone) {
      return AuthAuthenticated(session.user);
    }

    return AuthAuthenticated(session.user);
  }

  /// Attempt to restore an expired session.
  Future<bool> restoreSession() async {
    try {
      final response =
          await supa.Supabase.instance.client.auth.refreshSession();
      return response.session != null;
    } catch (_) {
      return false;
    }
  }

  /// Clear all session-related data.
  Future<void> clearSession() async {
    try {
      await supa.Supabase.instance.client.auth.signOut();
      final box = await Hive.openBox(HiveConfig.settingsBox);
      await box.delete('onboarding_done');
    } catch (_) {
      // Ignore errors during cleanup
    }
  }

  /// Save a flag indicating the session was active.
  void saveSessionLocally() {
    try {
      final box = Hive.box(HiveConfig.settingsBox);
      box.put('last_session_time', DateTime.now().millisecondsSinceEpoch);
    } catch (_) {
      // Ignore if box not open
    }
  }

  bool _getOnboardingDone() {
    try {
      final box = Hive.box(HiveConfig.settingsBox);
      return box.get('onboardingDone', defaultValue: false) as bool;
    } catch (_) {
      return false;
    }
  }
}

final sessionServiceProvider = Provider<SessionService>((ref) {
  return SessionService();
});
