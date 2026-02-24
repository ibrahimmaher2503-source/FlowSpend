import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../datasources/local/category_local_ds.dart';
import '../datasources/local/sync_queue_ds.dart';
import '../datasources/local/transaction_local_ds.dart';
import '../datasources/local/wallet_local_ds.dart';

import '../datasources/remote/ai_remote_ds.dart';
import '../datasources/remote/analytics_remote_ds.dart';
import '../datasources/remote/asset_remote_ds.dart';
import '../datasources/remote/category_remote_ds.dart';
import '../datasources/remote/impulse_buy_remote_ds.dart';
import '../datasources/remote/installment_remote_ds.dart';
import '../datasources/remote/profile_remote_ds.dart';
import '../datasources/remote/recurring_remote_ds.dart';
import '../datasources/remote/savings_goal_remote_ds.dart';
import '../datasources/remote/shopping_list_remote_ds.dart';
import '../datasources/remote/subscription_remote_ds.dart';
import '../datasources/remote/transaction_remote_ds.dart';
import '../datasources/remote/wallet_remote_ds.dart';

import 'ai_repository.dart';
import 'analytics_repository.dart';
import 'asset_repository.dart';
import 'category_repository.dart';
import 'impulse_buy_repository.dart';
import 'installment_repository.dart';
import 'profile_repository.dart';
import 'recurring_repository.dart';
import 'savings_goal_repository.dart';
import 'shopping_item_repository.dart';
import 'subscription_repository.dart';
import 'transaction_repository.dart';
import 'wallet_repository.dart';

final supabaseClientProvider =
    Provider<SupabaseClient>((ref) => Supabase.instance.client);

// Gemini model provider
final geminiModelProvider = Provider<GenerativeModel>((ref) {
  final apiKey = dotenv.env['GEMINI_API_KEY'] ?? '';
  return GenerativeModel(model: 'gemini-1.5-flash', apiKey: apiKey);
});

// Local DS Providers
final syncQueueDsProvider = Provider((ref) => SyncQueueDs());
final transactionLocalDsProvider = Provider((ref) => TransactionLocalDs());
final walletLocalDsProvider = Provider((ref) => WalletLocalDs());
final categoryLocalDsProvider = Provider((ref) => CategoryLocalDs());

// Remote DS Providers
final transactionRemoteDsProvider =
    Provider((ref) => TransactionRemoteDs(ref.watch(supabaseClientProvider)));
final walletRemoteDsProvider =
    Provider((ref) => WalletRemoteDs(ref.watch(supabaseClientProvider)));
final categoryRemoteDsProvider =
    Provider((ref) => CategoryRemoteDs(ref.watch(supabaseClientProvider)));
final assetRemoteDsProvider =
    Provider((ref) => AssetRemoteDs(ref.watch(supabaseClientProvider)));
final impulseBuyRemoteDsProvider =
    Provider((ref) => ImpulseBuyRemoteDs(ref.watch(supabaseClientProvider)));
final installmentRemoteDsProvider =
    Provider((ref) => InstallmentRemoteDs(ref.watch(supabaseClientProvider)));
final profileRemoteDsProvider =
    Provider((ref) => ProfileRemoteDs(ref.watch(supabaseClientProvider)));
final recurringRemoteDsProvider =
    Provider((ref) => RecurringRemoteDs(ref.watch(supabaseClientProvider)));
final savingsGoalRemoteDsProvider =
    Provider((ref) => SavingsGoalRemoteDs(ref.watch(supabaseClientProvider)));
final shoppingListRemoteDsProvider =
    Provider((ref) => ShoppingListRemoteDs(ref.watch(supabaseClientProvider)));
final subscriptionRemoteDsProvider =
    Provider((ref) => SubscriptionRemoteDs(ref.watch(supabaseClientProvider)));
final analyticsRemoteDsProvider =
    Provider((ref) => AnalyticsRemoteDs(ref.watch(supabaseClientProvider)));
final aiRemoteDsProvider =
    Provider((ref) => AiRemoteDs(ref.watch(geminiModelProvider)));

// Repository Providers
final transactionRepositoryProvider =
    Provider<TransactionRepository>((ref) => TransactionRepositoryImpl(
          ref.watch(transactionRemoteDsProvider),
          ref.watch(transactionLocalDsProvider),
          ref.watch(syncQueueDsProvider),
        ),);

final walletRepositoryProvider =
    Provider<WalletRepository>((ref) => WalletRepositoryImpl(
          ref.watch(walletRemoteDsProvider),
          ref.watch(walletLocalDsProvider),
          ref.watch(syncQueueDsProvider),
        ),);

final categoryRepositoryProvider =
    Provider<CategoryRepository>((ref) => CategoryRepositoryImpl(
          ref.watch(categoryRemoteDsProvider),
          ref.watch(categoryLocalDsProvider),
          ref.watch(syncQueueDsProvider),
        ),);

final assetRepositoryProvider =
    Provider<AssetRepository>((ref) => AssetRepositoryImpl(
          ref.watch(assetRemoteDsProvider),
          ref.watch(syncQueueDsProvider),
        ),);

final impulseBuyRepositoryProvider =
    Provider<ImpulseBuyRepository>((ref) => ImpulseBuyRepositoryImpl(
          ref.watch(impulseBuyRemoteDsProvider),
          ref.watch(syncQueueDsProvider),
        ),);

final installmentRepositoryProvider =
    Provider<InstallmentRepository>((ref) => InstallmentRepositoryImpl(
          ref.watch(installmentRemoteDsProvider),
          ref.watch(syncQueueDsProvider),
        ),);

final profileRepositoryProvider =
    Provider<ProfileRepository>((ref) => ProfileRepositoryImpl(
          ref.watch(profileRemoteDsProvider),
          ref.watch(syncQueueDsProvider),
        ),);

final recurringRepositoryProvider =
    Provider<RecurringRepository>((ref) => RecurringRepositoryImpl(
          ref.watch(recurringRemoteDsProvider),
          ref.watch(syncQueueDsProvider),
        ),);

final savingsGoalRepositoryProvider =
    Provider<SavingsGoalRepository>((ref) => SavingsGoalRepositoryImpl(
          ref.watch(savingsGoalRemoteDsProvider),
          ref.watch(syncQueueDsProvider),
        ),);

final shoppingItemRepositoryProvider =
    Provider<ShoppingItemRepository>((ref) => ShoppingItemRepositoryImpl(
          ref.watch(shoppingListRemoteDsProvider),
          ref.watch(syncQueueDsProvider),
        ),);

final subscriptionRepositoryProvider =
    Provider<SubscriptionRepository>((ref) => SubscriptionRepositoryImpl(
          ref.watch(subscriptionRemoteDsProvider),
          ref.watch(syncQueueDsProvider),
        ),);

final analyticsRepositoryProvider =
    Provider<AnalyticsRepository>((ref) => AnalyticsRepositoryImpl(
          ref.watch(analyticsRemoteDsProvider),
        ),);

final aiRepositoryProvider = Provider<AiRepository>((ref) => AiRepositoryImpl(
      ref.watch(aiRemoteDsProvider),
    ),);
