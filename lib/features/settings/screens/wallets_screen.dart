import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_spacing.dart';
import '../../../core/constants/app_strings.dart';
import '../../../data/models/wallet_model.dart';
import '../widgets/wallet_tile.dart';
import '../widgets/wallet_edit_sheet.dart';
import '../widgets/transfer_sheet.dart';
import '../providers/wallets_provider.dart';
import '../../auth/providers/auth_provider.dart';
import '../../auth/providers/auth_state.dart';

/// Wallets management screen
///
/// Features:
/// - Reorderable list of wallets
/// - Add new wallet (FAB)
/// - Edit existing wallet (tap tile)
/// - Transfer funds between wallets (transfer button)
/// - Toggle wallet visibility
/// - Reorder wallets via drag and drop
class WalletsScreen extends ConsumerStatefulWidget {
  const WalletsScreen({super.key});

  @override
  ConsumerState<WalletsScreen> createState() => _WalletsScreenState();
}

class _WalletsScreenState extends ConsumerState<WalletsScreen> {
  bool _isReordering = false;

  @override
  Widget build(BuildContext context) {
    final walletsAsync = ref.watch(walletsNotifierProvider);
    final authState = ref.watch(authProvider);
    final userId = authState is AuthAuthenticated ? authState.user.id : '';

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        elevation: 0,
        title: const Text(
          AppStrings.manageWallets,
          style: TextStyle(
            color: AppColors.textPrimary,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.textPrimary),
          onPressed: () => Navigator.of(context).pop(),
        ),
        actions: [
          // Transfer funds button
          IconButton(
            icon: const Icon(Icons.swap_horiz, color: AppColors.textPrimary),
            onPressed: () => _showTransferSheet(context, ref, userId),
            tooltip: AppStrings.transferFunds,
          ),
          // Reorder toggle button
          IconButton(
            icon: Icon(
              _isReordering ? Icons.done : Icons.reorder,
              color: AppColors.textPrimary,
            ),
            onPressed: () {
              setState(() {
                _isReordering = !_isReordering;
              });
            },
            tooltip: _isReordering ? AppStrings.done : AppStrings.reorder,
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _showWalletEditSheet(context, ref, userId, null),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.textPrimary,
        icon: const Icon(Icons.add),
        label: const Text(AppStrings.addWallet),
      ),
      body: walletsAsync.when(
        data: (wallets) {
          if (wallets.isEmpty) {
            return _buildEmptyState(context, ref, userId);
          }

          if (_isReordering) {
            return _buildReorderableList(wallets, ref, userId);
          } else {
            return _buildNormalList(wallets, ref, userId);
          }
        },
        loading: () => const Center(
          child: CircularProgressIndicator(
            color: AppColors.primary,
          ),
        ),
        error: (error, stack) => Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(
                Icons.error_outline,
                color: AppColors.danger,
                size: 48,
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                '${AppStrings.errorOccurred}: ${error.toString()}',
                style: const TextStyle(color: AppColors.textSecondary),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: AppSpacing.md),
              ElevatedButton(
                onPressed: () {
                  ref.read(walletsNotifierProvider.notifier).reload();
                },
                child: const Text(AppStrings.retry),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context, WidgetRef ref, String userId) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(
            Icons.account_balance_wallet_outlined,
            size: 64,
            color: AppColors.textMuted,
          ),
          const SizedBox(height: AppSpacing.md),
          const Text(
            AppStrings.noWalletsYet,
            style: TextStyle(
              color: AppColors.textSecondary,
              fontSize: 16,
            ),
          ),
          const SizedBox(height: AppSpacing.md),
          ElevatedButton.icon(
            onPressed: () => _showWalletEditSheet(context, ref, userId, null),
            icon: const Icon(Icons.add),
            label: const Text(AppStrings.addWallet),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primary,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.lg,
                vertical: AppSpacing.md,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNormalList(
      List<WalletModel> wallets,
      WidgetRef ref,
      String userId,
    ) {
    return ListView.builder(
      padding: const EdgeInsets.all(AppSpacing.md),
      itemCount: wallets.length,
      itemBuilder: (context, index) {
        final wallet = wallets[index];
        return WalletTile(
          wallet: wallet,
          onTap: () => _showWalletEditSheet(context, ref, userId, wallet),
          onToggleVisibility: () {
            ref
                .read(walletsNotifierProvider.notifier)
                .toggleVisibility(wallet.id);
          },
          isReorderable: false,
        );
      },
    );
  }

  Widget _buildReorderableList(
      List<WalletModel> wallets,
      WidgetRef ref,
      String userId,
    ) {
    return ReorderableListView.builder(
      padding: const EdgeInsets.all(AppSpacing.md),
      itemCount: wallets.length,
      onReorder: (oldIndex, newIndex) {
        ref.read(walletsNotifierProvider.notifier).reorderWallets(
              oldIndex,
              newIndex,
            );
      },
      itemBuilder: (context, index) {
        final wallet = wallets[index];
        return WalletTile(
          key: ValueKey(wallet.id),
          wallet: wallet,
          onTap: () => _showWalletEditSheet(context, ref, userId, wallet),
          onToggleVisibility: () {
            ref
                .read(walletsNotifierProvider.notifier)
                .toggleVisibility(wallet.id);
          },
          isReorderable: true,
        );
      },
    );
  }

  void _showWalletEditSheet(
    BuildContext context,
    WidgetRef ref,
    String userId,
    WalletModel? wallet,
  ) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => WalletEditSheet(
        wallet: wallet,
        userId: userId,
      ),
    ).then((result) {
      if (result != null) {
        if (wallet == null) {
          // Create new wallet
          ref.read(walletsNotifierProvider.notifier).createWallet(result);
        } else {
          // Update existing wallet
          ref.read(walletsNotifierProvider.notifier).updateWallet(result);
        }
      }
    });
  }

  void _showTransferSheet(
    BuildContext context,
    WidgetRef ref,
    String userId,
  ) {
    final walletsAsync = ref.read(walletsNotifierProvider);
    final wallets = walletsAsync.hasValue ? walletsAsync.value! : <WalletModel>[];

    if (wallets.length < 2) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(AppStrings.needTwoWallets),
          backgroundColor: AppColors.danger,
        ),
      );
      return;
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => TransferSheet(
        wallets: wallets,
        userId: userId,
      ),
    ).then((result) {
      if (result != null && result is Map<String, dynamic>) {
        ref.read(walletsNotifierProvider.notifier).transferFunds(
              fromWalletId: result['fromWalletId'],
              toWalletId: result['toWalletId'],
              amount: result['amount'],
              userId: userId,
              note: result['note'],
            );

        if (!mounted) return;
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(AppStrings.transferSuccessful),
            backgroundColor: AppColors.success,
          ),
        );
      }
    });
  }
}
