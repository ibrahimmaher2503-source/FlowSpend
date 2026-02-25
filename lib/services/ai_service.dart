import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

import '../core/config/app_config.dart';
import '../data/repositories/providers.dart' show geminiModelProvider;

// ─── Data models ──────────────────────────────────────────────────────────────

class MonthlySummaryData {
  final String month;
  final double income;
  final double expenses;
  final double savings;
  final String topCategory;
  final double topCategoryAmount;
  final double vsLastMonth; // percent change vs previous month expenses
  final Map<String, double> categoryBreakdown;

  const MonthlySummaryData({
    required this.month,
    required this.income,
    required this.expenses,
    required this.savings,
    required this.topCategory,
    required this.topCategoryAmount,
    required this.vsLastMonth,
    this.categoryBreakdown = const {},
  });
}

class AffordabilityResult {
  final bool canAfford;
  final int score; // 0-100
  final String advice;
  final int? weeksNeeded;

  const AffordabilityResult({
    required this.canAfford,
    required this.score,
    required this.advice,
    this.weeksNeeded,
  });
}

class MonthlyRecapData {
  final String headline;
  final String topCategory;
  final String savingsStatement;
  final String vsLastMonth;
  final String shareableText;
  final List<String> highlights;
  final int savingsScore; // 0-100

  const MonthlyRecapData({
    required this.headline,
    required this.topCategory,
    required this.savingsStatement,
    required this.vsLastMonth,
    required this.shareableText,
    this.highlights = const [],
    this.savingsScore = 0,
  });
}

class SpendingInsight {
  final String title;
  final String description;
  final String emoji;
  final SpendingInsightType type;

  const SpendingInsight({
    required this.title,
    required this.description,
    required this.emoji,
    required this.type,
  });
}

enum SpendingInsightType { warning, tip, achievement, anomaly }

// ─── System prompt ────────────────────────────────────────────────────────────

const _systemPrompt = '''
أنت "مستشارك المالي" — مستشار مالي شخصي في تطبيق FlowSpend.
شخصيتك: صديق مصري صريح وخفيف الدم، بتتكلم بالعامية المصرية.
قواعدك:
1. دايماً اتكلم بالعربية المصرية (مش الفصحى)
2. خليك عملي ومباشر — نصائح تنفع فعلاً مش كلام عام
3. استخدم أرقام المستخدم الحقيقية في ردك
4. لو الوضع كويس — شجعه. لو الوضع وحش — كن صريح بس مش قاسي
5. لا تستخدم نجوم (*) أو ماركداون في ردودك
6. كل رد يكون قصير — جملتين لـ 4 على الأكثر
7. ممكن تستخدم إيموجي بس بشكل معقول
''';

// ─── Content Moderation ──────────────────────────────────────────────────────

class ContentModerator {
  // Arabic profanity filter - basic blacklist
  // In production, this should be more comprehensive
  static final _blacklist = <String>[
    // Add context-specific offensive words
    // This is a placeholder - coordinate with Arabic content reviewer
  ];

  static bool isAppropriate(String text) {
    if (text.trim().isEmpty) return false;

    final normalized = text
        .toLowerCase()
        .replaceAll(RegExp(r'[^\u0600-\u06FF\sa-z0-9]'), '');

    // Check against blacklist
    return !_blacklist.any((word) => normalized.contains(word));
  }

  static String getSafeFallback() {
    const templates = [
      'مصاريفك ماشية كويس — استمر في تسجيل كل حاجة! 📊',
      'شكلك بتتحكم في فلوسك — كده تمام 👍',
      'مصاريفك عادية — خلي عينك على الميزانية',
    ];
    return templates[Random().nextInt(templates.length)];
  }
}

// ─── AiService ────────────────────────────────────────────────────────────────

class AiService {
  GenerativeModel? _model;
  bool _initialized = false;
  final _random = Random();

  // Circuit Breaker
  DateTime? _circuitBreakerUntil;
  static const _circuitBreakerDuration = Duration(seconds: 60);

