import 'package:fpdart/fpdart.dart';

import '../../core/errors/error_handler.dart';
import '../../core/errors/failure.dart';
import '../models/profile_model.dart';
import '../datasources/local/sync_queue_ds.dart';
import '../datasources/remote/profile_remote_ds.dart';
import 'base_repository.dart';

abstract class ProfileRepository {
  Future<Either<Failure, ProfileModel>> get(String userId);
  Future<Either<Failure, ProfileModel>> update(ProfileModel profile);
  Future<Either<Failure, void>> updateFinanceScore(String userId, int score);
}

class ProfileRepositoryImpl extends BaseRepository
    implements ProfileRepository {
  final ProfileRemoteDs _remote;

  ProfileRepositoryImpl(this._remote, SyncQueueDs syncQueue) : super(syncQueue);

  @override
  Future<Either<Failure, ProfileModel>> get(String userId) async {
    try {
      final remote = await _remote.get(userId);
      return Right(remote);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, ProfileModel>> update(ProfileModel model) async {
    return writeOfflineFirst<ProfileModel>(
      table: 'profiles',
      operation: 'update',
      payload: model.toJson(),
      localWrite: () async {},
      remoteWrite: () => _remote.update(model),
    );
  }

  @override
  Future<Either<Failure, void>> updateFinanceScore(
      String userId, int score,) async {
    return writeOfflineFirst<void>(
      table: 'profiles',
      operation: 'update',
      payload: {'id': userId, 'finance_score': score},
      localWrite: () async {},
      remoteWrite: () => _remote.updateFinanceScore(userId, score),
    );
  }
}
