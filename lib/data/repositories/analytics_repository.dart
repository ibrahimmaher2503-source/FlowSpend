import 'package:fpdart/fpdart.dart';

import '../../core/errors/error_handler.dart';
import '../../core/errors/failure.dart';
import '../models/net_worth_model.dart';
import '../datasources/remote/analytics_remote_ds.dart';

/// Analytics is read-only — all data comes from Supabase views.
/// No local Hive cache or sync queue needed.
abstract class AnalyticsRepository {
  /// Returns income / expenses / savings totals for [month] (format: "YYYY-MM").
  Future<Either<Failure, Map<String, dynamic>>> getMonthlySummary(
    String userId,
    String month,
  );

  /// Returns each expense category's spent amount vs monthly budget.
  Future<Either<Failure, List<Map<String, dynamic>>>> getCategoryBreakdown(
    String userId,
  );

  /// Returns total cost per project_tag.
  Future<Either<Failure, List<Map<String, dynamic>>>> getProjectSummary(
    String userId,
  );

  /// Returns net worth components (cash, assets, savings, debt).
  Future<Either<Failure, NetWorthModel>> getNetWorth(String userId);

  /// Returns daily spending totals for every day of [month] (format: "YYYY-MM").
  Future<Either<Failure, List<Map<String, dynamic>>>> getDailySpending(
    String userId,
    String month,
  );

  /// Returns subscription cost totals (monthly + yearly) and unused count.
  Future<Either<Failure, List<Map<String, dynamic>>>> getSubscriptionCosts(
    String userId,
  );
}

class AnalyticsRepositoryImpl implements AnalyticsRepository {
  final AnalyticsRemoteDs _remote;

  AnalyticsRepositoryImpl(this._remote);

  @override
  Future<Either<Failure, Map<String, dynamic>>> getMonthlySummary(
    String userId,
    String month,
  ) async {
    try {
      return Right(await _remote.getMonthlySummary(userId, month));
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, List<Map<String, dynamic>>>> getCategoryBreakdown(
    String userId,
  ) async {
    try {
      return Right(await _remote.getCategoryBreakdown(userId));
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, List<Map<String, dynamic>>>> getProjectSummary(
    String userId,
  ) async {
    try {
      return Right(await _remote.getProjectSummary(userId));
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, NetWorthModel>> getNetWorth(String userId) async {
    try {
      return Right(await _remote.getNetWorth(userId));
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, List<Map<String, dynamic>>>> getDailySpending(
    String userId,
    String month,
  ) async {
    try {
      return Right(await _remote.getDailySpending(userId, month));
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, List<Map<String, dynamic>>>> getSubscriptionCosts(
    String userId,
  ) async {
    try {
      return Right(await _remote.getSubscriptionCosts(userId));
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }
}