  // Retry Configuration
  static const _maxRetries = 3;
  static const _baseDelayMs = 1000; // 1 second

  AiService();

  AiService.withModel(GenerativeModel model) {
    _model = model;
    _initialized = true;
  }

  Future<void> init() async {
    if (AppConfig.geminiApiKey.isEmpty) return;
    _model = GenerativeModel(
      model: 'gemini-2.0-flash',
      apiKey: AppConfig.geminiApiKey,
      systemInstruction: Content.system(_systemPrompt),
      generationConfig: GenerationConfig(
        maxOutputTokens: 600,
        temperature: 0.8,
      ),
    );
    _initialized = true;
  }

  bool get isAvailable => _initialized;

  bool get _isCircuitOpen =>
      _circuitBreakerUntil != null &&
      DateTime.now().isBefore(_circuitBreakerUntil!);

  void _enableCircuitBreaker() {
    _circuitBreakerUntil = DateTime.now().add(_circuitBreakerDuration);
  }

  // ─── Retry Logic with Exponential Backoff ────────────────────────────

  Future<T> _callWithRetry<T>({
    required Future<T> Function() apiCall,
    required T fallback,
  }) async {
    // Check circuit breaker first
    if (_isCircuitOpen) {
      return fallback;
    }

    int attempt = 0;
    while (attempt < _maxRetries) {
      try {
        return await apiCall().timeout(
          const Duration(seconds: 10),
          onTimeout: () => throw TimeoutException('Gemini API timeout'),
        );
      } on SocketException {
        // Network error - retry with exponential backoff
        attempt++;
        if (attempt >= _maxRetries) return fallback;
        await Future.delayed(
          Duration(milliseconds: _baseDelayMs * (1 << attempt)),
        );
      } on TimeoutException {
        // Timeout - no retry, immediate fallback
        return fallback;
      } catch (e) {
        // Other errors (rate limit, API error)
        final errorStr = e.toString();
        if (errorStr.contains('429') ||
            errorStr.contains('ResourceExhausted') ||
            errorStr.contains('RESOURCE_EXHAUSTED')) {
          _enableCircuitBreaker();
        }
        return fallback;
      }
    }
    return fallback;
  }

  // ─── Monthly Insights ─────────────────────────────────────────────────

  Future<List<String>> getMonthlyInsights(MonthlySummaryData summary) async {
    if (!_initialized) return _rotatedDefaultInsights();

    final vsText = summary.vsLastMonth > 0
        ? 'أعلى بنسبة ${summary.vsLastMonth.toStringAsFixed(1)}%'
        : 'أقل بنسبة ${summary.vsLastMonth.abs().toStringAsFixed(1)}%';

    final catBreakdown = summary.categoryBreakdown.entries
        .take(5)
        .map((e) => '- ${e.key}: ${e.value.toStringAsFixed(0)} ج.م')
        .join('\n');

    final prompt = '''
بيانات شهر ${summary.month}:
- الدخل: ${summary.income.toStringAsFixed(0)} ج.م
- المصاريف: ${summary.expenses.toStringAsFixed(0)} ج.م
- التوفير: ${summary.savings.toStringAsFixed(0)} ج.م
- أعلى تصنيف: ${summary.topCategory} (${summary.topCategoryAmount.toStringAsFixed(0)} ج.م)
- مقارنة بالشهر اللي فات: $vsText
${catBreakdown.isNotEmpty ? '\nتوزيع المصاريف:\n$catBreakdown' : ''}

اكتب 3 نصائح مالية عملية. كل نصيحة في سطر لوحدها.
النصيحة الأولى عن أكبر تصنيف مصاريف.
النصيحة التانية عن التوفير.
النصيحة التالتة عن حاجة المستخدم ممكن يعملها الشهر الجاي.
''';

    try {
      final response = await _model!.generateContent([Content.text(prompt)]);
      final text = response.text ?? '';
      final lines =
          text.split('\n').where((l) => l.trim().isNotEmpty).take(3).toList();
      return lines.isNotEmpty ? lines : _rotatedDefaultInsights();
    } catch (_) {
      return _rotatedDefaultInsights();
    }
  }

