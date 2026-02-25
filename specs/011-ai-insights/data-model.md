# Data Model: AI Financial Insights & Advisory

**Feature**: 011-ai-insights | **Date**: 2026-02-25 | **Phase**: 1 (Data Model)

This document defines all entities, their fields, relationships, validation rules, and state transitions for the AI Financial Insights feature.

---

## Overview

The AI Insights feature introduces **5 new entities** to support AI-powered financial analysis:

1. **FinancialHealthScore** - User's overall financial wellness rating
2. **CanAffordAnalysis** - AI-generated affordability assessment for specific purchases
3. **ReceiptCommentary** - AI-generated commentary on uploaded receipts
4. **MonthlyInsight** - AI-generated personalized financial observations
5. **AIUsageMetrics** - Tracking for API call monitoring and billing

These entities follow the project's Freezed pattern for immutability and JSON serialization.

---

## Entity 1: FinancialHealthScore

### Purpose
Represents a user's overall financial wellness rating (0-100) calculated from sub-metrics: budget adherence, savings rate, streak score, and goal progress.

### Storage Strategy
- **Local (Hive)**: Primary storage with 2-hour TTL cache
- **Remote (Supabase)**: NOT persisted (recalculated on demand from existing data)

### Fields

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| `score` | `int` | Yes | Overall financial health score (0-100) |
| `budgetAdherence` | `double` | Yes | Budget adherence sub-score (0-30 points) |
| `savingsRate` | `double` | Yes | Savings rate sub-score (0-30 points) |
| `streakScore` | `double` | Yes | Logging streak sub-score (0-20 points) |
| `goalProgress` | `double` | Yes | Savings goal progress sub-score (0-20 points) |
| `ratingLabel` | `String` | Yes | Arabic rating label: "ضعيف", "متوسط", "جيد", "ممتاز" |
| `lastCalculatedAt` | `DateTime` | Yes | Timestamp of calculation |
| `userId` | `String` | Yes | User ID (for Hive storage key) |

### Calculation Logic

```dart
// Budget Adherence (0-30): % of categories within budget
final budgetAdherence = (categoriesWithinBudget / totalCategories) * 30;

// Savings Rate (0-30): (income - expenses) / income
final savingsRate = ((monthlyIncome - monthlyExpenses) / monthlyIncome) * 30;

// Streak Score (0-20): days logged / 30 days
final streakScore = min(streakDays / 30.0, 1.0) * 20;

// Goal Progress (0-20): avg % of goals achieved
final goalProgress = (totalGoalProgress / goalCount) * 20;

// Total Score (0-100)
final score = (budgetAdherence + savingsRate + streakScore + goalProgress).round();

// Rating Label
final ratingLabel = score >= 80 ? 'ممتاز' :
                    score >= 60 ? 'جيد' :
                    score >= 40 ? 'متوسط' : 'ضعيف';
```

### Validation Rules

```dart
class FinancialHealthScore with _$FinancialHealthScore {
  const factory FinancialHealthScore({
    required int score, // 0 ≤ score ≤ 100
    required double budgetAdherence, // 0 ≤ value ≤ 30
    required double savingsRate, // 0 ≤ value ≤ 30
    required double streakScore, // 0 ≤ value ≤ 20
    required double goalProgress, // 0 ≤ value ≤ 20
    required String ratingLabel, // One of: "ضعيف", "متوسط", "جيد", "ممتاز"
    required DateTime lastCalculatedAt, // Cannot be future date
    required String userId,
  }) = _FinancialHealthScore;

  // Validation
  factory FinancialHealthScore.create({...}) {
    assert(score >= 0 && score <= 100, 'Score must be 0-100');
    assert(budgetAdherence >= 0 && budgetAdherence <= 30, 'Budget adherence must be 0-30');
    assert(savingsRate >= 0 && savingsRate <= 30, 'Savings rate must be 0-30');
    assert(streakScore >= 0 && streakScore <= 20, 'Streak score must be 0-20');
    assert(goalProgress >= 0 && goalProgress <= 20, 'Goal progress must be 0-20');
    assert(['ضعيف', 'متوسط', 'جيد', 'ممتاز'].contains(ratingLabel), 'Invalid rating label');
    assert(!lastCalculatedAt.isAfter(DateTime.now()), 'lastCalculatedAt cannot be future date');
    // ... return FinancialHealthScore(...)
  }
}
```

