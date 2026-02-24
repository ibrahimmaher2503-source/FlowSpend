import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_styles.dart';
import '../../../core/router/app_routes.dart';
import '../../../shared/widgets/confirm_dialog.dart';
import '../../auth/providers/auth_provider.dart';

/// Settings tile for signing out with confirmation dialog.
class SignOutTile extends ConsumerWidget {
  const SignOutTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return ListTile(
      leading: const Icon(
        Icons.logout_rounded,
        color: AppColors.danger,
        size: 22,
      ),
      title: Text(
        'تسجيل الخروج',
        style: AppTextStyles.bodyLarge.copyWith(
          color: AppColors.danger,
        ),
      ),
      onTap: () => _handleSignOut(context, ref),
    );
  }

  Future<void> _handleSignOut(BuildContext context, WidgetRef ref) async {
    final confirmed = await ConfirmDialog.show(
      context,
      title: 'تسجيل الخروج',
      message: 'هل تريد تسجيل الخروج؟',
      confirmLabel: 'خروج',
      isDestructive: true,
      icon: Icons.logout_rounded,
    );

    if (!confirmed) return;
    if (!context.mounted) return;

    await ref.read(authProvider.notifier).signOut();

    if (context.mounted) {
      // Clear navigation stack and go to login
      context.go(AppRoutes.login);
    }
  }
}