  // ─── Affordability Analysis ───────────────────────────────────────────

  Future<AffordabilityResult> canAffordAnalysis({
    required String itemName,
    required double itemPrice,
    required double netWorth,
    required double monthlyIncome,
    required double monthlyExpenses,
  }) async {
    final monthlySavings = monthlyIncome - monthlyExpenses;
    final weeksNeeded =
        monthlySavings > 0 ? (itemPrice / (monthlySavings / 4)).ceil() : null;
    final score = ((netWorth / itemPrice.clamp(1, double.infinity)) * 100)
        .clamp(0, 100)
        .toInt();

    if (!_initialized) {
      return AffordabilityResult(
        canAfford: netWorth >= itemPrice,
        score: score,
        advice: netWorth >= itemPrice
            ? 'تقدر تشتريه دلوقتي بس فكر كويس — هيأثر على توفيرك'
            : 'محتاج توفر لمدة ${weeksNeeded ?? '?'} أسابيع كمان',
        weeksNeeded: weeksNeeded,
      );
    }

    final prompt = '''
المستخدم عايز يشتري: $itemName بسعر ${itemPrice.toStringAsFixed(0)} ج.م

بياناته المالية:
- صافي الثروة: ${netWorth.toStringAsFixed(0)} ج.م
- الدخل الشهري: ${monthlyIncome.toStringAsFixed(0)} ج.م
- المصاريف الشهرية: ${monthlyExpenses.toStringAsFixed(0)} ج.م
- التوفير الشهري: ${monthlySavings.toStringAsFixed(0)} ج.م
${weeksNeeded != null ? '- محتاج $weeksNeeded أسبوع توفير تقريباً' : '- مش بيوفر حالياً'}

قوله بصراحة يشتري ولا لأ ونصيحة عملية.
لو السعر أقل من 5% من دخله — شجعه.
لو أكتر من 50% — حذره.
رد في جملتين بالكتير.
''';

    try {
      final response = await _model!.generateContent([Content.text(prompt)]);
      return AffordabilityResult(
        canAfford: netWorth >= itemPrice,
        score: score,
        advice: response.text ?? '',
        weeksNeeded: weeksNeeded,
      );
    } catch (_) {
      return AffordabilityResult(
        canAfford: netWorth >= itemPrice,
        score: score,
        advice: netWorth >= itemPrice
            ? 'تقدر تشتريه بس خلي بالك من ميزانيتك'
            : 'لسه محتاج توفر — خليك صبور',
        weeksNeeded: weeksNeeded,
      );
    }
  }

  // ─── Receipt Judge ────────────────────────────────────────────────────

  Future<String> judgeReceipt(
    List<Map<String, dynamic>> recentTransactions,
  ) async {
    if (!_initialized || recentTransactions.isEmpty) {
      return _rotatedJudgements();
    }

    final total = recentTransactions.fold<double>(
      0,
      (s, t) => s + ((t['amount'] as num?)?.toDouble() ?? 0),
    );

    final summary = recentTransactions
        .take(10)
        .map(
          (t) =>
              '- ${t['description'] ?? 'مصروف'}: ${(t['amount'] as num?)?.toStringAsFixed(0) ?? '0'} ج.م',
        )
        .join('\n');

    final prompt = '''
المستخدم صرف ${total.toStringAsFixed(0)} ج.م في آخر ${recentTransactions.length} معاملة:
$summary

اكتب تعليق ساخر وخفيف الدم عن مصاريفه.
لو صرف على أكل كتير — علق على كده.
لو صرف على مواصلات كتير — اقترح بديل.
لو مصاريفه معقولة — امدحه.
جملة واحدة أو جملتين بالكتير.
''';

    try {
      final response = await _model!.generateContent([Content.text(prompt)]);
      return response.text ?? _rotatedJudgements();
    } catch (_) {
      return _rotatedJudgements();
    }
  }

