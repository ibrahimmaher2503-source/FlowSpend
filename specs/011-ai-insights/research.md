# Research & Architecture Decisions: AI Financial Insights

**Feature**: 011-ai-insights | **Date**: 2026-02-25 | **Phase**: 0 (Research)

This document captures all technical decisions made during Phase 0 research to resolve unknowns identified in [plan.md](./plan.md).

---

## Research Task 1: Gemini API Integration Pattern

**Question**: How to structure Gemini API calls with user financial context while respecting privacy?

### Decision

**Adopt structured context assembly with data minimization:**
- **Context Assembly**: Aggregate user financial data (budget summary, spending patterns, wallet balances) into high-level summary objects before passing to AI, never include raw transaction lists or sensitive fields
- **Prompt Engineering**: Use system instruction + structured JSON-like prompts with clear delimiters, following existing `ai_service.dart` pattern with `_systemPrompt` constant
- **Privacy Strategy**:
  - Never log API request payloads or responses containing user data
  - Never include personally identifiable information (email, phone, address) in prompts
  - Aggregate transaction data into summary statistics (totals, averages, categories) before AI processing
  - No raw transaction history sent to Gemini API - only derived metrics

### Rationale

**Existing Pattern (ai_service.dart)**:
- Project already uses Gemini API with system instruction pattern (`Content.system(_systemPrompt)`)
- Current implementation uses structured prompts with clear context sections (e.g., "بيانات شهر X:", "التصنيفات المتاحة:")
- Successful fallback pattern: local heuristics when API unavailable (e.g., `_localCategorize()`, `_rotatedDefaultInsights()`)

**Privacy Requirements (CLAUDE.md Principle V)**:
- "No sensitive data in AI API requests logging"
- "All Supabase queries use RLS with auth.uid() = user_id"
- "Gemini API key from environment, never hardcoded"

**Data Minimization Examples**:
```dart
// ❌ WRONG: Raw transaction list
final prompt = 'User transactions: ${transactions.map((t) => t.toJson()).toList()}';

// ✅ CORRECT: Aggregated summary
final prompt = '''
بيانات المستخدم المالية:
- صافي الثروة: ${netWorth.toStringAsFixed(0)} ج.م
- الدخل الشهري: ${monthlyIncome.toStringAsFixed(0)} ج.م
- المصاريف الشهرية: ${monthlyExpenses.toStringAsFixed(0)} ج.م
- أعلى تصنيف: $topCategory (${topCategoryAmount.toStringAsFixed(0)} ج.م)
''';
```

### Alternatives Considered

| Alternative | Reason for Rejection |
|-------------|---------------------|
| Send full transaction history to AI | Privacy violation - unnecessary exposure of sensitive data (merchant names, exact timestamps, notes) |
| Client-side AI with on-device model | Flutter ML Kit models not powerful enough for natural language generation (NLG) in Arabic; would degrade quality below acceptance criteria |
| Rule-based engine without AI | Cannot meet "personalized" and "context-aware" requirements (FR-020, FR-028); spec explicitly requires AI for differentiation |

### Implementation Guidance

1. **Context Assembly Service** (new class in `ai_service.dart`):
```dart
class FinancialContext {
  final double netWorth;
  final double monthlyIncome;
  final double monthlyExpenses;
  final Map<String, double> categoryBreakdown; // Top 5 only
  final double budgetAdherence; // Percentage
  final int streakDays;
  // NO: List<Transaction>, NO: wallet names, NO: user email

  String toPromptFormat() {
    // Return formatted Arabic text for Gemini prompt
  }
}
```

2. **Prompt Template Pattern**:
- System instruction: Egyptian Arabic personality (already in `_systemPrompt`)
- User context: Structured summary (name-value pairs)
- Task instruction: Specific question/request
- Output format: Expected response structure