### State Transitions

No state transitions - immutable snapshot recalculated on demand.

### Relationships

- **Reads from** (existing entities):
  - `transactions` table → calculate savings rate
  - `categories` table → calculate budget adherence
  - `profiles` table → get streak_days
  - `savings_goals` table → calculate goal progress

### Hive Adapter

```dart
@HiveType(typeId: 30)
class HiveFinancialHealthScore extends HiveObject {
  @HiveField(0)
  final int score;

  @HiveField(1)
  final double budgetAdherence;

  @HiveField(2)
  final double savingsRate;

  @HiveField(3)
  final double streakScore;

  @HiveField(4)
  final double goalProgress;

  @HiveField(5)
  final String ratingLabel;

  @HiveField(6)
  final DateTime lastCalculatedAt;

  @HiveField(7)
  final String userId;

  // Conversion methods
  FinancialHealthScore toModel() => FinancialHealthScore(...);
  static HiveFinancialHealthScore fromModel(FinancialHealthScore model) => ...;
}
```

---

## Entity 2: CanAffordAnalysis

### Purpose
Represents an AI-generated affordability assessment for a specific purchase, including verdict, score, detailed explanation, and savings timeline.

### Storage Strategy
- **Local (Memory)**: Session lifetime only (no persistence)
- **Remote (Supabase)**: NOT persisted (transient query result)

### Fields

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| `itemName` | `String` | Yes | Name of item user wants to purchase |
| `itemPrice` | `double` | Yes | Price of item in EGP |
| `affordabilityScore` | `int` | Yes | Affordability rating (0-100, where 100 = easily affordable) |
| `verdict` | `String` | Yes | Arabic verdict: "قدر تشتريه دلوقتي", "مش قادر دلوقتي", "ممكن بس خطر" |
| `detailedExplanation` | `String` | Yes | AI-generated Arabic explanation (2-4 sentences) |
| `weeksToSave` | `int?` | No | Weeks needed to save for item (null if can afford now) |
| `generatedAt` | `DateTime` | Yes | Timestamp of analysis |
| `userId` | `String` | Yes | User ID for analytics |
| `isAiGenerated` | `bool` | Yes | True if from Gemini API, false if local fallback |

### Calculation Logic

```dart
// Affordability Score (0-100)
final score = ((netWorth / itemPrice.clamp(1, double.infinity)) * 100).clamp(0, 100).toInt();

// Weeks to Save (if cannot afford immediately)
final monthlySavings = monthlyIncome - monthlyExpenses;
final weeksToSave = monthlySavings > 0 ? (itemPrice / (monthlySavings / 4)).ceil() : null;

// Verdict (rule-based, AI refines explanation)
final verdict = netWorth >= itemPrice ? 'قدر تشتريه دلوقتي' :
                weeksToSave != null && weeksToSave <= 12 ? 'ممكن بس خطر' :
                'مش قادر دلوقتي';
```

### Validation Rules

```dart
class CanAffordAnalysis with _$CanAffordAnalysis {
  const factory CanAffordAnalysis({
    required String itemName, // 1-100 characters
    required double itemPrice, // > 0, max 10,000,000 EGP
    required int affordabilityScore, // 0 ≤ score ≤ 100
    required String verdict, // One of: "قدر تشتريه دلوقتي", "مش قادر دلوقتي", "ممكن بس خطر"
    required String detailedExplanation, // 10-500 characters
    int? weeksToSave, // ≥ 0 if present
    required DateTime generatedAt,
    required String userId,
    required bool isAiGenerated,
  }) = _CanAffordAnalysis;

  factory CanAffordAnalysis.create({...}) {
    assert(itemName.trim().isNotEmpty && itemName.length <= 100, 'Item name must be 1-100 characters');
    assert(itemPrice > 0 && itemPrice <= 10000000, 'Item price must be > 0 and ≤ 10M EGP');
    assert(affordabilityScore >= 0 && affordabilityScore <= 100, 'Score must be 0-100');
    assert(['قدر تشتريه دلوقتي', 'مش قادر دلوقتي', 'ممكن بس خطر'].contains(verdict), 'Invalid verdict');
    assert(detailedExplanation.length >= 10 && detailedExplanation.length <= 500, 'Explanation must be 10-500 characters');
    if (weeksToSave != null) {
      assert(weeksToSave >= 0, 'weeksToSave must be ≥ 0');
    }
    // ... return CanAffordAnalysis(...)
  }
}
```

