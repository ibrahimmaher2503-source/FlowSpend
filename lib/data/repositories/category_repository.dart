import 'dart:async';
import 'package:fpdart/fpdart.dart';

import '../../core/errors/error_handler.dart';
import '../../core/errors/failure.dart';
import '../models/category_model.dart';
import '../datasources/local/category_local_ds.dart';
import '../datasources/local/sync_queue_ds.dart';
import '../datasources/remote/category_remote_ds.dart';
import '../hive/hive_category.dart';
import 'base_repository.dart';

abstract class CategoryRepository {
  Future<Either<Failure, List<CategoryModel>>> getAll(String userId);
  Future<Either<Failure, CategoryModel>> getById(String id);
  Future<Either<Failure, CategoryModel>> insert(CategoryModel category);
  Future<Either<Failure, CategoryModel>> update(CategoryModel category);
  Future<Either<Failure, void>> delete(String id);
}

class CategoryRepositoryImpl extends BaseRepository
    implements CategoryRepository {
  final CategoryRemoteDs _remote;
  final CategoryLocalDs _local;

  CategoryRepositoryImpl(this._remote, this._local, SyncQueueDs syncQueue)
      : super(syncQueue);

  @override
  Future<Either<Failure, List<CategoryModel>>> getAll(String userId) async {
    try {
      final cachedHive = await _local.getAll();
      final filtered = cachedHive.where((c) => c.userId == userId).toList();
      filtered.sort((a, b) => a.sortOrder.compareTo(b.sortOrder));

      final cached =
          filtered.map((e) => CategoryModel.fromJson(e.toMap())).toList();

      // Fetch from remote in background
      unawaited(_fetchAndCacheRemote(userId));

      return Right(cached);
    } catch (e) {
      return Left(CacheFailure(e.toString()));
    }
  }

  Future<void> _fetchAndCacheRemote(String userId) async {
    try {
      final remote = await _remote.getAll(userId);
      for (final c in remote) {
        await _local.insert(HiveCategory.fromMap(c.toJson()));
      }
    } catch (_) {}
  }

  @override
  Future<Either<Failure, CategoryModel>> getById(String id) async {
    try {
      final hiveCategory = await _local.getById(id);
      if (hiveCategory != null) {
        return Right(CategoryModel.fromJson(hiveCategory.toMap()));
      }
      final remote = await _remote.getById(id);
      await _local.insert(HiveCategory.fromMap(remote.toJson()));
      return Right(remote);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, CategoryModel>> insert(CategoryModel model) async {
    return writeOfflineFirst<CategoryModel>(
      table: 'categories',
      operation: 'insert',
      payload: model.toJson(),
      localWrite: () => _local.insert(HiveCategory.fromMap(model.toJson())),
      remoteWrite: () async {
        final saved = await _remote.insert(model);
        await _local.insert(HiveCategory.fromMap(saved.toJson()));
        return saved;
      },
    );
  }

  @override
  Future<Either<Failure, CategoryModel>> update(CategoryModel model) async {
    return writeOfflineFirst<CategoryModel>(
      table: 'categories',
      operation: 'update',
      payload: model.toJson(),
      localWrite: () => _local.update(HiveCategory.fromMap(model.toJson())),
      remoteWrite: () async {
        final saved = await _remote.update(model);
        await _local.update(HiveCategory.fromMap(saved.toJson()));
        return saved;
      },
    );
  }

  @override
  Future<Either<Failure, void>> delete(String id) async {
    return writeOfflineFirst<void>(
      table: 'categories',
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
