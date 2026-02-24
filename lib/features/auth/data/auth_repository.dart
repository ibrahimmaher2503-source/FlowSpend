import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fpdart/fpdart.dart';
import 'package:supabase_flutter/supabase_flutter.dart' as supa;

import '../../../core/errors/error_handler.dart';
import '../../../core/errors/failure.dart';
import '../../../data/models/profile_model.dart';
import 'auth_remote_ds.dart';

/// Repository that combines auth operations with profile loading.
/// Uses `Either<Failure, T>` pattern consistent with other repos.
class AuthRepository {
  final AuthRemoteDs _authDs;

  AuthRepository(this._authDs);

  /// Sign in with Google OAuth.
  Future<Either<Failure, bool>> signInWithGoogle() async {
    try {
      final result = await _authDs.signInWithGoogle();
      return Right(result);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  /// Sign out and return success/failure.
  Future<Either<Failure, void>> signOut() async {
    try {
      await _authDs.signOut();
      return const Right(null);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  supa.User? get currentUser => _authDs.currentUser;
  supa.Session? get currentSession => _authDs.currentSession;
  bool get isAuthenticated => _authDs.currentUser != null;
  Stream<supa.AuthState> get onAuthStateChange => _authDs.onAuthStateChange;

  Future<supa.Session?> refreshSession() => _authDs.refreshSession();

  /// Load the user's profile from Supabase.
  Future<ProfileModel?> loadProfile(String userId) async {
    try {
      final data = await supa.Supabase.instance.client
          .from('profiles')
          .select()
          .eq('id', userId)
          .maybeSingle();
      if (data == null) return null;
      return ProfileModel.fromJson(data);
    } catch (_) {
      return null;
    }
  }

  /// Create a default profile for a new user.
  Future<ProfileModel?> createProfile(supa.User user) async {
    try {
      final profileData = {
        'id': user.id,
        'full_name':
            user.userMetadata?['full_name'] ?? user.userMetadata?['name'] ?? '',
        'avatar_url': user.userMetadata?['avatar_url'] ??
            user.userMetadata?['picture'] ??
            '',
        'default_currency': 'EGP',
        'onboarding_done': false,
        'created_at': DateTime.now().toIso8601String(),
      };

      await supa.Supabase.instance.client.from('profiles').upsert(profileData);

      return ProfileModel.fromJson(profileData);
    } catch (_) {
      return null;
    }
  }
}

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return AuthRepository(ref.watch(authRemoteDsProvider));
});
