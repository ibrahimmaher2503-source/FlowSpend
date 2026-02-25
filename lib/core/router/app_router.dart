import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../data/supabase_client.dart';
import '../../features/manage/screens/manage_screen.dart';
import '../../features/analytics/screens/analytics_screen.dart';
import '../../features/auth/screens/forgot_password_screen.dart';
import '../../features/auth/screens/login_screen.dart';
import '../../features/auth/screens/register_screen.dart';
import '../../features/auth/screens/reset_password_screen.dart';
import '../../features/settings/screens/settings_screen.dart';
import '../../features/settings/screens/wallets_screen.dart';
import '../../features/shopping_list/screens/shopping_list_screen.dart';
import '../../features/impulse_buy/screens/impulse_buy_screen.dart';
import '../../features/ai_insights/screens/ai_insights_screen.dart';
import '../../shared/widgets/app_scaffold.dart';
import 'app_routes.dart';

// Placeholder widget for testing routing
class PlaceholderScreen extends StatelessWidget {
  final String title;
  const PlaceholderScreen({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Center(child: Text('Screen: $title')),
    );
  }
}

// Public routes that don't require authentication
const _publicRoutes = [
  AppRoutes.login,
  AppRoutes.register,
  AppRoutes.forgotPassword,
  AppRoutes.resetPassword,
];

/// Auth guard that checks Supabase session
String? _authGuard(BuildContext context, GoRouterState state) {
  final location = state.matchedLocation;
  final isPublicRoute = _publicRoutes.contains(location);
  final authenticated = isAuthenticated; // from supabase_client.dart

  // Unauthenticated user trying to access protected route
  if (!authenticated && !isPublicRoute) {
    return AppRoutes.login;
  }

  // Authenticated user trying to visit public routes — send home
  if (authenticated && isPublicRoute) {
    return AppRoutes.home;
  }

  return null;
}

class AppRouter {
  static final GlobalKey<NavigatorState> rootNavigatorKey =
      GlobalKey<NavigatorState>(debugLabel: 'root');
  static final GlobalKey<NavigatorState> shellNavigatorKey =
      GlobalKey<NavigatorState>(debugLabel: 'shell');

  static final GoRouter router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: AppRoutes.home,
    debugLogDiagnostics: true,
    redirect: _authGuard,
    routes: [
      // ----- Auth & Onboarding -----
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: AppRoutes.register,
        builder: (context, state) => const RegisterScreen(),
      ),
      GoRoute(
        path: AppRoutes.forgotPassword,
        builder: (context, state) => const ForgotPasswordScreen(),
      ),
      GoRoute(
        path: AppRoutes.resetPassword,
        builder: (context, state) => const ResetPasswordScreen(),
      ),
      GoRoute(
        path: AppRoutes.onboarding,
        builder: (context, state) =>
            const PlaceholderScreen(title: 'Onboarding'),
      ),

      // ----- Main App Shell -----
      ShellRoute(
        navigatorKey: shellNavigatorKey,
        builder: (context, state, child) {
          return AppScaffold(
            currentIndex: _calculateIndex(state.uri.toString()),
            onTabChanged: (index) => _onTabChanged(context, index),
            body: child,
          );
        },
        routes: [
          GoRoute(
            path: AppRoutes.home,
            pageBuilder: (context, state) => fadeSlideTransition(
              context,
              state,
              const PlaceholderScreen(title: 'Home / Dashboard'),
            ),
          ),
          GoRoute(
            path: AppRoutes.transactions,
            pageBuilder: (context, state) => fadeSlideTransition(
              context,
              state,
              const PlaceholderScreen(title: 'Transactions'),
            ),
          ),
          GoRoute(
            path: AppRoutes.analytics,
            pageBuilder: (context, state) => fadeSlideTransition(
              context,
              state,
              const AnalyticsScreen(),
            ),
          ),
          GoRoute(
            path: AppRoutes.manage,
            pageBuilder: (context, state) => fadeSlideTransition(
              context,
              state,
              const ManageScreen(),
            ),
          ),
          GoRoute(
            path: AppRoutes.settings,
            pageBuilder: (context, state) => fadeSlideTransition(
              context,
              state,
              const SettingsScreen(),
            ),
          ),
        ],
      ),

      // ----- Specific Screens (Full screen, outside bottom nav) -----
      GoRoute(
        path: AppRoutes.addTransaction,
        parentNavigatorKey: rootNavigatorKey,
        pageBuilder: (context, state) => slideUpTransition(
          context,
          state,
          const PlaceholderScreen(title: 'Add Transaction'),
        ),
      ),
      GoRoute(
        path: AppRoutes.shoppingList,
        parentNavigatorKey: rootNavigatorKey,
        pageBuilder: (context, state) => fadeSlideTransition(
          context,
          state,
          const ShoppingListScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.impulseBuy,
        parentNavigatorKey: rootNavigatorKey,
        pageBuilder: (context, state) => fadeSlideTransition(
          context,
          state,
          const ImpulseBuyScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.wallets,
        parentNavigatorKey: rootNavigatorKey, // Full screen, outside bottom nav
        pageBuilder: (context, state) => slideUpTransition(
          context,
          state,
          const WalletsScreen(),
        ),
      ),
      GoRoute(
        path: AppRoutes.aiInsights,
        parentNavigatorKey: rootNavigatorKey, // Full screen, outside bottom nav
        pageBuilder: (context, state) => fadeSlideTransition(
          context,
          state,
          const AiInsightsScreen(),
        ),
      ),
    ],
  );

  // Custom Transitions
  static CustomTransitionPage fadeSlideTransition(
    BuildContext context,
    GoRouterState state,
    Widget child,
  ) {
    return CustomTransitionPage(
      key: state.pageKey,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return FadeTransition(
          opacity: CurveTween(curve: Curves.easeInOut).animate(animation),
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.05),
              end: Offset.zero,
            ).animate(
              CurvedAnimation(
                parent: animation,
                curve: Curves.easeOutCubic,
              ),
            ),
            child: child,
          ),
        );
      },
    );
  }

  static CustomTransitionPage slideUpTransition(
    BuildContext context,
    GoRouterState state,
    Widget child,
  ) {
    return CustomTransitionPage(
      key: state.pageKey,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 1),
            end: Offset.zero,
          ).animate(
            CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ),
          ),
          child: child,
        );
      },
    );
  }

  static int _calculateIndex(String location) {
    if (location == AppRoutes.home) return 0;
    if (location.startsWith(AppRoutes.transactions)) return 1;
    if (location.startsWith(AppRoutes.analytics)) return 2;
    if (location.startsWith(AppRoutes.manage)) return 3;
    if (location.startsWith(AppRoutes.settings)) return 4;
    return 0;
  }

  static void _onTabChanged(BuildContext context, int index) {
    switch (index) {
      case 0:
        context.go(AppRoutes.home);
        break;
      case 1:
        context.go(AppRoutes.transactions);
        break;
      case 2:
        context.go(AppRoutes.analytics);
        break;
      case 3:
        context.go(AppRoutes.manage);
        break;
      case 4:
        context.go(AppRoutes.settings);
        break;
    }
  }
}