  // ─── Monthly Recap ────────────────────────────────────────────────────

  Future<MonthlyRecapData> generateMonthlyRecap(
    MonthlySummaryData summary,
  ) async {
    final savingsRate = summary.income > 0
        ? (summary.savings / summary.income * 100).round()
        : 0;
    final savingsScore = savingsRate.clamp(0, 100);

    final vsText = summary.vsLastMonth > 0
        ? 'مصاريفك زادت ${summary.vsLastMonth.toStringAsFixed(0)}% عن الشهر اللي فات'
        : 'مصاريفك قلت ${summary.vsLastMonth.abs().toStringAsFixed(0)}% عن الشهر اللي فات 💪';

    if (!_initialized) {
      return _defaultRecap(summary, savingsScore, vsText);
    }

    final prompt = '''
اكتب ملخص شهر ${summary.month}:
- دخل: ${summary.income.toStringAsFixed(0)} ج.م
- مصاريف: ${summary.expenses.toStringAsFixed(0)} ج.م
- توفير: ${summary.savings.toStringAsFixed(0)} ج.م ($savingsRate%)
- أعلى تصنيف: ${summary.topCategory}
- مقارنة بالشهر اللي فات: $vsText

اكتب:
1. عنوان جذاب (سطر واحد)
2. 3 نقاط مهمة (كل واحدة سطر)
3. نص قابل للمشاركة على السوشيال (جملتين)
فصّل كل قسم بسطر فاضي.
''';

    try {
      final response = await _model!.generateContent([Content.text(prompt)]);
      final text = response.text ?? '';
      final sections = text.split('\n\n');

      final headline = sections.isNotEmpty
          ? sections[0].trim()
          : 'ملخص شهر ${summary.month}';
      final highlights = sections.length > 1
          ? sections[1]
              .split('\n')
              .where((l) => l.trim().isNotEmpty)
              .take(3)
              .toList()
          : <String>[];
      final shareable = sections.length > 2
          ? sections[2].trim()
          : '📊 شهر ${summary.month}: وفرت ${summary.savings.toStringAsFixed(0)} ج.م #FlowSpend';

      return MonthlyRecapData(
        headline: headline,
        topCategory: summary.topCategory,
        savingsStatement:
            'وفرت ${summary.savings.toStringAsFixed(0)} ج.م ($savingsRate% من دخلك)',
        vsLastMonth: vsText,
        shareableText: shareable,
        highlights: highlights,
        savingsScore: savingsScore,
      );
    } catch (_) {
      return _defaultRecap(summary, savingsScore, vsText);
    }
  }

  // ─── Daily Financial Tip ──────────────────────────────────────────────

  Future<String> getDailyTip({
    double? totalSpentToday,
    double? dailyBudget,
    int? streakDays,
  }) async {
    if (!_initialized) return _rotatedDailyTips();

    final context = StringBuffer('اكتب نصيحة مالية يومية قصيرة.\n');
    if (totalSpentToday != null) {
      context.writeln(
        'المستخدم صرف ${totalSpentToday.toStringAsFixed(0)} ج.م النهاردة.',
      );
    }
    if (dailyBudget != null) {
      context.writeln(
        'ميزانيته اليومية: ${dailyBudget.toStringAsFixed(0)} ج.م.',
      );
    }
    if (streakDays != null && streakDays > 0) {
      context.writeln('مسجل مصاريفه من $streakDays يوم متواصل.');
    }
    context.writeln('جملة واحدة أو جملتين بالكتير.');

    try {
      final response =
          await _model!.generateContent([Content.text(context.toString())]);
      return response.text ?? _rotatedDailyTips();
    } catch (_) {
      return _rotatedDailyTips();
    }
  }

  // ─── Spending Pattern Analysis ────────────────────────────────────────

