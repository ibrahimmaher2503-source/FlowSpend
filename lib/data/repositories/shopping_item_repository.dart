import 'package:fpdart/fpdart.dart';

import '../../core/errors/error_handler.dart';
import '../../core/errors/failure.dart';
import '../models/shopping_item_model.dart';
import '../datasources/local/sync_queue_ds.dart';
import '../datasources/remote/shopping_list_remote_ds.dart';
import 'base_repository.dart';

abstract class ShoppingItemRepository {
  Future<Either<Failure, List<ShoppingItemModel>>> getAll(String userId);
  Future<Either<Failure, ShoppingItemModel>> getById(String id);
  Future<Either<Failure, ShoppingItemModel>> insert(ShoppingItemModel item);
  Future<Either<Failure, ShoppingItemModel>> update(ShoppingItemModel item);
  Future<Either<Failure, void>> delete(String id);
  Future<Either<Failure, ShoppingItemModel>> markPurchased(
      String id, double actualPrice,);
}

class ShoppingItemRepositoryImpl extends BaseRepository
    implements ShoppingItemRepository {
  final ShoppingListRemoteDs _remote;

  ShoppingItemRepositoryImpl(this._remote, SyncQueueDs syncQueue)
      : super(syncQueue);

  @override
  Future<Either<Failure, List<ShoppingItemModel>>> getAll(String userId) async {
    try {
      final remote = await _remote.getAll(userId);
      return Right(remote);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, ShoppingItemModel>> getById(String id) async {
    try {
      final remote = await _remote.getById(id);
      return Right(remote);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, ShoppingItemModel>> insert(
      ShoppingItemModel model,) async {
    return writeOfflineFirst<ShoppingItemModel>(
      table: 'shopping_list',
      operation: 'insert',
      payload: model.toJson(),
      localWrite: () async {},
      remoteWrite: () => _remote.insert(model),
    );
  }

  @override
  Future<Either<Failure, ShoppingItemModel>> update(
      ShoppingItemModel model,) async {
    return writeOfflineFirst<ShoppingItemModel>(
      table: 'shopping_list',
      operation: 'update',
      payload: model.toJson(),
      localWrite: () async {},
      remoteWrite: () => _remote.update(model),
    );
  }

  @override
  Future<Either<Failure, void>> delete(String id) async {
    return writeOfflineFirst<void>(
      table: 'shopping_list',
      operation: 'delete',
      payload: {'id': id},
      localWrite: () async {},
      remoteWrite: () => _remote.delete(id),
    );
  }

  @override
  Future<Either<Failure, ShoppingItemModel>> markPurchased(
      String id, double actualPrice,) async {
    return writeOfflineFirst<ShoppingItemModel>(
      table: 'shopping_list',
      operation: 'update',
      payload: {'id': id, 'is_purchased': true, 'actual_price': actualPrice},
      localWrite: () async {},
      remoteWrite: () => _remote.markPurchased(id, actualPrice),
    );
  }
}
