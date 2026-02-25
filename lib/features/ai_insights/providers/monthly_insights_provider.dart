import 'dart:developer' as developer;

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/enums/insight_type.dart';
import '../models/monthly_insight.dart';

// ─── Provider ─────────────────────────────────────────────────────────────────

/// Provider for Monthly Insights with automatic refresh on first day of month
final monthlyInsightsProvider =
    FutureProvider.autoDispose<List<MonthlyInsight>>((ref) async {
  final calculator = MonthlyInsightsCalculator();
  return await calculator.getInsights();
});

// ─── Calculator ───────────────────────────────────────────────────────────────

class MonthlyInsightsCalculator {
  static const _cacheDuration = Duration(days: 7);
  static const _minDataDays = 30;

  // ─── Public API ───────────────────────────────────────────────────────

  /// Get monthly insights (cached or regenerated)
  Future<List<MonthlyInsight>> getInsights() async {
    // T081: Check if user has sufficient data
    final hasEnoughData = await _hasMinimumData();
    if (!hasEnoughData) {
      return []; // Empty list triggers "insufficient data" UI
    }

    // T080: Check cache freshness
    final cachedInsights = await _getCachedInsights();
    if (cachedInsights != null && _isCacheFresh(cachedInsights)) {
      return cachedInsights;
    }

    // Generate new insights
    return await _generateInsights();
  }

  // ─── Data Sufficiency Check (T081) ────────────────────────────────────

  Future<bool> _hasMinimumData() async {
    // TODO: Integrate with actual transaction repository
    // Check if user has transactions spanning >= 30 days

    // Mock: Always return true for testing
    return true;
  }

  // ─── Cache Management (T079, T080) ────────────────────────────────────

  Future<List<MonthlyInsight>?> _getCachedInsights() async {
    // TODO: Load from Hive cache
    // final box = await Hive.openBox<HiveMonthlyInsight>('monthly_insights');
    // final cached = box.get('current_month_insights');

    // Mock: No cache
    return null;
  }

  bool _isCacheFresh(List<MonthlyInsight> insights) {
    if (insights.isEmpty) return false;

    final latestGeneration = insights
        .map((i) => i.generatedAt)
        .reduce((a, b) => a.isAfter(b) ? a : b);

    final age = DateTime.now().difference(latestGeneration);

    // T080: Stale if >7 days OR if first day of new month
    if (age > _cacheDuration) return false;

    final now = DateTime.now();
    if (latestGeneration.month != now.month || latestGeneration.year != now.year) {
      return false; // New month, regenerate
    }

    return true;
  }

  Future<void> _saveCachedInsights(List<MonthlyInsight> insights) async {
    // TODO: Save to Hive cache
    // final box = await Hive.openBox<HiveMonthlyInsight>('monthly_insights');
    // await box.put('current_month_insights', insights);

    developer.log('✓ Monthly insights cached: ${insights.length} insights');
  }

  // ─── Insight Generation (T074-T079) ───────────────────────────────────

  Future<List<MonthlyInsight>> _generateInsights() async {
    // T075: Analyze spending patterns
    final patterns = await _analyzeSpendingPatterns();

    // T076: Generate local insights (offline fallback)
    final localInsights = await _generateLocalInsights(patterns);

    // T077: Enhance with AI (if online)
    List<MonthlyInsight> insights;
    try {
      insights = await _enhanceWithAi(localInsights, patterns);
    } catch (e) {
      // AI failed, use local insights
      insights = localInsights;
    }

    // T078: Prioritize and limit to 2-10 insights
    final prioritizedInsights = _prioritizeInsights(insights);

    // T079: Persist to Supabase and cache
    await _saveToSupabase(prioritizedInsights);
    await _saveCachedInsights(prioritizedInsights);

    return prioritizedInsights;
  }

  // ─── Pattern Analysis (T075) ──────────────────────────────────────────

  Future<Map<String, dynamic>> _analyzeSpendingPatterns() async {
    // TODO: Integrate with actual repositories
    // - High-frequency categories
    // - Month-over-month changes
    // - Budget adherence patterns

    // Mock analysis
    return {
      'topSpendingCategory': 'أكل برا',
      'topSpendingAmount': 1500.0,
      'budgetAdherence': 0.85,
      'savingsRate': 0.15,
      'monthOverMonthChange': -0.10, // 10% decrease
      'unusedCategories': ['ترفيه', 'ملابس'],
    };
  }

  // ─── Local Insights Generation (T076) ─────────────────────────────────