### State Transitions

No state transitions - immutable single-use analysis result.

### Relationships

- **Contextual data** (not foreign keys):
  - User's current `netWorth` (from `v_net_worth` view)
  - User's `monthlyIncome` and `monthlyExpenses` (from `profiles` and `v_monthly_summary`)

---

## Entity 3: ReceiptCommentary

### Purpose
Represents AI-generated humorous judgment on an uploaded receipt, including OCR-extracted data and AI-generated Arabic commentary.

### Storage Strategy
- **Local (Hive)**: Last 10 receipts cached
- **Remote (Supabase)**: Full history persisted in `receipt_commentaries` table

### Fields

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| `id` | `String` | Yes | UUID |
| `receiptImageUrl` | `String` | Yes | Supabase storage URL or local file path |
| `ocrExtractedData` | `OcrExtractedData` | Yes | Nested object with items, prices, total, merchant |
| `aiCommentary` | `String` | Yes | AI-generated Arabic commentary (10-500 characters) |
| `emojiUsed` | `String?` | No | Optional emoji accompanying commentary |
| `ratingBadge` | `String?` | No | Optional badge: "Justified", "Questionable", "Wasteful" |
| `generatedAt` | `DateTime` | Yes | Timestamp of commentary generation |
| `userId` | `String` | Yes | User ID (RLS enforcement) |
| `isDeleted` | `bool` | Yes | Soft delete flag |
| `deletedAt` | `DateTime?` | No | Soft delete timestamp |

### Nested Object: OcrExtractedData

```dart
class OcrExtractedData with _$OcrExtractedData {
  const factory OcrExtractedData({
    required String rawText, // Full OCR text
    List<ReceiptItem>? items, // Extracted line items
    required double? totalAmount, // Total amount (may be null if OCR failed)
    String? merchant, // Merchant name
    DateTime? receiptDate, // Date from receipt (may differ from generatedAt)
  }) = _OcrExtractedData;
}

class ReceiptItem with _$ReceiptItem {
  const factory ReceiptItem({
    required String name,
    required double price,
    int? quantity,
  }) = _ReceiptItem;
}
```

### Validation Rules

```dart
class ReceiptCommentary with _$ReceiptCommentary {
  const factory ReceiptCommentary({
    required String id,
    required String receiptImageUrl, // Valid URL or file path
    required OcrExtractedData ocrExtractedData,
    required String aiCommentary, // 10-500 characters
    String? emojiUsed, // If present, must be valid emoji
    String? ratingBadge, // If present, one of: "Justified", "Questionable", "Wasteful"
    required DateTime generatedAt,
    required String userId,
    @Default(false) bool isDeleted,
    DateTime? deletedAt,
  }) = _ReceiptCommentary;

  factory ReceiptCommentary.create({...}) {
    assert(id.isNotEmpty, 'ID cannot be empty');
    assert(receiptImageUrl.startsWith('http') || receiptImageUrl.startsWith('file:'), 'Invalid receipt image URL');
    assert(aiCommentary.length >= 10 && aiCommentary.length <= 500, 'Commentary must be 10-500 characters');
    if (ratingBadge != null) {
      assert(['Justified', 'Questionable', 'Wasteful'].contains(ratingBadge), 'Invalid rating badge');
    }
    // ... return ReceiptCommentary(...)
  }
}
```

### State Transitions

```
Processing → Complete / Failed

- Processing: OCR in progress (shown in UI with loading shimmer)
- Complete: Commentary generated successfully (display card)
- Failed: OCR or AI generation error (show error state with retry button)
```

### Relationships

- **Future enhancement** (not v1): May link to `transactions` table if user creates expense from receipt

### Supabase Schema

