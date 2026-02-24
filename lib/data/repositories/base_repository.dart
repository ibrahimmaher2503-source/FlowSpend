import 'dart:convert';
import 'package:fpdart/fpdart.dart';
import 'package:uuid/uuid.dart';

import '../../core/errors/failure.dart';
import '../datasources/local/sync_queue_ds.dart';
import '../hive/hive_sync_queue_item.dart';

abstract class BaseRepository {
  final SyncQueueDs _syncQueue;

  BaseRepository(this._syncQueue);

  // Template method: write offline-first
  Future<Either<Failure, T>> writeOfflineFirst<T>({
    required String table,
    required String operation,
    required Map<String, dynamic> payload,
    required Future<void> Function() localWrite,
    required Future<T> Function() remoteWrite,
  }) async {
    try {
      await localWrite();
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }

    try {
      final result = await remoteWrite();
      return Right(result);
    } catch (e) {
      // Remote failed — add to sync queue
      final item = HiveSyncQueueItem(
        id: const Uuid().v4(),
        table: table,
        operation: operation,
        payload: jsonEncode(payload),
        createdAt: DateTime.now(),
      );
      await _syncQueue.addToQueue(item);

      // Return local result anyway (optimistic)
      return const Left(NetworkFailure()); // caller handles this gracefully
    }
  }
}
