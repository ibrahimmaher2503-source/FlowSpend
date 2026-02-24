import 'dart:async';
import 'package:fpdart/fpdart.dart';

import '../../core/errors/error_handler.dart';
import '../../core/errors/failure.dart';
import '../models/wallet_model.dart';
import '../datasources/local/sync_queue_ds.dart';
import '../datasources/local/wallet_local_ds.dart';
import '../datasources/remote/wallet_remote_ds.dart';
import '../hive/hive_wallet.dart';
import 'base_repository.dart';

abstract class WalletRepository {
  Future<Either<Failure, List<WalletModel>>> getAll(String userId);
  Future<Either<Failure, WalletModel>> getById(String id);
  Future<Either<Failure, WalletModel>> insert(WalletModel wallet);
  Future<Either<Failure, WalletModel>> update(WalletModel wallet);
  Future<Either<Failure, void>> delete(String id);
}

class WalletRepositoryImpl extends BaseRepository implements WalletRepository {
  final WalletRemoteDs _remote;
  final WalletLocalDs _local;

  WalletRepositoryImpl(this._remote, this._local, SyncQueueDs syncQueue)
      : super(syncQueue);

  @override
  Future<Either<Failure, List<WalletModel>>> getAll(String userId) async {
    try {
      final cachedHive = await _local.getAll();
      final filtered = cachedHive.where((w) => w.userId == userId).toList();
      filtered.sort((a, b) => a.sortOrder.compareTo(b.sortOrder));

      final cached =
          filtered.map((e) => WalletModel.fromJson(e.toMap())).toList();

      // Fetch from remote in background (fire and forget)
      unawaited(_fetchAndCacheRemote(userId));

      return Right(cached);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  Future<void> _fetchAndCacheRemote(String userId) async {
    try {
      final remote = await _remote.getAll(userId);
      for (final w in remote) {
        await _local.insert(HiveWallet.fromMap(w.toJson()));
      }
    } catch (_) {}
  }

  @override
  Future<Either<Failure, WalletModel>> getById(String id) async {
    try {
      final hiveWallet = await _local.getById(id);
      if (hiveWallet != null) {
        return Right(WalletModel.fromJson(hiveWallet.toMap()));
      }
      final remote = await _remote.getById(id);
      await _local.insert(HiveWallet.fromMap(remote.toJson()));
      return Right(remote);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, WalletModel>> insert(WalletModel model) async {
    return writeOfflineFirst<WalletModel>(
      table: 'wallets',
      operation: 'insert',
      payload: model.toJson(),
      localWrite: () => _local.insert(HiveWallet.fromMap(model.toJson())),
      remoteWrite: () async {
        final saved = await _remote.insert(model);
        await _local.insert(HiveWallet.fromMap(saved.toJson()));
        return saved;
      },
    );
  }

  @override
  Future<Either<Failure, WalletModel>> update(WalletModel model) async {
    return writeOfflineFirst<WalletModel>(
      table: 'wallets',
      operation: 'update',
      payload: model.toJson(),
      localWrite: () => _local.update(HiveWallet.fromMap(model.toJson())),
      remoteWrite: () async {
        final saved = await _remote.update(model);
        await _local.update(HiveWallet.fromMap(saved.toJson()));
        return saved;
      },
    );
  }

  @override
  Future<Either<Failure, void>> delete(String id) async {
    return writeOfflineFirst<void>(
      table: 'wallets',
      operation: 'delete',
      payload: {'id': id},
      localWrite: () => _local.delete(id),
      remoteWrite: () async {
        await _remote.delete(id);
        await _local.delete(id);
      },
    );
  }
}
