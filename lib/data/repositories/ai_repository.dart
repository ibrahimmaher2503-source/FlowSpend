import 'package:fpdart/fpdart.dart';

import '../../core/errors/error_handler.dart';
import '../../core/errors/failure.dart';
import '../models/transaction_model.dart';
import '../datasources/remote/ai_remote_ds.dart';

/// AI Repository — powered by Gemini 1.5 Flash.
/// All operations are remote-only (no local cache for AI responses).
abstract class AiRepository {
  /// Returns a narrative monthly insights analysis in Arabic.
  Future<Either<Failure, String>> getMonthlyInsights({
    required String userId,
    required String month,
    required Map<String, dynamic> summary,
    required List<Map<String, dynamic>> categoryBreakdown,
  });

  /// Returns a "can I afford this?" recommendation in Arabic.
  Future<Either<Failure, String>> canAffordAnalysis({
    required String userId,
    required String item,
    required double price,
    required Map<String, dynamic> summary,
    required double monthlyLimit,
  });

  /// Extracts and judges a receipt from a base64-encoded image.
  Future<Either<Failure, String>> judgeReceipt({
    required String imageBase64,
  });

  /// Generates a Spotify Wrapped-style monthly recap in Arabic.
  Future<Either<Failure, String>> generateMonthlyRecap({
    required String userId,
    required String month,
    required Map<String, dynamic> summary,
    required List<Map<String, dynamic>> categoryBreakdown,
    required List<TransactionModel> topTransactions,
  });
}

class AiRepositoryImpl implements AiRepository {
  final AiRemoteDs _remote;

  AiRepositoryImpl(this._remote);

  @override
  Future<Either<Failure, String>> getMonthlyInsights({
    required String userId,
    required String month,
    required Map<String, dynamic> summary,
    required List<Map<String, dynamic>> categoryBreakdown,
  }) async {
    try {
      final result = await _remote.getMonthlyInsights(
        month: month,
        summary: summary,
        categoryBreakdown: categoryBreakdown,
      );
      return Right(result);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, String>> canAffordAnalysis({
    required String userId,
    required String item,
    required double price,
    required Map<String, dynamic> summary,
    required double monthlyLimit,
  }) async {
    try {
      final result = await _remote.canAffordAnalysis(
        item: item,
        price: price,
        summary: summary,
        monthlyLimit: monthlyLimit,
      );
      return Right(result);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, String>> judgeReceipt({
    required String imageBase64,
  }) async {
    try {
      final result = await _remote.judgeReceipt(imageBase64: imageBase64);
      return Right(result);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }

  @override
  Future<Either<Failure, String>> generateMonthlyRecap({
    required String userId,
    required String month,
    required Map<String, dynamic> summary,
    required List<Map<String, dynamic>> categoryBreakdown,
    required List<TransactionModel> topTransactions,
  }) async {
    try {
      final result = await _remote.generateMonthlyRecap(
        month: month,
        summary: summary,
        categoryBreakdown: categoryBreakdown,
        topTransactions: topTransactions,
      );
      return Right(result);
    } catch (e) {
      return Left(ErrorHandler.handle(e));
    }
  }
}
