import 'package:hive_flutter/hive_flutter.dart';

import '../../../core/config/hive_config.dart';
import '../../hive/hive_wallet.dart';

class WalletLocalDs {
  Future<Box<HiveWallet>> _openBox() async {
    if (Hive.isBoxOpen(HiveConfig.walletsBox)) {
      return Hive.box<HiveWallet>(HiveConfig.walletsBox);
    }
    return Hive.openBox<HiveWallet>(HiveConfig.walletsBox);
  }

  Future<List<HiveWallet>> getAll() async {
    final box = await _openBox();
    return box.values.toList();
  }

  Future<HiveWallet?> getById(String id) async {
    final box = await _openBox();
    return box.get(id);
  }

  Future<void> insert(HiveWallet wallet) async {
    final box = await _openBox();
    await box.put(wallet.id, wallet);
  }

  Future<void> update(HiveWallet wallet) async {
    final box = await _openBox();
    await box.put(wallet.id, wallet);
  }

  Future<void> delete(String id) async {
    final box = await _openBox();
    await box.delete(id);
  }
}
