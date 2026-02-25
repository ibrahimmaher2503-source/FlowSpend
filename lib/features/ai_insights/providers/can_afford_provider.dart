import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/can_afford_analysis.dart';

// ─── State ────────────────────────────────────────────────────────────────────

sealed class CanAffordState {
  const CanAffordState();
}

class CanAffordInitial extends CanAffordState {
  const CanAffordInitial();
}

class CanAffordLoading extends CanAffordState {
  const CanAffordLoading();
}

class CanAffordSuccess extends CanAffordState {
  final CanAffordAnalysis analysis;
  const CanAffordSuccess(this.analysis);
}

class CanAffordError extends CanAffordState {
  final String message;
  const CanAffordError(this.message);
}

// ─── Provider ─────────────────────────────────────────────────────────────────

final canAffordProvider = NotifierProvider<CanAffordNotifier, CanAffordState>(
  CanAffordNotifier.new,
);

// ─── Notifier ─────────────────────────────────────────────────────────────────

class CanAffordNotifier extends Notifier<CanAffordState> {
  @override
  CanAffordState build() => const CanAffordInitial();

  // ─── Public API ───────────────────────────────────────────────────────

  /// Analyze affordability for a given item
  /// Validates input, attempts AI analysis, falls back to local calculation
  Future<void> analyze({
    required String itemName,
    required double itemPrice,
  }) async {
    // T043: Input validation
    final validationError = _validateInput(itemName, itemPrice);
    if (validationError != null) {
      state = CanAffordError(validationError);
      return;
    }

    state = const CanAffordLoading();

    try {
      // T039: Assemble financial context
      final context = await _buildFinancialContext();

      // T040: Calculate local score (always available)
      final localScore = _calculateLocalScore(
        itemPrice: itemPrice,
        netWorth: context['netWorth'] as double,
      );

      // T041: Attempt AI analysis with timeout
      CanAffordAnalysis? aiAnalysis;
      try {
        aiAnalysis = await _fetchAiAnalysis(
          itemName: itemName,
          itemPrice: itemPrice,
          context: context,
        ).timeout(const Duration(seconds: 5));
      } catch (_) {
        // AI failed - use local fallback
        aiAnalysis = null;
      }

      // Build final analysis (AI or local)
      final analysis = aiAnalysis ??
          _buildLocalAnalysis(
            itemName: itemName,
            itemPrice: itemPrice,
            localScore: localScore,
            context: context,
          );

      state = CanAffordSuccess(analysis);
    } catch (e) {
      state = const CanAffordError('حدث مشكلة في التحليل - جرب تاني');
    }
  }

  /// Reset to initial state (for "تحليل عنصر تاني" button)
  void reset() {
    state = const CanAffordInitial();
  }

  // ─── Input Validation (T043) ──────────────────────────────────────────

  String? _validateInput(String itemName, double itemPrice) {
    if (itemName.trim().isEmpty) {
      return 'اكتب اسم المنتج';
    }
    if (itemName.length > 100) {
      return 'اسم المنتج طويل جداً (حد أقصى 100 حرف)';
    }
    if (itemPrice <= 0) {
      return 'السعر لازم يكون أكبر من صفر';
    }
    if (itemPrice > 10000000) {
      return 'السعر كبير جداً (حد أقصى 10 مليون جنيه)';
    }
    return null;
  }

  // ─── Financial Context Assembly (T039) ────────────────────────────────

  Future<Map<String, dynamic>> _buildFinancialContext() async {
    // TODO: Integrate with actual repositories
    // For MVP, return mock data

    // Mock financial data
    return {
      'netWorth': 15000.0, // Total available money
      'monthlyIncome': 8000.0,
      'monthlyExpenses': 6000.0,
      'monthlySavings': 2000.0,
      'walletBalances': {
        'نقدي': 3000.0,
        'بنك': 10000.0,
        'محفظة': 2000.0,
      },
      'categoryBudgets': {
        'أكل برا': 500.0,
        'مواصلات': 400.0,
      },
      'savingsGoals': [
        {'name': 'سفر', 'target': 20000.0, 'current': 5000.0},
      ],
    };
  }

  // ─── Local Affordability Calculation (T040) ───────────────────────────