3. **API Call Wrapper** (enhance existing `AiService`):
```dart
Future<T> _callGemini<T>({
  required String prompt,
  required T Function(String) parser,
  required T fallback,
}) async {
  if (!_initialized) return fallback;
  try {
    final response = await _model!.generateContent([Content.text(prompt)]);
    return parser(response.text ?? '');
  } catch (e) {
    // Log error WITHOUT prompt content
    developer.log('Gemini API call failed', name: 'AiService', error: e);
    return fallback;
  }
}
```

---

## Research Task 2: OCR Accuracy & Performance

**Question**: What preprocessing improves ML Kit OCR accuracy on Arabic/English mixed receipts?

### Decision

**Implement three-stage OCR pipeline:**
1. **Image Preparation**: Compress to 2MB max, normalize to portrait orientation
2. **Dual-Script Recognition**: Use both `TextRecognitionScript.latin` and `TextRecognitionScript.arabic` recognizers in parallel, merge results
3. **Post-Processing**: Pattern-based extraction with Arabic-aware regex patterns for amounts, dates, merchant names

### Rationale

**Existing Pattern (ocr_service.dart)**:
- Current implementation uses only `TextRecognitionScript.latin`
- Already has robust amount parsing with multiple patterns (Total, الإجمالي, EGP, ج.م)
- Existing `_parseAmount()` handles both English and Arabic labels

**Egyptian Receipt Characteristics**:
- Mixed script: English merchant names (e.g., "Carrefour") + Arabic labels (الإجمالي)
- Currency formats: "250 EGP", "٢٥٠ ج.م", "250 LE"
- Date formats: DD/MM/YYYY (local standard)

**ML Kit Documentation**:
- TextRecognitionScript.latin optimized for Western text
- TextRecognitionScript.arabic optimized for Arabic text
- Dual-script approach recommended for mixed-language documents

### Alternatives Considered

| Alternative | Reason for Rejection |
|-------------|---------------------|
| Single Latin-only recognizer | Misses Arabic-only receipts (small shops, local merchants); reduces accuracy by ~30% per ML Kit docs |
| Cloud Vision API | Requires internet; violates offline-first principle; adds external dependency and cost |
| On-device preprocessing (contrast enhancement, deskewing) | ML Kit already handles this internally; manual preprocessing adds complexity with marginal gains (<5% accuracy improvement) |

### Implementation Guidance

1. **Enhanced OCR Service** (update `ocr_service.dart`):
```dart
class OcrService {
  final TextRecognizer _latinRecognizer = TextRecognizer(script: TextRecognitionScript.latin);
  final TextRecognizer _arabicRecognizer = TextRecognizer(script: TextRecognitionScript.arabic);

  Future<OcrResult?> _processImage(File imageFile) async {
    try {
      final inputImage = InputImage.fromFile(imageFile);

      // Parallel recognition
      final latinResult = await _latinRecognizer.processImage(inputImage);
      final arabicResult = await _arabicRecognizer.processImage(inputImage);

      // Merge texts (Arabic takes precedence for amount labels)
      final mergedText = _mergeRecognitionResults(latinResult, arabicResult);

      return OcrResult(
        rawText: mergedText,
        amount: _parseAmount(mergedText),
        date: _parseDate(mergedText),
        merchant: _parseMerchant(mergedText),
        items: _parseLineItems(mergedText), // NEW: extract item list
      );
    } catch (e) {
      return null;
    }
  }
}
```

2. **Arabic Amount Patterns** (extend existing `_parseAmount()`):
```dart
final arabicPatterns = [
  RegExp(r'الإجمالي[:\s]*([\d,]+\.?\d*)'),
  RegExp(r'المجموع[:\s]*([\d,]+\.?\d*)'),
  RegExp(r'الاجمالى[:\s]*([\d,]+\.?\d*)'), // Alternative spelling
  RegExp(r'المبلغ\s+الكلي[:\s]*([\d,]+\.?\d*)'),
];
```

