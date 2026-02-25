import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../../core/config/hive_config.dart';
import '../../../data/hive/hive_financial_health_score.dart';
import '../models/financial_health_score.dart';

// ─── Provider ─────────────────────────────────────────────────────────────────

final financialHealthScoreProvider =
    FutureProvider.autoDispose<FinancialHealthScore?>((ref) async {
  final calculator = FinancialHealthScoreCalculator();
  return await calculator.calculateScore();
});

// ─── Calculator Service ───────────────────────────────────────────────────────

class FinancialHealthScoreCalculator {
  static const _cacheDuration = Duration(hours: 2);

  // ─── Public API ───────────────────────────────────────────────────────

  /// Calculate financial health score with 2-hour caching
  /// Returns cached score if available and fresh, otherwise recalculates
  Future<FinancialHealthScore?> calculateScore() async {
    // 1. Check cache first
    final cached = await _readFromCache();
    if (cached != null && _isCacheFresh(cached)) {
      return cached;
    }

    // 2. Calculate fresh score
    final newScore = await _calculateFreshScore();
    if (newScore == null) return null;

    // 3. Save to cache
    await _saveToCache(newScore);

    return newScore;
  }

  /// Force recalculation (bypasses cache)
  /// Used when new transaction is added or data changes
  Future<FinancialHealthScore?> recalculate() async {
    final newScore = await _calculateFreshScore();
    if (newScore != null) {
      await _saveToCache(newScore);
    }
    return newScore;
  }

  /// Invalidate cache (will trigger recalculation on next access)
  Future<void> invalidateCache() async {
    final box = await Hive.openBox<HiveFinancialHealthScore>(
      HiveConfig.financialHealthScoreBox,
    );
    await box.clear();
  }

  // ─── Cache Management ─────────────────────────────────────────────────

  Future<FinancialHealthScore?> _readFromCache() async {
    try {
      final box = await Hive.openBox<HiveFinancialHealthScore>(
        HiveConfig.financialHealthScoreBox,
      );

      if (box.isEmpty) return null;

      // Get the first (and only) cached score
      final hiveScore = box.values.first;
      return FinancialHealthScore.fromJson(hiveScore.toMap());
    } catch (e) {
      return null;
    }
  }

  bool _isCacheFresh(FinancialHealthScore score) {
    final age = DateTime.now().difference(score.lastCalculatedAt);
    return age < _cacheDuration;
  }

  Future<void> _saveToCache(FinancialHealthScore score) async {
    try {
      final box = await Hive.openBox<HiveFinancialHealthScore>(
        HiveConfig.financialHealthScoreBox,
      );

      // Clear old cache and save new
      await box.clear();
      final hiveScore = HiveFinancialHealthScore.fromMap(score.toJson());
      await box.add(hiveScore);
    } catch (e) {
      // Cache write failure is non-fatal - score is still returned
    }
  }

  // ─── Score Calculation ────────────────────────────────────────────────

  Future<FinancialHealthScore?> _calculateFreshScore() async {
    try {
      // Get current user ID from auth (placeholder - integrate with auth provider)
      final userId = 'current_user'; // TODO: Get from auth provider

      // Calculate sub-metrics
      final budgetAdherence = await _calculateBudgetAdherence();
      final savingsRate = await _calculateSavingsRate();
      final streakScore = await _calculateStreakScore();
      final goalProgress = await _calculateGoalProgress();

      // Calculate total score (0-100)
      final totalScore =
          (budgetAdherence + savingsRate + streakScore + goalProgress).round();

      // Determine rating label
      final ratingLabel = _getRatingLabel(totalScore);

      return FinancialHealthScore.create(
        score: totalScore,
        budgetAdherence: budgetAdherence,
        savingsRate: savingsRate,
        streakScore: streakScore,
        goalProgress: goalProgress,
        ratingLabel: ratingLabel,
        lastCalculatedAt: DateTime.now(),
        userId: userId,
      );
    } catch (e) {
      return null;
    }
  }

  // ─── Sub-Metric Calculations ──────────────────────────────────────────

  /// Calculate budget adherence score (0-30 points)
  /// Formula: (categories within budget / total categories) * 30
  Future<double> _calculateBudgetAdherence() async {
    try {
      // TODO: Integrate with actual category repository
      // For now, return mock calculation

      // Mock: Assume 70% of categories are within budget
      return 0.7 * 30; // 21 points
    } catch (e) {
      return 0.0;
    }
  }

  /// Calculate savings rate score (0-30 points)
  /// Formula: ((monthly income - monthly expenses) / monthly income) * 30
  Future<double> _calculateSavingsRate() async {
    try {
      // TODO: Integrate with actual transaction repository
      // For now, return mock calculation

      // Mock: Assume 25% savings rate
      return 0.25 * 30; // 7.5 points
    } catch (e) {
      return 0.0;
    }
  }

  /// Calculate streak score (0-20 points)
  /// Formula: min(streak_days / 30, 1.0) * 20
  Future<double> _calculateStreakScore() async {
    try {
      // TODO: Integrate with actual profile repository
      // For now, return mock calculation

      // Mock: Assume 15 day streak
      final streakDays = 15;
      return min(streakDays / 30.0, 1.0) * 20; // 10 points
    } catch (e) {
      return 0.0;
    }
  }

  /// Calculate goal progress score (0-20 points)
  /// Formula: (sum of goal completion %) / goal count * 20
  Future<double> _calculateGoalProgress() async {
    try {
      // TODO: Integrate with actual savings goals repository
      // For now, return mock calculation

      // Mock: Assume 40% average goal completion
      return 0.4 * 20; // 8 points
    } catch (e) {
      return 0.0;
    }
  }

  // ─── Helper Methods ───────────────────────────────────────────────────

  String _getRatingLabel(int score) {
    if (score >= 85) return 'ممتاز'; // Excellent
    if (score >= 70) return 'جيد'; // Good
    if (score >= 40) return 'متوسط'; // Fair
    return 'ضعيف'; // Poor
  }
}
