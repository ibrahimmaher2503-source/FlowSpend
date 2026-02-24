import 'package:hive/hive.dart';

part 'hive_sync_queue_item.g.dart';

@HiveType(typeId: 3)
class HiveSyncQueueItem extends HiveObject {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String table;

  @HiveField(2)
  final String operation;

  @HiveField(3)
  final String payload;

  @HiveField(4)
  final DateTime createdAt;

  @HiveField(5)
  int retryCount;

  HiveSyncQueueItem({
    required this.id,
    required this.table,
    required this.operation,
    required this.payload,
    required this.createdAt,
    this.retryCount = 0,
  });
}
