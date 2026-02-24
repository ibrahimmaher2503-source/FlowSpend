import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'app_routes.dart';
import 'route_guards.dart';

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

class AppRouter {
  static final GlobalKey<NavigatorState> rootNavigatorKey =
      GlobalKey<NavigatorState>(debugLabel: 'root');
  static final GlobalKey<NavigatorState> shellNavigatorKey =
      GlobalKey<NavigatorState>(debugLabel: 'shell');

  static final GoRouter router = GoRouter(
    navigatorKey: rootNavigatorKey,
    initialLocation: AppRoutes.home,
    debugLogDiagnostics: true,
    redirect: authGuard,
    routes: [
      // ----- Auth & Onboarding -----
      GoRoute(
        path: AppRoutes.login,
        builder: (context, state) => const PlaceholderScreen(title: 'Login'),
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
          // TODO: Replace with AppScaffold (TASK-031) when implemented
          return Scaffold(
            body: child,
            bottomNavigationBar: BottomNavigationBar(
              items: const [
                BottomNavigationBarItem(
                    icon: Icon(Icons.home), label: 'الرئيسية',),
                BottomNavigationBarItem(
                    icon: Icon(Icons.list), label: 'المعاملات',),
                BottomNavigationBarItem(
                    icon: Icon(Icons.analytics), label: 'التحليلات',),
              ],
              onTap: (index) {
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
                }
              },
            ),
          );
        },
        routes: [
          GoRoute(
            path: AppRoutes.home,
            pageBuilder: (context, state) => fadeSlideTransition(context, state,
                const PlaceholderScreen(title: 'Home / Dashboard'),),
          ),
          GoRoute(
            path: AppRoutes.transactions,
            pageBuilder: (context, state) => fadeSlideTransition(
                context, state, const PlaceholderScreen(title: 'Transactions'),),
          ),
          GoRoute(
            path: AppRoutes.analytics,
            pageBuilder: (context, state) => fadeSlideTransition(
                context, state, const PlaceholderScreen(title: 'Analytics'),),
          ),
          GoRoute(
            path: AppRoutes.budgets,
            pageBuilder: (context, state) => fadeSlideTransition(
                context, state, const PlaceholderScreen(title: 'Budgets'),),
          ),
          GoRoute(
            path: AppRoutes.settings,
            pageBuilder: (context, state) => fadeSlideTransition(
                context, state, const PlaceholderScreen(title: 'Settings'),),
          ),
        ],
      ),

      // ----- Specific Screens -----
      GoRoute(
        path: AppRoutes.addTransaction,
        parentNavigatorKey: rootNavigatorKey, // Full screen, outside bottom nav
        pageBuilder: (context, state) => slideUpTransition(
            context, state, const PlaceholderScreen(title: 'Add Transaction'),),
      ),
    ],
  );

  // Custom Transitions
  static CustomTransitionPage fadeSlideTransition(
      BuildContext context, GoRouterState state, Widget child,) {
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
            ).animate(CurvedAnimation(
              parent: animation,
              curve: Curves.easeOutCubic,
            ),),
            child: child,
          ),
        );
      },
    );
  }

  static CustomTransitionPage slideUpTransition(
      BuildContext context, GoRouterState state, Widget child,) {
    return CustomTransitionPage(
      key: state.pageKey,
      child: child,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        return SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0, 1),
            end: Offset.zero,
          ).animate(CurvedAnimation(
            parent: animation,
            curve: Curves.easeOutCubic,
          ),),
          child: child,
        );
      },
    );
  }
}
