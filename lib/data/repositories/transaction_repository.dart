import 'dart:async';
import 'package:fpdart/fpdart.dart';

import '../../core/errors/error_handler.dart';
import '../../core/errors/failure.dart';
import '../models/transaction_model.dart';
import '../datasources/local/sync_queue_ds.dart';
import '../datasources/local/transaction_local_ds.dart';
import '../datasources/remote/transaction_remote_ds.dart';
import '../hive/hive_transaction.dart';
import 'base_repository.dart';

abstract class TransactionRepository {
  Future<Either<Failure, List<TransactionModel>>> getAll(
    String userId, {
    DateTime? dateFrom,
    DateTime? dateTo,
    String? categoryId,
    String? type,
    String? projectTag,
  });
  Future<Either<Failure, TransactionModel>> getById(String id);
  Future<Either<Failure, TransactionModel>> insert(TransactionModel tx);
  Future<Either<Failure, TransactionModel>> update(TransactionModel tx);
  Future<Either<Failure, void>> softDelete(String id);
  Future<Either<Failure, Map<String, dynamic>>> getMonthlySummary(
      String userId, DateTime month,);
  Future<Either<Failure, List<Map<String, dynamic>>>> getCategorySpending(
      String userId, DateTime month,);
}

class TransactionRepositoryImpl extends BaseRepository
    implements TransactionRepository {
  final TransactionRemoteDs _remote;
  final TransactionLocalDs _local;

  TransactionRepositoryImpl(this._remote, this._local, SyncQueueDs syncQueue)
      : super(syncQueue);

  @override
  Future<Either<Failure, List<TransactionModel>>> getAll(
    String userId, {
    DateTime? dateFrom,
    DateTime? dateTo,
    String? categoryId,
    String? type,
    String? projectTag,
  }) async {
    try {
      final cachedHive = dateFrom != null && dateTo != null
          ? await _local.getByDateRange(dateFrom, dateTo)
          : await _local.getAll();

      // Filter the hive results if needed
      var filtered =
          cachedHive.where((t) => t.userId == userId && !t.isDeleted);
      if (categoryId != null) {
        filtered = filtered.where((t) => t.categoryId == categoryId);
      }
      if (type != null) filtered = filtered.where((t) => t.type == type);
      if (projectTag != null) {
        filtered = filtered.where((t) => t.projectTag == projectTag);
      }

      final cached =
          filtered.map((e) => TransactionModel.fromJson(e.toMap())).toList();

      // Fetch from remote in background (fire and forget)
      unawaited(_fetchAndCacheRemote(
        userId,
        dateFrom: dateFrom,
        dateTo: dateTo,
        categoryId: categoryId,
        type: type,
        projectTag: projectTag,
      ),);

      return Right(cached);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  Future<void> _fetchAndCacheRemote(
    String userId, {
    DateTime? dateFrom,
    DateTime? dateTo,
    String? categoryId,
    String? type,
    String? projectTag,
  }) async {
    try {
      final remote = await _remote.getAll(
        userId,
        dateFrom: dateFrom,
        dateTo: dateTo,
        categoryId: categoryId,
        type: type,
        projectTag: projectTag,
      );
      for (final tx in remote) {
        await _local.insert(HiveTransaction.fromMap(tx.toJson()));
      }
    } catch (_) {} // silently fail background refresh
  }

  @override
  Future<Either<Failure, TransactionModel>> getById(String id) async {
    try {
      final remote = await _remote.getById(id);
      await _local.insert(HiveTransaction.fromMap(remote.toJson()));
      return Right(remote);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, TransactionModel>> insert(TransactionModel tx) async {
    return writeOfflineFirst<TransactionModel>(
      table: 'transactions',
      operation: 'insert',
      payload: tx.toJson(),
      localWrite: () => _local.insert(HiveTransaction.fromMap(tx.toJson())),
      remoteWrite: () async {
        final saved = await _remote.insert(tx);
        await _local.insert(HiveTransaction.fromMap(saved.toJson()));
        return saved;
      },
    );
  }

  @override
  Future<Either<Failure, TransactionModel>> update(TransactionModel tx) async {
    return writeOfflineFirst<TransactionModel>(
      table: 'transactions',
      operation: 'update',
      payload: tx.toJson(),
      localWrite: () => _local.update(HiveTransaction.fromMap(tx.toJson())),
      remoteWrite: () async {
        final saved = await _remote.update(tx);
        await _local.update(HiveTransaction.fromMap(saved.toJson()));
        return saved;
      },
    );
  }

  @override
  Future<Either<Failure, void>> softDelete(String id) async {
    return writeOfflineFirst<void>(
      table: 'transactions',
      operation: 'delete',
      payload: {'id': id},
      localWrite: () => _local.delete(id),
      remoteWrite: () async {
        await _remote.softDelete(id);
        await _local.delete(id);
      },
    );
  }

  @override
  Future<Either<Failure, Map<String, dynamic>>> getMonthlySummary(
      String userId, DateTime month,) async {
    try {
      final result = await _remote.getMonthlySummary(userId, month);
      return Right(result);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, List<Map<String, dynamic>>>> getCategorySpending(
      String userId, DateTime month,) async {
    try {
      final result = await _remote.getCategorySpending(userId, month);
      return Right(result);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }
}
