import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/router/app_routes.dart';
import '../../../shared/animations/fade_slide_transition.dart';
import '../providers/auth_provider.dart';
import '../providers/auth_state.dart'
    show AppAuthState, AuthAuthenticated, AuthError, AuthLoading;
import '../widgets/google_sign_in_button.dart';

class LoginScreen extends ConsumerWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);

    // Navigate on auth state changes
    ref.listen<AppAuthState>(authProvider, (_, next) {
      if (next is AuthAuthenticated) {
        if (next.needsOnboarding) {
          context.go(AppRoutes.onboarding);
        } else {
          context.go(AppRoutes.home);
        }
      }
    });

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            children: [
              const Spacer(flex: 2),

              // Logo + branding
              FadeSlideTransition(
                delay: Duration.zero,
                child: Column(
                  children: [
                    const Text('💸', style: TextStyle(fontSize: 72)),
                    const SizedBox(height: AppSpacing.md),
                    Text(
                      'FlowSpend',
                      style: AppTextStyles.h1.copyWith(fontSize: 40),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      'سيطر على مصاريفك بذكاء',
                      style: AppTextStyles.bodyMedium.copyWith(
                        color: AppColors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),

              const Spacer(flex: 3),

              // Error message
              if (authState is AuthError)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: FadeSlideTransition(
                    delay: Duration.zero,
                    child: Container(
                      padding: const EdgeInsets.all(AppSpacing.md),
                      decoration: BoxDecoration(
                        color: AppColors.danger.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: AppColors.danger.withValues(alpha: 0.3),
                        ),
                      ),
                      child: Text(
                        authState.message,
                        style: AppTextStyles.bodySmall.copyWith(
                          color: AppColors.danger,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ),

              // Sign-in button
              FadeSlideTransition(
                delay: const Duration(milliseconds: 300),
                child: GoogleSignInButton(
                  isLoading: authState is AuthLoading,
                  onTap: () =>
                      ref.read(authProvider.notifier).signInWithGoogle(),
                ),
              ),

              const SizedBox(height: AppSpacing.lg),

              // Privacy note
              FadeSlideTransition(
                delay: const Duration(milliseconds: 500),
                child: Text(
                  'بياناتك محمية ومشفرة 🔒',
                  style: AppTextStyles.label.copyWith(
                    color: AppColors.textMuted,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),

              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