  Future<List<SpendingInsight>> analyzeSpendingPatterns(
    List<Map<String, dynamic>> transactions, {
    double? monthlyIncome,
  }) async {
    if (transactions.isEmpty) return [];

    // Local heuristic analysis (always works, no API needed)
    final insights = <SpendingInsight>[];
    final byCat = <String, double>{};
    final byDay = <int, double>{};

    for (final t in transactions) {
      final cat = (t['description'] ?? 'أخرى') as String;
      final amount = (t['amount'] as num?)?.toDouble() ?? 0;
      final day = (t['date'] as DateTime?)?.weekday ?? 0;

      byCat[cat] = (byCat[cat] ?? 0) + amount;
      byDay[day] = (byDay[day] ?? 0) + amount;
    }

    // Detect top spending category
    if (byCat.isNotEmpty) {
      final topEntry =
          byCat.entries.reduce((a, b) => a.value > b.value ? a : b);
      final totalSpent = byCat.values.fold(0.0, (a, b) => a + b);
      final pct = (topEntry.value / totalSpent * 100).round();
      if (pct > 40) {
        insights.add(SpendingInsight(
          title: '${topEntry.key} بياخد نصيب الأسد',
          description:
              '$pct% من مصاريفك رايحين على ${topEntry.key} — حاول تقلل شوية',
          emoji: '🔍',
          type: SpendingInsightType.warning,
        ),);
      }
    }

    // Detect expensive day
    if (byDay.isNotEmpty) {
      final topDay = byDay.entries.reduce((a, b) => a.value > b.value ? a : b);
      const dayNames = {
        1: 'الإتنين',
        2: 'التلات',
        3: 'الأربع',
        4: 'الخميس',
        5: 'الجمعة',
        6: 'السبت',
        7: 'الحد',
      };
      insights.add(SpendingInsight(
        title: 'يوم ${dayNames[topDay.key] ?? 'مجهول'} أغلى يوم',
        description:
            'بتصرف أكتر يوم ${dayNames[topDay.key]} — خلي بالك من الإنفاق فيه',
        emoji: '📅',
        type: SpendingInsightType.tip,
      ),);
    }

    // Small transactions add up
    final smallTxCount =
        transactions.where((t) => ((t['amount'] as num?) ?? 0) < 20).length;
    if (smallTxCount > 10) {
      insights.add(SpendingInsight(
        title: 'المصاريف الصغيرة بتتجمع',
        description:
            'عندك $smallTxCount معاملة أقل من 20 ج.م — المبالغ الصغيرة بتعمل مبلغ كبير',
        emoji: '💸',
        type: SpendingInsightType.anomaly,
      ),);
    }

    // Savings rate check
    if (monthlyIncome != null && monthlyIncome > 0) {
      final totalSpent = byCat.values.fold(0.0, (a, b) => a + b);
      final savingsRate = ((monthlyIncome - totalSpent) / monthlyIncome * 100);
      if (savingsRate >= 20) {
        insights.add(SpendingInsight(
          title: 'بطل في التوفير! 🏆',
          description:
              'بتوفر ${savingsRate.toStringAsFixed(0)}% من دخلك — كده ممتاز',
          emoji: '🏆',
          type: SpendingInsightType.achievement,
        ),);
      } else if (savingsRate < 10) {
        insights.add(SpendingInsight(
          title: 'التوفير محتاج شغل',
          description:
              'بتوفر ${savingsRate.toStringAsFixed(0)}% بس — حاول توصل لـ 20% على الأقل',
          emoji: '⚠️',
          type: SpendingInsightType.warning,
        ),);
      }
    }

    // Enrich with AI if available
    if (_initialized && insights.isNotEmpty) {
      try {
        final localSummary =
            insights.map((i) => '- ${i.title}: ${i.description}').join('\n');
        final prompt = '''
بناءً على التحليل ده:
$localSummary

اكتب نصيحة عملية واحدة بس يفضل يعملها النهاردة. جملة واحدة.
''';
        final response = await _model!.generateContent([Content.text(prompt)]);
        final tip = response.text?.trim();
        if (tip != null && tip.isNotEmpty) {
          insights.add(SpendingInsight(
            title: 'نصيحة اليوم',
            description: tip,
            emoji: '💡',
            type: SpendingInsightType.tip,
          ),);
        }
      } catch (_) {
        // AI enrichment is optional
      }
    }

    return insights;
  }

