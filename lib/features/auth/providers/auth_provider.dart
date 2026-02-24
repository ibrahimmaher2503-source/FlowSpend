import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supa;

import '../../../core/config/hive_config.dart';
import '../../../core/errors/error_handler.dart';
import '../data/auth_repository.dart';
import 'auth_state.dart';

/// Notifier that manages the full auth lifecycle.
///
/// - build(): checks existing session, listens to auth stream
/// - signInWithGoogle(): calls repository, stream handles success
/// - signOut(): clears Hive + Riverpod state, navigates to /login
/// - On sign in: checks profile, creates if new, loads if existing
class AuthNotifier extends Notifier<AppAuthState> {
  late final AuthRepository _repo;
  StreamSubscription<supa.AuthState>? _authSub;

  @override
  AppAuthState build() {
    _repo = ref.watch(authRepositoryProvider);

    // Listen to Supabase auth state changes
    _authSub = _repo.onAuthStateChange.listen(_handleAuthEvent);

    // Dispose subscription when provider is disposed
    ref.onDispose(() => _authSub?.cancel());

    // Check current session synchronously
    final session = _repo.currentSession;
    if (session == null) return const AuthUnauthenticated();

    // Kick off async profile loading
    _loadAndSetProfile(_repo.currentUser!);
    return const AuthLoading();
  }

  Future<void> _loadAndSetProfile(supa.User user) async {
    state = await _loadOrCreateProfile(user);
  }

  /// Sign in with Google OAuth.
  Future<void> signInWithGoogle() async {
    state = const AuthLoading();
    try {
      final result = await _repo.signInWithGoogle();
      result.fold(
        (failure) => state = AuthError(failure.message),
        (_) {
          // Auth state change stream will handle navigation
        },
      );
    } catch (e) {
      final failure = ErrorHandler.handle(e);
      state = AuthError(failure.message);
    }
  }

  /// Sign out: clear all local data, reset state.
  Future<void> signOut() async {
    state = const AuthLoading();
    final result = await _repo.signOut();
    result.fold(
      (failure) => state = AuthError(failure.message),
      (_) async {
        await _clearAllLocalData();
        state = const AuthUnauthenticated();
      },
    );
  }

  /// Handle Supabase auth events from the stream.
  void _handleAuthEvent(supa.AuthState event) async {
    if (event.event == supa.AuthChangeEvent.signedIn && event.session != null) {
      final user = event.session!.user;
      state = await _loadOrCreateProfile(user);
    } else if (event.event == supa.AuthChangeEvent.signedOut) {
      await _clearAllLocalData();
      state = const AuthUnauthenticated();
    } else if (event.event == supa.AuthChangeEvent.tokenRefreshed) {
      // Session refreshed — no state change needed
    }
  }

  /// Load profile from DB. If new user, create profile + seed categories.
  Future<AppAuthState> _loadOrCreateProfile(supa.User user) async {
    try {
      var profile = await _repo.loadProfile(user.id);

      profile ??= await _repo.createProfile(user);

      return AuthAuthenticated(user, profile: profile);
    } catch (_) {
      return AuthAuthenticated(user);
    }
  }

  /// Reload profile data (e.g., after onboarding completes).
  Future<void> refreshProfile() async {
    final current = state;
    if (current is AuthAuthenticated) {
      state = await _loadOrCreateProfile(current.user);
    }
  }

  /// Clear all Hive boxes on sign out.
  Future<void> _clearAllLocalData() async {
    try {
      final settings = await Hive.openBox(HiveConfig.settingsBox);
      await settings.clear();

      for (final boxName in [
        HiveConfig.transactionsBox,
        HiveConfig.walletsBox,
        HiveConfig.categoriesBox,
        HiveConfig.syncQueueBox,
      ]) {
        if (Hive.isBoxOpen(boxName)) {
          await Hive.box(boxName).clear();
        }
      }
    } catch (_) {
      // Boxes may not be open yet — ignore
    }
  }
}

final authProvider = NotifierProvider<AuthNotifier, AppAuthState>(() {
  return AuthNotifier();
});
