import 'package:fpdart/fpdart.dart';

import '../../core/errors/error_handler.dart';
import '../../core/errors/failure.dart';
import '../models/asset_model.dart';
import '../datasources/local/sync_queue_ds.dart';
import '../datasources/remote/asset_remote_ds.dart';
import 'base_repository.dart';

abstract class AssetRepository {
  Future<Either<Failure, List<AssetModel>>> getAll(String userId);
  Future<Either<Failure, AssetModel>> getById(String id);
  Future<Either<Failure, AssetModel>> insert(AssetModel asset);
  Future<Either<Failure, AssetModel>> update(AssetModel asset);
  Future<Either<Failure, void>> delete(String id);
  Future<Either<Failure, void>> updateMarketValue(String id, double value);
}

class AssetRepositoryImpl extends BaseRepository implements AssetRepository {
  final AssetRemoteDs _remote;

  AssetRepositoryImpl(this._remote, SyncQueueDs syncQueue) : super(syncQueue);

  @override
  Future<Either<Failure, List<AssetModel>>> getAll(String userId) async {
    try {
      final remote = await _remote.getAll(userId);
      return Right(remote);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, AssetModel>> getById(String id) async {
    try {
      final remote = await _remote.getById(id);
      return Right(remote);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, AssetModel>> insert(AssetModel model) async {
    return writeOfflineFirst<AssetModel>(
      table: 'assets',
      operation: 'insert',
      payload: model.toJson(),
      localWrite: () async {},
      remoteWrite: () => _remote.insert(model),
    );
  }

  @override
  Future<Either<Failure, AssetModel>> update(AssetModel model) async {
    return writeOfflineFirst<AssetModel>(
      table: 'assets',
      operation: 'update',
      payload: model.toJson(),
      localWrite: () async {},
      remoteWrite: () => _remote.update(model),
    );
  }

  @override
  Future<Either<Failure, void>> delete(String id) async {
    return writeOfflineFirst<void>(
      table: 'assets',
      operation: 'delete',
      payload: {'id': id},
      localWrite: () async {},
      remoteWrite: () => _remote.delete(id),
    );
  }

  @override
  Future<Either<Failure, void>> updateMarketValue(
      String id, double value,) async {
    return writeOfflineFirst<void>(
      table: 'assets',
      operation:
          'update', // Treat specific updates as an update payload for sync queue simplicity if offline
      payload: {'id': id, 'current_market_value': value},
      localWrite: () async {},
      remoteWrite: () => _remote.updateMarketValue(id, value),
    );
  }
}
