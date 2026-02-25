import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/auth/providers/auth_provider.dart';
import '../../features/auth/providers/auth_state.dart';
import 'app_routes.dart';

/// Public routes accessible without authentication.
const _publicRoutes = [
  AppRoutes.login,
  AppRoutes.register,
  AppRoutes.forgotPassword,
  AppRoutes.resetPassword,
];

/// Creates a GoRouter redirect function with Riverpod auth state.
///
/// Must be called inside a Riverpod-aware context with access to [ref].
///
/// **Behavior**:
/// - Redirects unauthenticated users to login
/// - Redirects authenticated users needing onboarding to /onboarding
/// - Redirects users in password recovery to /reset-password
/// - Allows navigation during loading to prevent redirect loops
/// - Prevents authenticated users from accessing public routes
String? Function(BuildContext, GoRouterState) createAuthGuard(Ref ref) {
  return (BuildContext context, GoRouterState state) {
    final authState = ref.read(authProvider);
    final location = state.matchedLocation;

    final isPublicRoute = _publicRoutes.contains(location);
    final isOnboarding = location == AppRoutes.onboarding;

    // Unauthenticated user trying to access protected route
    if (authState is AuthUnauthenticated || authState is AuthInitial) {
      if (!isPublicRoute) return AppRoutes.login;
      return null;
    }

    // Loading state — don't redirect
    if (authState is AuthLoading) return null;

    // Error state — send to login
    if (authState is AuthError) {
      if (!isPublicRoute) return AppRoutes.login;
      return null;
    }

    // Authenticated user
    if (authState is AuthAuthenticated) {
      // Password recovery — force to reset screen
      if (authState.isPasswordRecovery && location != AppRoutes.resetPassword) {
        return AppRoutes.resetPassword;
      }

      // Not onboarded — force to onboarding
      if (authState.needsOnboarding && !isOnboarding) {
        return AppRoutes.onboarding;
      }

      // Onboarded user trying to visit public/onboarding routes — send home
      if (!authState.needsOnboarding &&
          (isPublicRoute || isOnboarding)) {
        return AppRoutes.home;
      }
    }

    return null;
  };
}

/// Legacy guard placeholder - DEPRECATED.
/// Do not use. AppRouter now uses _authGuard() with direct Supabase session check.
/// For Riverpod-aware routing with onboarding checks, use createAuthGuard(ref).
@Deprecated('Use _authGuard in app_router.dart or createAuthGuard(ref) with Riverpod')
String? authGuard(BuildContext context, GoRouterState state) {
  return null;
}
