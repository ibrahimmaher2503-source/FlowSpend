import 'package:supabase_flutter/supabase_flutter.dart' as supa;

import '../../../data/models/profile_model.dart';

/// Sealed class representing all possible auth states.
/// Named AppAuthState to avoid conflict with Supabase's AuthState.
sealed class AppAuthState {
  const AppAuthState();
}

class AuthInitial extends AppAuthState {
  const AuthInitial();
}

class AuthLoading extends AppAuthState {
  const AuthLoading();
}

class AuthAuthenticated extends AppAuthState {
  final supa.User user;
  final ProfileModel? profile;

  const AuthAuthenticated(this.user, {this.profile});

  bool get needsOnboarding => profile == null || !profile!.onboardingDone;
}

class AuthUnauthenticated extends AppAuthState {
  const AuthUnauthenticated();
}

class AuthError extends AppAuthState {
  final String message;
  const AuthError(this.message);
}