```sql
CREATE TABLE receipt_commentaries (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id),
  receipt_image_url TEXT NOT NULL,
  ocr_extracted_data JSONB NOT NULL, -- Stores OcrExtractedData as JSON
  ai_commentary TEXT NOT NULL CHECK (char_length(ai_commentary) >= 10 AND char_length(ai_commentary) <= 500),
  emoji_used TEXT,
  rating_badge TEXT CHECK (rating_badge IN ('Justified', 'Questionable', 'Wasteful')),
  generated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  is_deleted BOOLEAN NOT NULL DEFAULT false,
  deleted_at TIMESTAMPTZ,
  created_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- RLS Policies
ALTER TABLE receipt_commentaries ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view own receipts"
  ON receipt_commentaries FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own receipts"
  ON receipt_commentaries FOR INSERT
  WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update own receipts"
  ON receipt_commentaries FOR UPDATE
  USING (auth.uid() = user_id);

-- Indexes
CREATE INDEX idx_receipt_commentaries_user_id ON receipt_commentaries(user_id);
CREATE INDEX idx_receipt_commentaries_generated_at ON receipt_commentaries(generated_at DESC);
```

---

## Entity 4: MonthlyInsight

### Purpose
Represents an AI-generated personalized financial observation or recommendation based on monthly spending patterns.

### Storage Strategy
- **Local (Hive)**: Current month's insights cached
- **Remote (Supabase)**: Full history persisted in `monthly_insights` table

