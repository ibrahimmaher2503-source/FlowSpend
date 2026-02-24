import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

// Placeholder Auth State Provider (Replace with actual Riverpod implementation)
// For now, we simulate basic guard logic.

String? authGuard(BuildContext context, GoRouterState state) {
  // TODO: Replace with Riverpod auth state check
  final bool isAuthenticated = true; // ref.read(authProvider).isAuthenticated;
  final bool isOnboarded = true; // ref.read(profileProvider).hasCompletedOnboarding;

  final bool isGoingToLogin = state.matchedLocation == '/login';
  final bool isGoingToOnboarding = state.matchedLocation == '/onboarding';

  // 1. If not authenticated, force them to login
  // ignore: dead_code
  if (!isAuthenticated && !isGoingToLogin) {
    return '/login';
  }

  // 2. If authenticated but not onboarded, force them to onboarding
  // ignore: dead_code
  if (isAuthenticated && !isOnboarded && !isGoingToOnboarding) {
    return '/onboarding';
  }

  // 3. If authenticated and onboarded, but trying to go to login/onboarding, send to home
  // ignore: dead_code
  if (isAuthenticated &&
      isOnboarded &&
      (isGoingToLogin || isGoingToOnboarding)) {
    return '/';
  }

  // Null means no redirect needed
  return null;
}
