import 'package:fpdart/fpdart.dart';

import '../../core/errors/error_handler.dart';
import '../../core/errors/failure.dart';
import '../models/subscription_model.dart';
import '../datasources/local/sync_queue_ds.dart';
import '../datasources/remote/subscription_remote_ds.dart';
import 'base_repository.dart';

abstract class SubscriptionRepository {
  Future<Either<Failure, List<SubscriptionModel>>> getAll(String userId);
  Future<Either<Failure, SubscriptionModel>> getById(String id);
  Future<Either<Failure, SubscriptionModel>> insert(
      SubscriptionModel subscription,);
  Future<Either<Failure, SubscriptionModel>> update(
      SubscriptionModel subscription,);
  Future<Either<Failure, void>> delete(String id);
  Future<Either<Failure, List<SubscriptionModel>>> getUpcoming(
      String userId, int days,);
}

class SubscriptionRepositoryImpl extends BaseRepository
    implements SubscriptionRepository {
  final SubscriptionRemoteDs _remote;

  SubscriptionRepositoryImpl(this._remote, SyncQueueDs syncQueue)
      : super(syncQueue);

  @override
  Future<Either<Failure, List<SubscriptionModel>>> getAll(String userId) async {
    try {
      final remote = await _remote.getAll(userId);
      return Right(remote);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, SubscriptionModel>> getById(String id) async {
    try {
      final remote = await _remote.getById(id);
      return Right(remote);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, SubscriptionModel>> insert(
      SubscriptionModel model,) async {
    return writeOfflineFirst<SubscriptionModel>(
      table: 'subscriptions',
      operation: 'insert',
      payload: model.toJson(),
      localWrite: () async {}, // No local cache yet
      remoteWrite: () => _remote.insert(model),
    );
  }

  @override
  Future<Either<Failure, SubscriptionModel>> update(
      SubscriptionModel model,) async {
    return writeOfflineFirst<SubscriptionModel>(
      table: 'subscriptions',
      operation: 'update',
      payload: model.toJson(),
      localWrite: () async {}, // No local cache yet
      remoteWrite: () => _remote.update(model),
    );
  }

  @override
  Future<Either<Failure, void>> delete(String id) async {
    return writeOfflineFirst<void>(
      table: 'subscriptions',
      operation: 'delete',
      payload: {'id': id},
      localWrite: () async {}, // No local cache yet
      remoteWrite: () => _remote.delete(id),
    );
  }

  @override
  Future<Either<Failure, List<SubscriptionModel>>> getUpcoming(
      String userId, int days,) async {
    try {
      final remote = await _remote.getUpcoming(userId, days);
      return Right(remote);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }
}