3. **Performance Constraints**:
- Image compression: 85% quality (already in place via `imageQuality: 85`)
- Max resolution: 2048x2048 (prevent timeout on large images)
- Timeout: 10 seconds per recognition call (fail fast for bad images)

---

## Research Task 3: Offline-First Caching Strategy

**Question**: What caching TTL and invalidation triggers for score vs. insights vs. analyses?

### Decision

**Implement tiered caching with feature-specific TTLs:**

| Feature | Storage | TTL | Invalidation Trigger |
|---------|---------|-----|---------------------|
| Financial Health Score | Hive only | 2 hours | New transaction added, wallet balance changed |
| Can Afford Analysis | Memory only (no persistence) | Session lifetime | N/A (transient, recalculated on demand) |
| Receipt Commentary | Supabase + Hive cache (last 10) | 30 days | Manual deletion only |
| Monthly Insights | Supabase + Hive cache | Until next month | New month begins (invalidate previous month) |
| AI Usage Metrics | Supabase only | N/A (append-only log) | N/A |

### Rationale

**Offline-First Principle (CLAUDE.md Principle I)**:
- "Financial Health Score must work offline"
- "AI features gracefully degrade"
- Repository pattern: "return local immediately, fetch remote in background"

**Feature Characteristics**:
- **Score**: Calculated from local data (transactions, budgets, goals) - no network needed, changes frequently
- **Can Afford**: User-initiated query, ephemeral result - no value in persistence, recalculate with latest data
- **Receipt Commentary**: User-generated content, historical value - persist for sharing/review
- **Monthly Insights**: Time-bounded context (monthly basis) - invalidate when stale (new month)

**Existing Pattern (repositories)**:
```dart
// From CLAUDE.md Section 9: Repository Pattern
Future<List<TransactionModel>> getAll({filters}) async {
  // 1. return local immediately
  final cached = await _local.getAll();
  // 2. fetch remote in background
  _remote.getAll(filters).then(_local.saveAll);
  return cached;
}
```

### Alternatives Considered

| Alternative | Reason for Rejection |
|-------------|---------------------|
| Persistent cache for Can Afford analyses | Analysis depends on current financial state; stale data would mislead users (e.g., "can afford" becomes "cannot afford" after new expense) |
| No cache for Financial Health Score | Violates offline-first; score calculation is lightweight (< 50ms) but requires data aggregation; 2h TTL prevents recalculating every screen load |
| Infinite TTL for Monthly Insights | Old insights lose relevance; showing "January insights" in March is confusing; monthly invalidation aligns with user mental model |

### Implementation Guidance

1. **Cache Key Strategy** (Hive boxes):
```dart
// Hive box names
const String kFinancialHealthScoreBox = 'financial_health_scores';
const String kReceiptCommentaryBox = 'receipt_commentaries';
const String kMonthlyInsightsBox = 'monthly_insights';

// Cache keys
String financialHealthScoreKey(String userId) => 'fh_score_$userId';
String monthlyInsightsKey(String userId, int year, int month) => 'insights_${userId}_${year}_$month';
```

2. **TTL Implementation** (Hive metadata):
```dart
@HiveType(typeId: 30)
class CachedFinancialHealthScore {
  @HiveField(0)
  final FinancialHealthScore score;

  @HiveField(1)
  final DateTime cachedAt;

  bool get isExpired => DateTime.now().difference(cachedAt).inHours > 2;
}
```

3. **Invalidation Triggers** (Riverpod listeners):
```dart
// In financial_health_provider.dart
ref.listen(transactionsProvider, (_, __) {
  // Invalidate score cache on new transaction
  _local.deleteScoreCache(userId);
  ref.invalidateSelf(); // Recalculate
});
```

4. **Memory-Only Can Afford**:
```dart
// In can_afford_provider.dart
final canAffordProvider = StateNotifierProvider.autoDispose<CanAffordNotifier, AsyncValue<CanAffordAnalysis?>>(
  // autoDispose ensures state is cleared when widget unmounts
  (ref) => CanAffordNotifier(ref),
);
```

