import 'package:fpdart/fpdart.dart';

import '../../core/errors/error_handler.dart';
import '../../core/errors/failure.dart';
import '../models/savings_goal_model.dart';
import '../datasources/local/sync_queue_ds.dart';
import '../datasources/remote/savings_goal_remote_ds.dart';
import 'base_repository.dart';

abstract class SavingsGoalRepository {
  Future<Either<Failure, List<SavingsGoalModel>>> getAll(String userId);
  Future<Either<Failure, SavingsGoalModel>> getById(String id);
  Future<Either<Failure, SavingsGoalModel>> insert(SavingsGoalModel goal);
  Future<Either<Failure, SavingsGoalModel>> update(SavingsGoalModel goal);
  Future<Either<Failure, void>> delete(String id);
  Future<Either<Failure, SavingsGoalModel>> contribute(
      String id, double amount,);
}

class SavingsGoalRepositoryImpl extends BaseRepository
    implements SavingsGoalRepository {
  final SavingsGoalRemoteDs _remote;

  SavingsGoalRepositoryImpl(this._remote, SyncQueueDs syncQueue)
      : super(syncQueue);

  @override
  Future<Either<Failure, List<SavingsGoalModel>>> getAll(String userId) async {
    try {
      final remote = await _remote.getAll(userId);
      return Right(remote);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, SavingsGoalModel>> getById(String id) async {
    try {
      final remote = await _remote.getById(id);
      return Right(remote);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, SavingsGoalModel>> insert(
      SavingsGoalModel model,) async {
    return writeOfflineFirst<SavingsGoalModel>(
      table: 'savings_goals',
      operation: 'insert',
      payload: model.toJson(),
      localWrite: () async {},
      remoteWrite: () => _remote.insert(model),
    );
  }

  @override
  Future<Either<Failure, SavingsGoalModel>> update(
      SavingsGoalModel model,) async {
    return writeOfflineFirst<SavingsGoalModel>(
      table: 'savings_goals',
      operation: 'update',
      payload: model.toJson(),
      localWrite: () async {},
      remoteWrite: () => _remote.update(model),
    );
  }

  @override
  Future<Either<Failure, void>> delete(String id) async {
    return writeOfflineFirst<void>(
      table: 'savings_goals',
      operation: 'delete',
      payload: {'id': id},
      localWrite: () async {},
      remoteWrite: () => _remote.delete(id),
    );
  }

  @override
  Future<Either<Failure, SavingsGoalModel>> contribute(
      String id, double amount,) async {
    return writeOfflineFirst<SavingsGoalModel>(
      table: 'savings_goals',
      operation: 'update',
      payload: {'id': id, 'contribute_amount': amount},
      localWrite: () async {},
      remoteWrite: () => _remote.contribute(id, amount),
    );
  }
}
