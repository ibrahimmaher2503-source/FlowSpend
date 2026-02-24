import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_text_styles.dart';
import '../providers/auth_provider.dart';
import '../services/biometric_service.dart';

/// Full-screen biometric lock overlay.
/// Shows when app resumes after inactivity timeout.
class BiometricLockScreen extends ConsumerStatefulWidget {
  const BiometricLockScreen({super.key});

  @override
  ConsumerState<BiometricLockScreen> createState() =>
      _BiometricLockScreenState();
}

class _BiometricLockScreenState extends ConsumerState<BiometricLockScreen> {
  int _failCount = 0;
  bool _isAuthenticating = false;

  @override
  void initState() {
    super.initState();
    // Attempt biometric auth immediately
    WidgetsBinding.instance.addPostFrameCallback((_) => _authenticate());
  }

  Future<void> _authenticate() async {
    if (_isAuthenticating) return;
    setState(() => _isAuthenticating = true);

    final biometric = ref.read(biometricServiceProvider);
    final success = await biometric.authenticate();

    if (!mounted) return;

    if (success) {
      biometric.recordActivity();
      Navigator.of(context).pop(true);
    } else {
      _failCount++;
      if (_failCount >= 3) {
        // Too many failures — sign out
        await ref.read(authProvider.notifier).signOut();
        if (mounted) {
          Navigator.of(context).pop(false);
        }
      }
    }

    if (mounted) {
      setState(() => _isAuthenticating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Lock icon
                Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.12),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.lock_rounded,
                    color: AppColors.primary,
                    size: 40,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),

                // App name
                Text(
                  'FlowSpend',
                  style: AppTextStyles.h2,
                ),
                const SizedBox(height: AppSpacing.sm),

                // Instruction
                Text(
                  'اضغط للتحقق من هويتك',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                  ),
                ),
                const SizedBox(height: AppSpacing.xl),

                // Fingerprint button
                GestureDetector(
                  onTap: _isAuthenticating ? null : _authenticate,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: _isAuthenticating
                          ? AppColors.surface
                          : AppColors.primary.withValues(alpha: 0.15),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppColors.primary.withValues(alpha: 0.4),
                        width: 2,
                      ),
                    ),
                    child: Center(
                      child: _isAuthenticating
                          ? const SizedBox(
                              width: 24,
                              height: 24,
                              child: CircularProgressIndicator(
                                color: AppColors.primary,
                                strokeWidth: 2,
                              ),
                            )
                          : const Icon(
                              Icons.fingerprint_rounded,
                              color: AppColors.primary,
                              size: 32,
                            ),
                    ),
                  ),
                ),

                if (_failCount > 0) ...[
                  const SizedBox(height: AppSpacing.md),
                  Text(
                    _failCount >= 2
                        ? 'محاولة أخيرة — بعدها هيتم تسجيل الخروج'
                        : 'فشل التحقق — حاول تاني',
                    style: AppTextStyles.bodySmall.copyWith(
                      color: AppColors.danger,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}
