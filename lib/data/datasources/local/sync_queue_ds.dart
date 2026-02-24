import 'package:hive_flutter/hive_flutter.dart';

import '../../../core/config/hive_config.dart';
import '../../hive/hive_sync_queue_item.dart';

class SyncQueueDs {
  Future<Box<HiveSyncQueueItem>> _openBox() async {
    if (Hive.isBoxOpen(HiveConfig.syncQueueBox)) {
      return Hive.box<HiveSyncQueueItem>(HiveConfig.syncQueueBox);
    }
    return Hive.openBox<HiveSyncQueueItem>(HiveConfig.syncQueueBox);
  }

  Future<void> addToQueue(HiveSyncQueueItem item) async {
    final box = await _openBox();
    await box.put(item.id, item);
  }

  Future<List<HiveSyncQueueItem>> getAll() async {
    final box = await _openBox();
    return box.values.toList();
  }

  Future<void> remove(String id) async {
    final box = await _openBox();
    await box.delete(id);
  }

  Future<void> clear() async {
    final box = await _openBox();
    await box.clear();
  }

  Future<List<HiveSyncQueueItem>> getPending() async {
    final box = await _openBox();
    final pending = box.values
        .where((item) => item.retryCount < 3)
        .toList()
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt));
    return pending;
  }
}
