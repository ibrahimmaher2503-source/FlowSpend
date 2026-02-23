import 'package:hive_flutter/hive_flutter.dart';

class HiveConfig {
  // Box Names
  static const String transactionsBox = 'transactions';
  static const String walletsBox = 'wallets';
  static const String categoriesBox = 'categories';
  static const String syncQueueBox = 'syncQueue';
  static const String settingsBox = 'settings';

  static Future<void> init() async {
    await Hive.initFlutter();

    // Register Adapters here
    // Example: Hive.registerAdapter(HiveTransactionAdapter());
    // Example: Hive.registerAdapter(HiveWalletAdapter());
    // Example: Hive.registerAdapter(HiveCategoryAdapter());
    // Example: Hive.registerAdapter(HiveSyncQueueItemAdapter());

    // Open settings box right away, others can be opened when needed
    await Hive.openBox(settingsBox);
  }

  // Private constructor
  HiveConfig._();
}