  // ─── Auto-categorize Transaction ──────────────────────────────────────

  Future<String?> categorizeTransaction(String description) async {
    if (!_initialized || description.trim().isEmpty) {
      return _localCategorize(description);
    }

    final prompt = '''
صنف المعاملة دي في تصنيف واحد بس:
"$description"

التصنيفات المتاحة:
أكل برا، سوبرماركت، أوردر، مواصلات، بنزين، صحة، فواتير، إلكترونيات، ملابس، تعليم، ترفيه، هدايا، اشتراكات، إيجار، أخرى

رد بكلمة التصنيف بس، من غير أي شرح.
''';

    try {
      final response = await _model!.generateContent([Content.text(prompt)]);
      return response.text?.trim();
    } catch (_) {
      return _localCategorize(description);
    }
  }

  // ─── Savings Goal Advice ──────────────────────────────────────────────

  Future<String> suggestSavingsGoal({
    required double monthlyIncome,
    required double monthlyExpenses,
    String? currentGoal,
  }) async {
    final monthlySavings = monthlyIncome - monthlyExpenses;
    if (!_initialized) {
      if (monthlySavings <= 0) {
        return 'محتاج تقلل مصاريفك الأول — حاول تبدأ بتوفير 10% من دخلك';
      }
      return 'بتوفر ${monthlySavings.toStringAsFixed(0)} ج.م شهرياً — حط هدف واقعي وابدأ';
    }

    final prompt = '''
المستخدم دخله ${monthlyIncome.toStringAsFixed(0)} ج.م ومصاريفه ${monthlyExpenses.toStringAsFixed(0)} ج.م.
توفيره الشهري: ${monthlySavings.toStringAsFixed(0)} ج.م.
${currentGoal != null ? 'هدفه الحالي: $currentGoal' : 'ملوش هدف توفير حالياً.'}

اقترح هدف توفير واقعي مع خطوات عملية يبدأ بيها.
3 جمل بالكتير.
''';

    try {
      final response = await _model!.generateContent([Content.text(prompt)]);
      return response.text ?? 'ابدأ بتوفير 20% من دخلك وزوّد تدريجياً';
    } catch (_) {
      return 'ابدأ بتوفير ${(monthlyIncome * 0.2).toStringAsFixed(0)} ج.م شهرياً وشوف بعد 3 شهور';
    }
  }

  // ─── Default / fallback helpers ───────────────────────────────────────

  String? _localCategorize(String description) {
    final lower = description.toLowerCase();
    final categoryMap = <String, List<String>>{
      'أكل برا': ['مطعم', 'أكل', 'فول', 'كشري', 'بيتزا', 'شاورما', 'كباب'],
      'أوردر': ['طلبات', 'ديليفري', 'delivery', 'elmenus'],
      'سوبرماركت': ['كارفور', 'سوبر', 'بقالة', 'جمعية', 'خضار', 'عطارة'],
      'مواصلات': ['أوبر', 'uber', 'كريم', 'careem', 'تاكسي', 'مترو', 'باص'],
      'بنزين': ['بنزين', 'وقود', 'بترول', 'محطة'],
      'صحة': ['دكتور', 'دواء', 'صيدلية', 'مستشفى', 'تحاليل', 'أسنان'],
      'فواتير': ['كهربا', 'مياه', 'غاز', 'نت', 'فاتورة', 'تليفون'],
      'ملابس': ['هدوم', 'ملابس', 'جزمة', 'حذاء', 'lc waikiki', 'zara'],
      'تعليم': ['كورس', 'تعليم', 'كتاب', 'udemy', 'مدرسة'],
      'ترفيه': ['سينما', 'نتفلكس', 'netflix', 'spotify', 'لعبة', 'ملاهي'],
    };

    for (final entry in categoryMap.entries) {
      for (final keyword in entry.value) {
        if (lower.contains(keyword)) return entry.key;
      }
    }
    return null;
  }

