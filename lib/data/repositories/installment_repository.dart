import 'package:fpdart/fpdart.dart';

import '../../core/errors/error_handler.dart';
import '../../core/errors/failure.dart';
import '../models/installment_model.dart';
import '../datasources/local/sync_queue_ds.dart';
import '../datasources/remote/installment_remote_ds.dart';
import 'base_repository.dart';

abstract class InstallmentRepository {
  Future<Either<Failure, List<InstallmentModel>>> getAll(String userId);
  Future<Either<Failure, InstallmentModel>> getById(String id);
  Future<Either<Failure, InstallmentModel>> insert(
      InstallmentModel installment,);
  Future<Either<Failure, InstallmentModel>> update(
      InstallmentModel installment,);
  Future<Either<Failure, void>> delete(String id);
  Future<Either<Failure, List<InstallmentModel>>> getActive(String userId);
}

class InstallmentRepositoryImpl extends BaseRepository
    implements InstallmentRepository {
  final InstallmentRemoteDs _remote;

  InstallmentRepositoryImpl(this._remote, SyncQueueDs syncQueue)
      : super(syncQueue);

  @override
  Future<Either<Failure, List<InstallmentModel>>> getAll(String userId) async {
    try {
      final remote = await _remote.getAll(userId);
      return Right(remote);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, InstallmentModel>> getById(String id) async {
    try {
      final remote = await _remote.getById(id);
      return Right(remote);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, InstallmentModel>> insert(
      InstallmentModel model,) async {
    return writeOfflineFirst<InstallmentModel>(
      table: 'installments',
      operation: 'insert',
      payload: model.toJson(),
      localWrite: () async {},
      remoteWrite: () => _remote.insert(model),
    );
  }

  @override
  Future<Either<Failure, InstallmentModel>> update(
      InstallmentModel model,) async {
    return writeOfflineFirst<InstallmentModel>(
      table: 'installments',
      operation: 'update',
      payload: model.toJson(),
      localWrite: () async {},
      remoteWrite: () => _remote.update(model),
    );
  }

  @override
  Future<Either<Failure, void>> delete(String id) async {
    return writeOfflineFirst<void>(
      table: 'installments',
      operation: 'delete',
      payload: {'id': id},
      localWrite: () async {},
      remoteWrite: () => _remote.delete(id),
    );
  }

  @override
  Future<Either<Failure, List<InstallmentModel>>> getActive(
      String userId,) async {
    try {
      final remote = await _remote.getActive(userId);
      return Right(remote);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }
}
