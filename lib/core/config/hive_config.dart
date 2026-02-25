import 'package:hive_flutter/hive_flutter.dart';
import '../../data/hive/hive_transaction.dart';
import '../../data/hive/hive_wallet.dart';
import '../../data/hive/hive_category.dart';
import '../../data/hive/hive_subscription.dart';
import '../../data/hive/hive_sync_queue_item.dart';
import '../../data/hive/hive_security_settings.dart';
import '../../data/hive/hive_impulse_buy.dart';
import '../../data/hive/hive_financial_health_score.dart';
import '../../data/hive/hive_monthly_insight.dart';

class HiveConfig {
  // Box Names
  static const String transactionsBox = 'transactions';
  static const String walletsBox = 'wallets';
  static const String categoriesBox = 'categories';
  static const String subscriptionsBox = 'subscriptions';
  static const String impulseBuysBox = 'impulseBuys';
  static const String syncQueueBox = 'syncQueue';
  static const String settingsBox = 'settings';
  static const String securitySettingsBox = 'security_settings';

  // AI Insights Box Names
  static const String financialHealthScoreBox = 'financial_health_scores';
  static const String monthlyInsightsBox = 'monthly_insights';

  // Reserved Hive Type IDs for AI Insights Feature (011-ai-insights)
  // TypeId 30: HiveFinancialHealthScore
  // TypeId 31: HiveMonthlyInsight
  // TypeId 32: Reserved for future AI entity
  // TypeId 33: Reserved for future AI entity
  // TypeId 34: Reserved for future AI entity

  static Future<void> init() async {
    await Hive.initFlutter();

    // Register Adapters
    Hive.registerAdapter(HiveTransactionAdapter());
    Hive.registerAdapter(HiveWalletAdapter());
    Hive.registerAdapter(HiveCategoryAdapter());
    Hive.registerAdapter(HiveSubscriptionAdapter());
    Hive.registerAdapter(HiveImpulseBuyAdapter());
    Hive.registerAdapter(HiveSyncQueueItemAdapter());
    Hive.registerAdapter(HiveSecuritySettingsAdapter());

    // AI Insights Adapters (011-ai-insights)
    Hive.registerAdapter(HiveFinancialHealthScoreAdapter());
    Hive.registerAdapter(HiveMonthlyInsightAdapter());

    // Open settings box right away, others can be opened when needed
    await Hive.openBox(settingsBox);
    await Hive.openBox(securitySettingsBox);
  }

  // Private constructor
  HiveConfig._();
}