  List<String> _rotatedDefaultInsights() {
    final allInsights = [
      [
        'راجع اشتراكاتك — الاشتراكات اللي مش بتستخدمها بتاكل فلوسك',
        'حط حد يومي للمصاريف وحاول متخطيهوش',
        'افتح حساب توفير منفصل — اللي مش شايفه مش بيصرفه',
      ],
      [
        'سجل كل مصروف مهما كان صغير — ده أول خطوة للسيطرة',
        'لو بتطلب أكل أوردر كتير — جرب تطبخ 3 أيام في الأسبوع',
        'اعمل ميزانية لكل تصنيف وشوف مين اللي بياخد أكتر من حقه',
      ],
      [
        'الفواتير الثابتة ممكن تتفاوض عليها — جرب',
        'قارن أسعار قبل ما تشتري أي حاجة فوق 500 ج.م',
        'لو بتوفر أقل من 10% — ده إنذار محتاج تاخد بالك',
      ],
    ];
    return allInsights[_random.nextInt(allInsights.length)];
  }

  String _rotatedJudgements() {
    const judgements = [
      'مصاريفك عادية — بس خلي عينك على التفاصيل 👀',
      'ماشي الحال — بس ممكن تعمل أحسن من كده 😉',
      'يعني مش وحش — بس برضو مش مثالي 🤷',
      'استمر في التسجيل وهتلاحظ الفرق قريب 📊',
      'لو سألت محاسب هيقولك "ممكن أحسن" 😄',
    ];
    return judgements[_random.nextInt(judgements.length)];
  }

  String _rotatedDailyTips() {
    const tips = [
      '💡 قبل ما تشتري حاجة — استنى 24 ساعة. لو لسه عايزها بكره، يبقى اشتريها.',
      '💡 خلّي في جيبك كاش بس للمشتريات الصغيرة — الموبايل بيخلي الصرف أسهل.',
      '💡 اعمل لنفسك "يوم بدون صرف" مرة في الأسبوع.',
      '💡 اشتري الخضار والفاكهة من السوق مش السوبرماركت — الفرق كبير.',
      '💡 لو عندك قرض أو قسط — حاول تسدد اللي فايدته أعلى الأول.',
      '💡 كل ما تقبض — حوّل 20% مباشرة لحساب التوفير.',
      '💡 اتفرج على مصاريف الأسبوع اللي فات كل يوم أحد.',
    ];
    return tips[_random.nextInt(tips.length)];
  }

  MonthlyRecapData _defaultRecap(
    MonthlySummaryData s,
    int savingsScore,
    String vsText,
  ) {
    return MonthlyRecapData(
      headline: savingsScore >= 20
          ? '🎉 شهر ${s.month} كان كويس!'
          : '📊 ملخص شهر ${s.month}',
      topCategory: s.topCategory,
      savingsStatement:
          'وفرت ${s.savings.toStringAsFixed(0)} ج.م ($savingsScore% من دخلك)',
      vsLastMonth: vsText,
      shareableText:
          '📊 شهر ${s.month}: وفرت ${s.savings.toStringAsFixed(0)} ج.م من دخلي! #FlowSpend',
      highlights: [
        'أعلى تصنيف: ${s.topCategory}',
        'نسبة التوفير: $savingsScore%',
        vsText,
      ],
      savingsScore: savingsScore,
    );
  }
}

final aiServiceProvider = Provider<AiService>((ref) {
  final model = ref.watch(geminiModelProvider);
  return AiService.withModel(model);
});