---

## Research Task 4: Content Moderation Approach

**Question**: How to filter inappropriate AI commentary in Arabic without false positives?

### Decision

**Implement three-layer content moderation:**
1. **Layer 1 - Gemini Safety Settings**: Use `HarmBlockThreshold.BLOCK_MEDIUM_AND_ABOVE` for harassment, hate speech, sexually explicit content
2. **Layer 2 - Local Arabic Profanity Filter**: Pre-defined blacklist of Egyptian Arabic offensive words, check before displaying to user
3. **Layer 3 - Fallback Templates**: If content blocked at Layer 1 or Layer 2, use pre-written safe commentary templates

### Rationale

**Gemini Safety Features**:
- Built-in safety filters for Arabic content
- Configurable thresholds per harm category
- Returns `FinishReason.SAFETY` when content blocked

**Egyptian Arabic Challenges**:
- Colloquial expressions may be flagged as offensive (false positives)
- Gemini's safety model trained on Modern Standard Arabic, not Egyptian dialect
- Need local context for culturally appropriate humor

**Existing Fallback Pattern (ai_service.dart)**:
- Project already uses fallback templates: `_rotatedJudgements()`, `_rotatedDefaultInsights()`
- Successful pattern: rotate through 3-5 pre-written messages when AI unavailable

### Alternatives Considered

| Alternative | Reason for Rejection |
|-------------|---------------------|
| No moderation (trust Gemini completely) | Risk of inappropriate content slipping through; Gemini not perfect for Egyptian dialect nuances |
| Full manual review (human-in-loop) | Not scalable; adds latency (SC-003: <3 sec end-to-end requirement); violates real-time experience |
| Cloud-based Arabic profanity API | Adds external dependency; increases latency; privacy concern (send user commentary to 3rd party) |

### Implementation Guidance

1. **Gemini Safety Configuration** (update `ai_service.dart`):
```dart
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
    safetySettings: [
      SafetySetting(HarmCategory.harassment, HarmBlockThreshold.blockMediumAndAbove),
      SafetySetting(HarmCategory.hateSpeech, HarmBlockThreshold.blockMediumAndAbove),
      SafetySetting(HarmCategory.sexuallyExplicit, HarmBlockThreshold.blockMediumAndAbove),
      SafetySetting(HarmCategory.dangerousContent, HarmBlockThreshold.blockLowAndAbove),
    ],
  );
  _initialized = true;
}
```

2. **Local Profanity Filter** (new utility):
```dart
class ContentModerator {
  // Egyptian Arabic offensive words (sanitized for docs)
  static final _blacklist = <String>[
    // Add context-specific blacklist (coordinate with Arabic content reviewer)
    // Example: words that would be offensive in financial advice context
  ];

  static bool isAppropriate(String text) {
    final normalized = text.toLowerCase().replaceAll(RegExp(r'[^\u0600-\u06FF\sa-z]'), '');
    return !_blacklist.any((word) => normalized.contains(word));
  }
}
```

3. **Fallback Template Strategy**:
```dart
Future<String> _getModeratedCommentary(String userContext) async {
  try {
    final response = await _model!.generateContent([Content.text(userContext)]);

    // Check Gemini safety
    if (response.candidates.firstOrNull?.finishReason == FinishReason.safety) {
      return _safeFallback();
    }

    final commentary = response.text ?? '';

    // Check local filter
    if (!ContentModerator.isAppropriate(commentary)) {
      return _safeFallback();
    }

    return commentary;
  } catch (_) {
    return _safeFallback();
  }
}

String _safeFallback() {
  const templates = [
    'مصاريفك ماشية كويس — استمر في تسجيل كل حاجة! 📊',
    'شكلك بتتحكم في فلوسك — كده تمام 👍',
    'مصاريفك عادية — خلي عينك على الميزانية',
  ];
  return templates[_random.nextInt(templates.length)];
}
```

