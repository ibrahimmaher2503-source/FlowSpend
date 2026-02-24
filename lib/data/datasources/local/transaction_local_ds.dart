import 'package:hive_flutter/hive_flutter.dart';

import '../../../core/config/hive_config.dart';
import '../../hive/hive_transaction.dart';

class TransactionLocalDs {
  Future<Box<HiveTransaction>> _openBox() async {
    if (Hive.isBoxOpen(HiveConfig.transactionsBox)) {
      return Hive.box<HiveTransaction>(HiveConfig.transactionsBox);
    }
    return Hive.openBox<HiveTransaction>(HiveConfig.transactionsBox);
  }

  Future<List<HiveTransaction>> getAll() async {
    final box = await _openBox();
    return box.values.toList();
  }

  Future<void> insert(HiveTransaction transaction) async {
    final box = await _openBox();
    await box.put(transaction.id, transaction);
  }

  Future<void> update(HiveTransaction transaction) async {
    final box = await _openBox();
    await box.put(transaction.id, transaction);
  }

  Future<void> delete(String id) async {
    final box = await _openBox();
    await box.delete(id);
  }

  Future<List<HiveTransaction>> getByDateRange(
    DateTime from,
    DateTime to,
  ) async {
    final box = await _openBox();
    return box.values
        .where((t) => !t.date.isBefore(from) && !t.date.isAfter(to))
        .toList();
  }
}