### Fields

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| `id` | `String` | Yes | UUID |
| `insightType` | `InsightType` | Yes | Enum: `savings_opportunity` or `positive_pattern` |
| `title` | `String` | Yes | Arabic title (10-100 characters) |
| `description` | `String` | Yes | Arabic description (20-500 characters) |
| `calculatedImpact` | `double` | Yes | Savings amount in EGP or improvement % |
| `icon` | `String` | Yes | Icon name (e.g., 'lightbulb', 'celebration') |
| `accentColor` | `String` | Yes | Hex color (#RRGGBB) |
| `generatedAt` | `DateTime` | Yes | Timestamp of insight generation |
| `userId` | `String` | Yes | User ID (RLS enforcement) |

### Enum: InsightType

```dart
enum InsightType {
  savings_opportunity, // Actionable suggestion to save money
  positive_pattern,    // Encouragement for good financial behavior
}

extension InsightTypeExtension on InsightType {
  String toJson() => name;

  static InsightType fromJson(String json) =>
    InsightType.values.firstWhere((e) => e.name == json);

  String toArabicLabel() {
    switch (this) {
      case InsightType.savings_opportunity:
        return 'فرصة توفير';
      case InsightType.positive_pattern:
        return 'سلوك إيجابي';
    }
  }

  Color get color {
    switch (this) {
      case InsightType.savings_opportunity:
        return AppColors.accent; // Amber
      case InsightType.positive_pattern:
        return AppColors.success; // Green
    }
  }
}
```

### Validation Rules

```dart
class MonthlyInsight with _$MonthlyInsight {
  const factory MonthlyInsight({
    required String id,
    required InsightType insightType,
    required String title, // 10-100 characters
    required String description, // 20-500 characters
    required double calculatedImpact, // ≥ 0
    required String icon, // Valid icon name
    required String accentColor, // Valid hex color
    required DateTime generatedAt,
    required String userId,
  }) = _MonthlyInsight;

  factory MonthlyInsight.create({...}) {
    assert(id.isNotEmpty, 'ID cannot be empty');
    assert(title.length >= 10 && title.length <= 100, 'Title must be 10-100 characters');
    assert(description.length >= 20 && description.length <= 500, 'Description must be 20-500 characters');
    assert(calculatedImpact >= 0, 'Calculated impact must be ≥ 0');
    assert(RegExp(r'^#[0-9A-Fa-f]{6}$').hasMatch(accentColor), 'Invalid hex color');
    // ... return MonthlyInsight(...)
  }
}
```

### State Transitions

```
Fresh → Stale

- Fresh: Generated within current month (show normally)
- Stale: Generated in previous month (show with "من الشهر اللي فات" indicator)
```

### Relationships

- **Generated from** (read-only access):
  - `transactions` table → analyze spending patterns
  - `categories` table → identify top spending categories
  - `v_monthly_summary` view → calculate month-over-month changes

### Supabase Schema

```sql
CREATE TYPE insight_type AS ENUM ('savings_opportunity', 'positive_pattern');

CREATE TABLE monthly_insights (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id),
  insight_type insight_type NOT NULL,
  title TEXT NOT NULL CHECK (char_length(title) >= 10 AND char_length(title) <= 100),
  description TEXT NOT NULL CHECK (char_length(description) >= 20 AND char_length(description) <= 500),
  calculated_impact DECIMAL(10,2) NOT NULL CHECK (calculated_impact >= 0),
  icon TEXT NOT NULL,
  accent_color TEXT NOT NULL CHECK (accent_color ~ '^#[0-9A-Fa-f]{6}$'),
  generated_at TIMESTAMPTZ NOT NULL DEFAULT now(),
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- RLS Policies
ALTER TABLE monthly_insights ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view own insights"
  ON monthly_insights FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own insights"
  ON monthly_insights FOR INSERT
  WITH CHECK (auth.uid() = user_id);

-- Indexes
CREATE INDEX idx_monthly_insights_user_id ON monthly_insights(user_id);
CREATE INDEX idx_monthly_insights_generated_at ON monthly_insights(generated_at DESC);
CREATE INDEX idx_monthly_insights_type ON monthly_insights(user_id, insight_type);
```

---

## Entity 5: AIUsageMetrics

### Purpose
Tracks API call usage for monitoring, billing, and analytics. Helps detect rate limiting issues and optimize API costs.

### Storage Strategy
- **Local (Memory)**: Not cached locally
- **Remote (Supabase)**: Append-only log in `ai_usage_metrics` table

### Fields

| Field | Type | Required | Description |
|-------|------|----------|-------------|
| `id` | `String` | Yes | UUID |
| `featureType` | `FeatureType` | Yes | Enum: `can_afford`, `receipt_judge`, `monthly_insights` |
| `apiCallCount` | `int` | Yes | Number of API calls made (≥ 1) |
| `tokensUsed` | `int` | Yes | Estimated tokens consumed (≥ 0) |
| `responseTimeMs` | `int` | Yes | API response time in milliseconds (≥ 0, < 10000) |
| `successStatus` | `bool` | Yes | True if API call succeeded, false if error |
| `errorType` | `String?` | No | Error category: 'network', 'timeout', 'rate_limit', 'content_safety', null if success |
| `timestamp` | `DateTime` | Yes | Timestamp of API call |
| `userId` | `String` | Yes | User ID (RLS enforcement) |

### Enum: FeatureType

```dart
enum FeatureType {
  can_afford,
  receipt_judge,
  monthly_insights,
}

extension FeatureTypeExtension on FeatureType {
  String toJson() => name;

  static FeatureType fromJson(String json) =>
    FeatureType.values.firstWhere((e) => e.name == json);

  String toArabicLabel() {
    switch (this) {
      case FeatureType.can_afford:
        return 'تحليل القدرة الشرائية';
      case FeatureType.receipt_judge:
        return 'الحكم على الفاتورة';
      case FeatureType.monthly_insights:
        return 'رؤى شهرية';
    }
  }
}
```

### Validation Rules

```dart
class AIUsageMetrics with _$AIUsageMetrics {
  const factory AIUsageMetrics({
    required String id,
    required FeatureType featureType,
    required int apiCallCount, // ≥ 1
    required int tokensUsed, // ≥ 0
    required int responseTimeMs, // ≥ 0, < 10000
    required bool successStatus,
    String? errorType, // If present, one of: 'network', 'timeout', 'rate_limit', 'content_safety'
    required DateTime timestamp,
    required String userId,
  }) = _AIUsageMetrics;

  factory AIUsageMetrics.create({...}) {
    assert(id.isNotEmpty, 'ID cannot be empty');
    assert(apiCallCount >= 1, 'API call count must be ≥ 1');
    assert(tokensUsed >= 0, 'Tokens used must be ≥ 0');
    assert(responseTimeMs >= 0 && responseTimeMs < 10000, 'Response time must be ≥ 0 and < 10s');
    if (errorType != null) {
      assert(['network', 'timeout', 'rate_limit', 'content_safety'].contains(errorType), 'Invalid error type');
      assert(!successStatus, 'errorType must be null if successStatus is true');
    }
    // ... return AIUsageMetrics(...)
  }
}
```

### State Transitions

No state transitions - append-only log (immutable after insert).

### Relationships

- **No foreign keys** - purely for analytics and monitoring

### Supabase Schema

```sql
CREATE TYPE feature_type AS ENUM ('can_afford', 'receipt_judge', 'monthly_insights');

CREATE TABLE ai_usage_metrics (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  user_id UUID NOT NULL REFERENCES auth.users(id),
  feature_type feature_type NOT NULL,
  api_call_count INT NOT NULL CHECK (api_call_count >= 1),
  tokens_used INT NOT NULL CHECK (tokens_used >= 0),
  response_time_ms INT NOT NULL CHECK (response_time_ms >= 0 AND response_time_ms < 10000),
  success_status BOOLEAN NOT NULL,
  error_type TEXT CHECK (error_type IN ('network', 'timeout', 'rate_limit', 'content_safety')),
  timestamp TIMESTAMPTZ NOT NULL DEFAULT now(),
  created_at TIMESTAMPTZ NOT NULL DEFAULT now()
);

-- RLS Policies
ALTER TABLE ai_usage_metrics ENABLE ROW LEVEL SECURITY;

CREATE POLICY "Users can view own metrics"
  ON ai_usage_metrics FOR SELECT
  USING (auth.uid() = user_id);

CREATE POLICY "Users can insert own metrics"
  ON ai_usage_metrics FOR INSERT
  WITH CHECK (auth.uid() = user_id);

-- Indexes
CREATE INDEX idx_ai_usage_user_id ON ai_usage_metrics(user_id);
CREATE INDEX idx_ai_usage_timestamp ON ai_usage_metrics(timestamp DESC);
CREATE INDEX idx_ai_usage_feature_type ON ai_usage_metrics(user_id, feature_type);
CREATE INDEX idx_ai_usage_success ON ai_usage_metrics(user_id, success_status);
```

---

## Summary: Entity Storage Matrix

| Entity | Local (Hive) | Remote (Supabase) | TTL / Invalidation |
|--------|-------------|-------------------|-------------------|
| **FinancialHealthScore** | ✅ Primary | ❌ Not stored | 2 hours / new transaction |
| **CanAffordAnalysis** | ❌ Memory only | ❌ Not stored | Session lifetime |
| **ReceiptCommentary** | ✅ Last 10 | ✅ Full history | 30 days / manual delete |
| **MonthlyInsight** | ✅ Current month | ✅ Full history | Monthly / new month |
| **AIUsageMetrics** | ❌ Not cached | ✅ Append-only | N/A |

---

## Relationships Diagram

```
┌─────────────────────────────────────────────────────────────┐
│ Existing Entities (Read-Only Access)                         │
├─────────────────────────────────────────────────────────────┤
│  transactions  →  Used by: FinancialHealthScore, MonthlyInsight
│  categories    →  Used by: FinancialHealthScore, MonthlyInsight
│  wallets       →  Used by: CanAffordAnalysis
│  profiles      →  Used by: FinancialHealthScore
│  savings_goals →  Used by: FinancialHealthScore
└─────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────┐
│ New Entities (No Cross-References in v1)                     │
├─────────────────────────────────────────────────────────────┤
│  FinancialHealthScore  →  Standalone (Hive cache only)       │
│  CanAffordAnalysis     →  Standalone (memory only)           │
│  ReceiptCommentary     →  Standalone (Supabase + Hive)       │
│  MonthlyInsight        →  Standalone (Supabase + Hive)       │
│  AIUsageMetrics        →  Standalone (Supabase only)         │
└─────────────────────────────────────────────────────────────┘

Future Enhancement (v2):
  ReceiptCommentary.transactionId → transactions.id (FK)
```

---

## Phase 1 Data Model Complete

All entities defined with:
- ✅ Complete field specifications
- ✅ Validation rules with assertions
- ✅ State transitions documented
- ✅ Storage strategies clarified
- ✅ Supabase schemas for persisted entities
- ✅ Hive adapters for cached entities
- ✅ Relationships mapped to existing entities

**Next**: Generate `quickstart.md` with test scenarios for each user story.