  Future<List<MonthlyInsight>> _generateLocalInsights(
    Map<String, dynamic> patterns,
  ) async {
    final insights = <MonthlyInsight>[];

    // Insight 1: Top spending category
    final topCategory = patterns['topSpendingCategory'] as String;
    final topAmount = patterns['topSpendingAmount'] as double;
    insights.add(
      MonthlyInsight.create(
        id: '${DateTime.now().millisecondsSinceEpoch}_1',
        insightType: InsightType.savingsOpportunity,
        title: 'فرصة توفير في $topCategory',
        description:
            'صرفت $topAmount ج.م على $topCategory الشهر ده. لو قللت 20% هتوفر ${(topAmount * 0.2).toStringAsFixed(0)} ج.م!',
        calculatedImpact: topAmount * 0.2,
        generatedAt: DateTime.now(),
        userId: 'current_user', // TODO: Get from auth
      ),
    );

    // Insight 2: Budget adherence (if good)
    final budgetAdherence = patterns['budgetAdherence'] as double;
    if (budgetAdherence >= 0.8) {
      insights.add(
        MonthlyInsight.create(
          id: '${DateTime.now().millisecondsSinceEpoch}_2',
          insightType: InsightType.positivePattern,
          title: 'التزام ممتاز بالميزانية',
          description:
              'إنت ماشي في ${(budgetAdherence * 100).toInt()}% من فئاتك ضمن الميزانية! استمر كده 💪',
          calculatedImpact: budgetAdherence * 100,
          generatedAt: DateTime.now(),
          userId: 'current_user', // TODO: Get from auth
        ),
      );
    }

    // Insight 3: Savings rate
    final savingsRate = patterns['savingsRate'] as double;
    if (savingsRate >= 0.1) {
      insights.add(
        MonthlyInsight.create(
          id: '${DateTime.now().millisecondsSinceEpoch}_3',
          insightType: InsightType.positivePattern,
          title: 'معدل توفير رائع',
          description:
              'بتوفر ${(savingsRate * 100).toInt()}% من دخلك! ده أعلى من المتوسط المصري (10%).',
          calculatedImpact: savingsRate * 100,
          generatedAt: DateTime.now(),
          userId: 'current_user', // TODO: Get from auth
        ),
      );
    }

    return insights;
  }

  // ─── AI Enhancement (T077) ────────────────────────────────────────────

  Future<List<MonthlyInsight>> _enhanceWithAi(
    List<MonthlyInsight> localInsights,
    Map<String, dynamic> patterns,
  ) async {
    // TODO: Integrate with actual AiService
    // Call Gemini API with pattern summary, get personalized recommendations

    await Future.delayed(const Duration(seconds: 2));

    // Mock: Return enhanced insights with better descriptions
    final enhanced = <MonthlyInsight>[];

    for (final insight in localInsights) {
      if (insight.insightType == InsightType.savingsOpportunity) {
        enhanced.add(
          insight.copyWith(
            description:
                '${insight.description}\n\nنصيحة: جرب تطبخ في البيت مرتين في الأسبوع، هتوفر كتير!',
          ),
        );
      } else {
        enhanced.add(insight);
      }
    }

    // Add AI-discovered insight
    enhanced.add(
      MonthlyInsight.create(
        id: '${DateTime.now().millisecondsSinceEpoch}_ai',
        insightType: InsightType.savingsOpportunity,
        title: 'لاحظنا نمط في مصاريفك',
        description:
            'بتصرف أكتر في نص الشهر (بعد المرتب). جرب توزع مصاريفك على طول الشهر عشان تتحكم أحسن.',
        generatedAt: DateTime.now(),
        userId: 'current_user', // TODO: Get from auth
      ),
    );

    return enhanced;
  }

  // ─── Insight Prioritization (T078) ────────────────────────────────────

  List<MonthlyInsight> _prioritizeInsights(List<MonthlyInsight> insights) {
    // Sort by calculated impact (descending)
    insights.sort((a, b) {
      final impactA = a.calculatedImpact ?? 0;
      final impactB = b.calculatedImpact ?? 0;
      return impactB.compareTo(impactA);
    });

    // Limit to 2-10 insights
    const minInsights = 2;
    const maxInsights = 10;

    if (insights.length < minInsights) {
      return insights; // Return all if less than min
    } else if (insights.length > maxInsights) {
      return insights.sublist(0, maxInsights); // Limit to max
    } else {
      return insights;
    }
  }

  // ─── Persistence (T079) ───────────────────────────────────────────────

  Future<void> _saveToSupabase(List<MonthlyInsight> insights) async {
    try {
      // TODO: Integrate with Supabase repository
      // await supabase.from('monthly_insights').insert(
      //   insights.map((i) => i.toJson()).toList(),
      // );

      developer.log('✓ Monthly insights saved to Supabase: ${insights.length} insights');
    } catch (e) {
      // Non-blocking error
      developer.log('⚠ Failed to save insights to Supabase: $e');
    }
  }
}
