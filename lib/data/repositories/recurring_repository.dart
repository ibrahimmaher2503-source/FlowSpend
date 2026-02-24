import 'package:fpdart/fpdart.dart';

import '../../core/errors/error_handler.dart';
import '../../core/errors/failure.dart';
import '../models/recurring_transaction_model.dart';
import '../datasources/local/sync_queue_ds.dart';
import '../datasources/remote/recurring_remote_ds.dart';
import 'base_repository.dart';

abstract class RecurringRepository {
  Future<Either<Failure, List<RecurringTransactionModel>>> getAll(
      String userId,);
  Future<Either<Failure, RecurringTransactionModel>> getById(String id);
  Future<Either<Failure, RecurringTransactionModel>> insert(
      RecurringTransactionModel recurring,);
  Future<Either<Failure, RecurringTransactionModel>> update(
      RecurringTransactionModel recurring,);
  Future<Either<Failure, void>> delete(String id);
}

class RecurringRepositoryImpl extends BaseRepository
    implements RecurringRepository {
  final RecurringRemoteDs _remote;

  RecurringRepositoryImpl(this._remote, SyncQueueDs syncQueue)
      : super(syncQueue);

  @override
  Future<Either<Failure, List<RecurringTransactionModel>>> getAll(
      String userId,) async {
    try {
      final remote = await _remote.getAll(userId);
      return Right(remote);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, RecurringTransactionModel>> getById(String id) async {
    try {
      final remote = await _remote.getById(id);
      return Right(remote);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, RecurringTransactionModel>> insert(
      RecurringTransactionModel model,) async {
    return writeOfflineFirst<RecurringTransactionModel>(
      table: 'recurring_transactions',
      operation: 'insert',
      payload: model.toJson(),
      localWrite: () async {},
      remoteWrite: () => _remote.insert(model),
    );
  }

  @override
  Future<Either<Failure, RecurringTransactionModel>> update(
      RecurringTransactionModel model,) async {
    return writeOfflineFirst<RecurringTransactionModel>(
      table: 'recurring_transactions',
      operation: 'update',
      payload: model.toJson(),
      localWrite: () async {},
      remoteWrite: () => _remote.update(model),
    );
  }

  @override
  Future<Either<Failure, void>> delete(String id) async {
    return writeOfflineFirst<void>(
      table: 'recurring_transactions',
      operation: 'delete',
      payload: {'id': id},
      localWrite: () async {},
      remoteWrite: () => _remote.delete(id),
    );
  }
}
