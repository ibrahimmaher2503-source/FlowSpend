import 'package:hive_flutter/hive_flutter.dart';
import '../../data/hive/hive_transaction.dart';
import '../../data/hive/hive_wallet.dart';
import '../../data/hive/hive_category.dart';
import '../../data/hive/hive_sync_queue_item.dart';

class HiveConfig {
  // Box Names
  static const String transactionsBox = 'transactions';
  static const String walletsBox = 'wallets';
  static const String categoriesBox = 'categories';
  static const String syncQueueBox = 'syncQueue';
  static const String settingsBox = 'settings';

  static Future<void> init() async {
    await Hive.initFlutter();

    // Register Adapters
    Hive.registerAdapter(HiveTransactionAdapter());
    Hive.registerAdapter(HiveWalletAdapter());
    Hive.registerAdapter(HiveCategoryAdapter());
    Hive.registerAdapter(HiveSyncQueueItemAdapter());

    // Open settings box right away, others can be opened when needed
    await Hive.openBox(settingsBox);
  }

  // Private constructor
  HiveConfig._();
}
