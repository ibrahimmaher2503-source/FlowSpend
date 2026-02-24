import 'package:fpdart/fpdart.dart';

import '../../core/enums/impulse_decision.dart';
import '../../core/errors/error_handler.dart';
import '../../core/errors/failure.dart';
import '../models/impulse_buy_model.dart';
import '../datasources/local/sync_queue_ds.dart';
import '../datasources/remote/impulse_buy_remote_ds.dart';
import 'base_repository.dart';

abstract class ImpulseBuyRepository {
  Future<Either<Failure, List<ImpulseBuyModel>>> getAll(String userId);
  Future<Either<Failure, ImpulseBuyModel>> getById(String id);
  Future<Either<Failure, ImpulseBuyModel>> insert(ImpulseBuyModel impulseBuy);
  Future<Either<Failure, ImpulseBuyModel>> update(ImpulseBuyModel impulseBuy);
  Future<Either<Failure, void>> delete(String id);
  Future<Either<Failure, ImpulseBuyModel>> decide(
      String id, ImpulseDecision decision,);
}

class ImpulseBuyRepositoryImpl extends BaseRepository
    implements ImpulseBuyRepository {
  final ImpulseBuyRemoteDs _remote;

  ImpulseBuyRepositoryImpl(this._remote, SyncQueueDs syncQueue)
      : super(syncQueue);

  @override
  Future<Either<Failure, List<ImpulseBuyModel>>> getAll(String userId) async {
    try {
      final remote = await _remote.getAll(userId);
      return Right(remote);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, ImpulseBuyModel>> getById(String id) async {
    try {
      final remote = await _remote.getById(id);
      return Right(remote);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, ImpulseBuyModel>> insert(ImpulseBuyModel model) async {
    return writeOfflineFirst<ImpulseBuyModel>(
      table: 'impulse_buys',
      operation: 'insert',
      payload: model.toJson(),
      localWrite: () async {},
      remoteWrite: () => _remote.insert(model),
    );
  }

  @override
  Future<Either<Failure, ImpulseBuyModel>> update(ImpulseBuyModel model) async {
    return writeOfflineFirst<ImpulseBuyModel>(
      table: 'impulse_buys',
      operation: 'update',
      payload: model.toJson(),
      localWrite: () async {},
      remoteWrite: () => _remote.update(model),
    );
  }

  @override
  Future<Either<Failure, void>> delete(String id) async {
    return writeOfflineFirst<void>(
      table: 'impulse_buys',
      operation: 'delete',
      payload: {'id': id},
      localWrite: () async {},
      remoteWrite: () => _remote.delete(id),
    );
  }

  @override
  Future<Either<Failure, ImpulseBuyModel>> decide(
      String id, ImpulseDecision decision,) async {
    return writeOfflineFirst<ImpulseBuyModel>(
      table: 'impulse_buys',
      operation: 'update',
      payload: {'id': id, 'decision': decision.toJson()},
      localWrite: () async {},
      remoteWrite: () => _remote.decide(id, decision),
    );
  }
}