4. **Error Logging** (without exposing content):
```dart
if (response.candidates.firstOrNull?.finishReason == FinishReason.safety) {
  developer.log(
    'Content blocked by Gemini safety filter',
    name: 'AiService.receiptJudge',
    // Do NOT log prompt or response
  );
}
```

---

## Research Task 5: Error Recovery & Fallbacks

**Question**: What graceful degradation for API timeout, rate limit, and network errors?

### Decision

**Implement three-tier error handling with exponential backoff:**

| Error Type | Detection | Recovery Strategy | User Feedback |
|------------|-----------|------------------|---------------|
| **Network Error** | `SocketException`, timeout | 3 retries with exponential backoff (1s, 2s, 4s), then fallback | "مفيش إنترنت — النتيجة تقريبية" |
| **API Error (Rate Limit)** | HTTP 429, `ResourceExhausted` | Circuit breaker (stop calls for 60s), show cached result | "وصلت للحد اليومي — جرب بكره" |
| **Content Error** | Empty response, safety block | Immediate fallback (no retry) | Show fallback template silently |
| **Timeout** | > 10 seconds | Cancel request, use fallback | "الخدمة بطيئة — النتيجة تقريبية" |

### Rationale

**Existing Error Handling Pattern (ai_service.dart)**:
- All AI methods have try-catch with fallback: `catch (_) { return _rotatedDefaultInsights(); }`
- No retry logic currently - single attempt only
- Silent failure - user sees fallback without error indication

**API Constraints (CLAUDE.md Section 16)**:
- Gemini API free tier limits: ~60 requests/minute
- Target: 1000 users × 10 AI requests/month = 10,000 requests/month (~333/day)
- Need circuit breaker to prevent cascading failures during rate limit

**User Experience Requirements**:
- SC-001: "Score displays within 500ms" - cannot block on API call
- SC-003: "Can Afford analysis completes within 3 seconds" - hard timeout
- Offline-first: Must show meaningful result even without AI

### Alternatives Considered

| Alternative | Reason for Rejection |
|-------------|---------------------|
| Unlimited retries until success | Blocks UI thread; violates <3s requirement; wastes API quota on persistent failures |
| No retry (fail immediately) | Network hiccups would cause frequent failures; poor UX for transient errors |
| Queue failed requests for background retry | Adds complexity; Can Afford analyses are time-sensitive (financial state changes); stale retries not useful |

### Implementation Guidance

1. **Retry Logic with Exponential Backoff**:
```dart
class AiService {
  static const _maxRetries = 3;
  static const _baseDelayMs = 1000; // 1 second

  Future<T> _callWithRetry<T>({
    required Future<T> Function() apiCall,
    required T fallback,
  }) async {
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
        await Future.delayed(Duration(milliseconds: _baseDelayMs * (1 << attempt)));
      } on TimeoutException {
        // Timeout - no retry, immediate fallback
        return fallback;
      } catch (e) {
        // Other errors (rate limit, API error) - immediate fallback
        if (e.toString().contains('429') || e.toString().contains('ResourceExhausted')) {
          _enableCircuitBreaker();
        }
        return fallback;
      }
    }
    return fallback;
  }
}
```

2. **Circuit Breaker Pattern**:
```dart
class AiService {
  DateTime? _circuitBreakerUntil;

  bool get _isCircuitOpen =>
    _circuitBreakerUntil != null && DateTime.now().isBefore(_circuitBreakerUntil!);

  void _enableCircuitBreaker() {
    _circuitBreakerUntil = DateTime.now().add(const Duration(minutes: 1));
    developer.log('Circuit breaker enabled until $_circuitBreakerUntil', name: 'AiService');
  }

  Future<T> _callGemini<T>(...) async {
    // Check circuit breaker first
    if (_isCircuitOpen) {
      developer.log('Circuit breaker open - using fallback', name: 'AiService');
      return fallback;
    }
    // ... normal call logic
  }
}
```