  int _calculateLocalScore({
    required double itemPrice,
    required double netWorth,
  }) {
    if (itemPrice <= 0) return 0;

    // Simple formula: (net worth / item price) * 100
    // Capped at 100
    final score = ((netWorth / itemPrice) * 100).clamp(0, 100).toInt();
    return score;
  }

  // ─── AI Analysis (T041) ───────────────────────────────────────────────

  Future<CanAffordAnalysis?> _fetchAiAnalysis({
    required String itemName,
    required double itemPrice,
    required Map<String, dynamic> context,
  }) async {
    // TODO: Integrate with actual AiService
    // For MVP, simulate AI response with delay

    await Future.delayed(const Duration(seconds: 1));

    // Mock AI analysis
    final netWorth = context['netWorth'] as double;
    final score = _calculateLocalScore(
      itemPrice: itemPrice,
      netWorth: netWorth,
    );

    String verdict;
    String explanation;

    if (score >= 70) {
      verdict = 'قدر تشتريه دلوقتي';
      explanation =
          'معاك فلوس كفاية دلوقتي. المبلغ ده مش هيأثر على وضعك المالي بشكل كبير. اتفضل اشتري براحتك! 💰';
    } else if (score >= 40) {
      verdict = 'ممكن بس خطر';
      explanation =
          'تقدر تشتريه بس هيأثر على ميزانيتك. لو مش ضروري يفضل تستنى شوية. أو خصص مبلغ شهري ليه عشان توفر بشكل أفضل. ⚠️';
    } else {
      verdict = 'مش قادر دلوقتي';
      explanation =
          'السعر ده أكبر من وضعك المالي الحالي. يفضل تستنى وتوفر أول. خلي عينك على ميزانيتك وحاول تزود مدخراتك. 🎯';
    }

    final weeksToSave = _calculateWeeksToSave(
      itemPrice: itemPrice,
      monthlySavings: context['monthlySavings'] as double,
    );

    return CanAffordAnalysis.create(
      itemName: itemName,
      itemPrice: itemPrice,
      affordabilityScore: score,
      verdict: verdict,
      detailedExplanation: explanation,
      weeksToSave: score < 70 ? weeksToSave : null,
      generatedAt: DateTime.now(),
      userId: 'current_user', // TODO: Get from auth
      isAiGenerated: true,
    );
  }

  // ─── Local Fallback Analysis ──────────────────────────────────────────

  CanAffordAnalysis _buildLocalAnalysis({
    required String itemName,
    required double itemPrice,
    required int localScore,
    required Map<String, dynamic> context,
  }) {
    // Determine verdict based on score
    String verdict;
    String explanation;

    if (localScore >= 70) {
      verdict = 'قدر تشتريه دلوقتي';
      explanation = 'حسب وضعك المالي الحالي، تقدر تشتري ده دلوقتي.';
    } else if (localScore >= 40) {
      verdict = 'ممكن بس خطر';
      explanation = 'ممكن تشتريه بس هيأثر على ميزانيتك.';
    } else {
      verdict = 'مش قادر دلوقتي';
      explanation = 'يفضل تستنى وتوفر أكتر.';
    }

    final weeksToSave = _calculateWeeksToSave(
      itemPrice: itemPrice,
      monthlySavings: context['monthlySavings'] as double,
    );

    return CanAffordAnalysis.create(
      itemName: itemName,
      itemPrice: itemPrice,
      affordabilityScore: localScore,
      verdict: verdict,
      detailedExplanation: explanation,
      weeksToSave: localScore < 70 ? weeksToSave : null,
      generatedAt: DateTime.now(),
      userId: 'current_user', // TODO: Get from auth
      isAiGenerated: false, // Local calculation
    );
  }

  // ─── Weeks to Save Calculation (T042) ─────────────────────────────────

  int? _calculateWeeksToSave({
    required double itemPrice,
    required double monthlySavings,
  }) {
    if (monthlySavings <= 0) return null;

    // Formula: (itemPrice / (monthlySavings / 4)).ceil()
    // Assuming 4 weeks per month
    final weeksPerMonth = 4.0;
    final weeklySavings = monthlySavings / weeksPerMonth;
    final weeks = (itemPrice / weeklySavings).ceil();

    return weeks;
  }
}