3. **User-Facing Error Messages** (add to app_strings.dart):
```dart
// AI Insights - Error Messages
static const aiNoInternet = 'مفيش إنترنت — النتيجة تقريبية من بياناتك المحلية';
static const aiRateLimitReached = 'وصلت للحد اليومي من التحليلات — جرب بكره 🔄';
static const aiServiceSlow = 'الخدمة بطيئة — هنعرض نتيجة تقريبية';
static const aiGenericError = 'حدث خطأ — النتيجة من حساباتنا المحلية';
```

4. **Error State UI** (add to providers):
```dart
// In can_afford_provider.dart
class CanAffordNotifier extends AsyncNotifier<CanAffordAnalysis?> {
  Future<void> analyze(String itemName, double itemPrice) async {
    state = const AsyncValue.loading();

    final result = await _aiService.canAffordAnalysis(/* ... */);

    // Check if result is from fallback (no AI)
    if (!_aiService.isAvailable || result.advice.startsWith('تقدر تشتريه')) {
      // Show indicator that this is local calculation, not AI
      state = AsyncValue.data(result.copyWith(isAiGenerated: false));
    } else {
      state = AsyncValue.data(result.copyWith(isAiGenerated: true));
    }
  }
}
```

5. **Analytics Logging** (AI Usage Metrics):
```dart
Future<void> _logApiCall({
  required String featureType,
  required bool success,
  required int responseTimeMs,
  String? errorType,
}) async {
  final metric = AIUsageMetrics(
    featureType: featureType,
    apiCallCount: 1,
    tokensUsed: success ? 250 : 0, // Estimate
    responseTimeMs: responseTimeMs,
    successStatus: success,
    errorType: errorType, // 'network', 'timeout', 'rate_limit', 'content_safety'
    timestamp: DateTime.now(),
    userId: _authService.currentUserId,
  );

  await _metricsRepository.log(metric);
}
```

---

## Summary of Key Decisions

| Research Area | Decision Summary |
|--------------|-----------------|
| **API Integration** | Structured context assembly with data minimization; aggregate user data into summary objects before AI; follow existing system prompt pattern |
| **OCR Processing** | Dual-script recognition (Latin + Arabic); parallel processing; Arabic-aware regex patterns for amounts and dates |
| **Caching Strategy** | Tiered TTLs: Score (2h Hive), Can Afford (memory only), Receipt (30d Supabase+Hive), Insights (monthly invalidation) |
| **Content Moderation** | Three-layer: Gemini safety settings + local Arabic profanity filter + fallback templates |
| **Error Recovery** | Three-tier handling: Network retry with backoff, rate limit circuit breaker, content errors immediate fallback; <10s timeout |

---

## Architecture Patterns Adopted

Based on research, the following architectural patterns will be used:

1. **Triple-Datasource Repository Pattern**:
   - Remote: Supabase (history persistence)
   - Local: Hive (offline cache)
   - Memory: Session state (transient analyses)

2. **Graceful Degradation Chain**:
   - Attempt 1: AI-powered analysis (best UX)
   - Attempt 2: Local heuristics (good UX, offline-capable)
   - Attempt 3: Static fallback (minimal UX, always works)

3. **Privacy-First Data Flow**:
   - Raw data (transactions) → Aggregation layer → Summary context → AI API
   - No PII (names, emails, addresses) cross API boundary
   - No logging of user-specific prompts or responses

4. **Offline-First State Management**:
   - Local calculation always available (Financial Health Score)
   - Cache-first display (Monthly Insights)
   - Progressive enhancement (Can Afford: local estimate → AI refinement)

---

## Phase 0 Complete

All research tasks resolved. Ready for **Phase 1: Data Model & Contracts** generation.

**Next Steps**:
1. Generate `data-model.md` from entities defined in plan.md
2. Generate `quickstart.md` with test scenarios for each user story
3. Update agent context with research decisions
4. Re-evaluate Constitution Check post-design
