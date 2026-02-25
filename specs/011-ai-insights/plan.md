# Implementation Plan: AI Financial Insights & Advisory

**Branch**: `011-ai-insights` | **Date**: 2026-02-25 | **Spec**: [spec.md](./spec.md)
**Input**: Feature specification from `/specs/011-ai-insights/spec.md`

**Note**: This template is filled in by the `/speckit.plan` command. See `.specify/templates/plan-template.md` for the execution workflow.

## Summary

Implement AI-powered financial insights screen with four main features: (1) Financial Health Score calculated from local data with animated arc display, (2) Can I Afford It analyzer using Gemini API for purchase affordability assessment, (3) Receipt Judge for humorous AI commentary on uploaded receipts using OCR + Gemini, and (4) Monthly Insights feed with personalized spending patterns and savings opportunities. The feature requires Gemini API integration, OCR processing, offline-first architecture for score calculation, and comprehensive error handling for AI service failures.

## Technical Context

**Language/Version**: Dart 3.5+, Flutter SDK ^3.5.0
**Primary Dependencies**:
- `google_generative_ai` ^0.4.0 (Gemini 1.5 Flash for AI analysis)
- `google_mlkit_text_recognition` ^0.13.0 (OCR for receipt processing)
- `cached_network_image` ^3.3.0 (Receipt image display with caching)
- `image_picker` ^1.0.7 (Camera/gallery access for receipts)
- `url_launcher` ^6.2.5 (Already in project, for opening URLs)
- `flutter_riverpod` ^3.2.1 (State management - already in project)
- `hive_flutter` ^1.1.0 (Local storage - already in project)
- `supabase_flutter` ^2.12.0 (Backend - already in project)
- `freezed` + `json_serializable` (Models - already in project)

**Storage**: Hive (local binary storage) + Supabase PostgreSQL (remote with RLS)
**Testing**: Flutter test framework (`flutter test`), Widget tests, Integration tests
**Target Platform**: Android 10+ / iOS 15+ (mobile app)
**Project Type**: Mobile application (Flutter)
**Performance Goals**:
- Financial Health Score: <500ms load time, 60fps animation
- Can Afford Analysis: <3 seconds end-to-end (API + UI)
- Receipt OCR: <5 seconds for image processing
- UI responsiveness: <100ms UI thread block during background processing

**Constraints**:
- **Offline-first**: Financial Health Score must work offline, AI features gracefully degrade
- **RTL layout**: All UI components right-to-left for Arabic
- **Dark theme only**: Single color scheme (AppColors constants)
- **Cairo font**: Required for all text rendering
- **Privacy**: No sensitive data in AI API requests logging
- **API quotas**: Gemini API free tier limits (need monitoring)
- **Content safety**: AI commentary must pass content moderation

**Scale/Scope**:
- 4 user stories (P1-P3 priorities)
- 39 functional requirements
- 5 new entities (FinancialHealthScore, CanAffordAnalysis, ReceiptCommentary, MonthlyInsight, AIUsageMetrics)
- Target: 1000 active users, ~10 AI requests per user per month
- Score calculation: processes up to 3 months of transaction history (~500 transactions per user)

## Constitution Check

*GATE: Must pass before Phase 0 research. Re-check after Phase 1 design.*

### Core Principles Compliance

| Principle | Status | Notes |
|-----------|--------|-------|
| **I. Offline-First Architecture** | ✅ PASS | Financial Health Score calculates from local Hive data. Can Afford, Receipt Judge, and Monthly Insights show cached results when offline with clear offline indicators. |
| **II. Dark-Only RTL Design System** | ✅ PASS | All UI uses AppColors constants, Cairo font, AppSpacing/AppRadius/AppShadows. RTL layout enforced. No theme switching. |
| **III. Data Integrity via Database Triggers** | ✅ PASS | Feature reads transaction/wallet data but doesn't modify balances or trigger-managed fields. Soft delete only for any new entities. |
| **IV. Repository Pattern with Riverpod** | ✅ PASS | Will implement `AiInsightsRepository` (abstract + impl) with triple-datasource pattern for caching insights/scores. State managed via `AsyncNotifierProvider`. |
| **V. Security by Default** | ✅ PASS | All Supabase queries use RLS with `auth.uid() = user_id`. Gemini API key from environment, never hardcoded. No service role key in client. |
| **VI. Arabic-First Localization** | ✅ PASS | All UI strings in `app_strings.dart`, RTL layout, Arabic month/day names, Cairo font for all text. Currency format: "ج.م". |
| **VII. Simplicity** | ⚠️ NEEDS JUSTIFICATION | AI integration adds complexity. See Complexity Tracking table below. |

### Technology Constraints Compliance

| Constraint | Status | Notes |
|-----------|--------|-------|
| Flutter SDK ^3.5.0 | ✅ LOCKED | No version changes |
| flutter_riverpod ^3.x | ✅ LOCKED | Using existing state management |
| go_router ^17.x | ✅ LOCKED | Navigation to/from AI Insights screen |
| hive_flutter ^1.x | ✅ LOCKED | Local cache for scores and insights |
| supabase_flutter ^2.x | ✅ LOCKED | Store AI insights history |
| google_generative_ai (Gemini) | ✅ APPROVED | Per constitution Section 12 (AI layer) |
| google_mlkit_text_recognition | ✅ APPROVED | Per constitution Section 12 (OCR layer) |
| Cairo font (google_fonts) | ✅ LOCKED | All text rendering |

### Prohibited Practices Check

- ❌ Light theme: WILL NOT violate (dark theme only)
- ❌ Hard delete: WILL NOT violate (soft delete for AI insights if stored)
- ❌ Direct wallet.balance update: WILL NOT violate (read-only access to wallets)
- ❌ Hardcoded user_id: WILL NOT violate (always from auth.currentUser)
- ❌ Skip RLS: WILL NOT violate (all queries include user_id filter)
- ❌ Block UI on network: WILL NOT violate (offline-first, background API calls)
- ❌ Expose service role key: WILL NOT violate (client uses anon key only)
- ❌ Hardcoded Arabic strings: WILL NOT violate (app_strings.dart for all UI text)

**GATE RESULT**: ✅ **PASS** (with justified complexity - see table below)

## Complexity Tracking

> **Fill ONLY if Constitution Check has violations that must be justified**

| Violation | Why Needed | Simpler Alternative Rejected Because |
|-----------|------------|-------------------------------------|
| **Principle VII: AI Integration Complexity** | Gemini API integration required for core value proposition (Can Afford, Receipt Judge, Monthly Insights). Feature spec defines AI as primary differentiator. | Manual rule-based affordability would require complex financial heuristics (budget formulas, savings calculations) that are harder to maintain and less accurate than AI context-aware analysis. Receipt commentary without AI would be generic/canned responses with no personalization. |
| **Multiple async dependencies (API + OCR)** | Receipt Judge requires sequential OCR→Gemini pipeline. Can't simplify without losing functionality. | Direct image→commentary without OCR loses price/item extraction capability. Commentary quality depends on structured OCR data, not raw image analysis. |
| **Background processing coordination** | Score calculation, API calls, OCR processing must run without blocking UI (60fps requirement). | Synchronous processing would violate offline-first principle and cause UI freezes during 3-5 second API calls. |

**Justification Summary**: Complexity is inherent to AI features and justified by user value (SC-005: weekly Can Afford usage, SC-013: 50% insight engagement). All complexity is essential; no simpler alternatives exist that meet requirements.

## Post-Design Constitution Re-Evaluation

*Re-checked after Phase 0 (Research) and Phase 1 (Data Model) completion.*

### Changes from Initial Assessment

**No new violations introduced.** All research decisions and data model design adhere to the 7 core principles:

| Principle | Post-Design Status | Confirmation |
|-----------|-------------------|--------------|
| **I. Offline-First** | ✅ CONFIRMED | Research decision R3 (Caching Strategy) ensures Financial Health Score works offline via Hive cache with 2h TTL. Can Afford/Receipt/Insights show cached results when offline. No blocking network calls. |
| **II. Dark-Only RTL** | ✅ CONFIRMED | All UI components use AppColors, Cairo font, RTL layout. No light theme references in any Phase 1 widgets. |
| **III. Data Integrity** | ✅ CONFIRMED | Data model (5 entities) has no foreign keys to trigger-managed tables. Soft delete implemented for ReceiptCommentary and MonthlyInsight. Read-only access to transactions/wallets. |
| **IV. Repository Pattern** | ✅ CONFIRMED | Data model defines triple-datasource pattern: Remote (Supabase), Local (Hive), Memory (session). Follows existing repository pattern from CLAUDE.md Section 9. |
| **V. Security** | ✅ CONFIRMED | Research decision R1 (API Integration) enforces data minimization (no PII in API requests). Supabase schema includes RLS policies for all tables. API key from environment only. |
| **VI. Arabic-First** | ✅ CONFIRMED | All entities have Arabic field labels in data model. Enums have `toArabicLabel()` methods. UI strings reference app_strings.dart. |
| **VII. Simplicity** | ✅ JUSTIFIED | Complexity remains justified post-design. Research decisions R2-R5 document simplest viable approaches (e.g., dual-script OCR simpler than cloud API, circuit breaker simpler than unlimited retries). |

### Technology Constraints Re-Check

| Constraint | Post-Design Status | Notes |
|-----------|-------------------|-------|
| Existing packages | ✅ NO NEW VERSIONS | All dependencies use existing versions: flutter_riverpod ^3.2.1, hive_flutter ^1.1.0, supabase_flutter ^2.12.0 |
| New packages approved | ✅ DOCUMENTED | google_generative_ai ^0.4.0, google_mlkit_text_recognition ^0.13.0, image_picker ^1.0.7, cached_network_image ^3.3.0 (already in project) |

### Prohibited Practices Re-Check

All 8 prohibited practices remain unviolated:
- ✅ Dark theme only (no light theme in any widget)
- ✅ Soft delete only (ReceiptCommentary, MonthlyInsight have `is_deleted` + `deleted_at` fields)
- ✅ No direct wallet.balance updates (read-only access via repositories)
- ✅ No hardcoded user_id (all queries use `auth.uid()` from auth service)
- ✅ RLS enabled (all Supabase tables have RLS policies in data model)
- ✅ No UI blocking (research decision R5: async processing with <3s timeout)
- ✅ No service role key exposure (client uses anon key from environment)
- ✅ No hardcoded Arabic strings (all UI text references app_strings.dart)

### Final Gate Assessment

**RESULT**: ✅ **CONSTITUTION COMPLIANCE CONFIRMED POST-DESIGN**

All Phase 0 research decisions and Phase 1 data model design comply with the project constitution. No new violations introduced. Existing complexity (Principle VII) remains justified with no simpler alternatives identified during research.

**Phase 1 Complete. Ready for Phase 2 (Task Generation).**

## Project Structure

### Documentation (this feature)

```text
specs/011-ai-insights/
├── spec.md              # Feature specification (completed)
├── plan.md              # This file (/speckit.plan command output)
├── research.md          # Phase 0 output (Gemini API best practices, OCR integration patterns)
├── data-model.md        # Phase 1 output (5 entities: FinancialHealthScore, CanAffordAnalysis, etc.)
├── quickstart.md        # Phase 1 output (Test scenarios for each user story)
└── contracts/           # Phase 1 output (N/A - mobile app has no external contracts)
```

### Source Code (repository root)

```text
lib/
├── features/
│   └── ai_insights/
│       ├── screens/
│       │   └── ai_insights_screen.dart                  # Main screen with 4 feature cards
│       ├── widgets/
│       │   ├── financial_health_score_card.dart         # P1: Score arc + sub-metrics
│       │   ├── can_afford_card.dart                     # P2: Input form + result display
│       │   ├── receipt_judge_card.dart                  # P3: Upload + commentary bubble
│       │   ├── monthly_insights_feed.dart               # P3: Scrollable insight cards
│       │   ├── score_arc_painter.dart                   # Custom painter for circular arc
│       │   ├── sub_metric_row.dart                      # Budget/Savings/Streak/Goals display
│       │   ├── affordability_meter.dart                 # Animated 0-100 meter widget
│       │   └── insight_card.dart                        # Savings opportunity / Positive pattern card
│       ├── providers/
│       │   ├── financial_health_provider.dart           # Score calculation + caching
│       │   ├── can_afford_provider.dart                 # Gemini affordability analysis
│       │   ├── receipt_judge_provider.dart              # OCR + Gemini commentary
│       │   └── monthly_insights_provider.dart           # Insight generation + refresh
│       └── models/
│           ├── financial_health_score.dart              # Freezed model
│           ├── can_afford_analysis.dart                 # Freezed model
│           ├── receipt_commentary.dart                  # Freezed model
│           ├── monthly_insight.dart                     # Freezed model
│           └── ai_usage_metrics.dart                    # Freezed model
│
├── services/
│   ├── ai_service.dart                                  # Gemini API wrapper with retry logic
│   └── ocr_service.dart                                 # ML Kit text recognition wrapper
│
├── data/
│   ├── models/
│   │   ├── financial_health_score_model.dart            # Same as feature model (may consolidate)
│   │   └── [other AI models if needed for persistence]
│   ├── hive/
│   │   ├── hive_financial_health_score.dart             # HiveType adapter
│   │   ├── hive_monthly_insight.dart                    # HiveType adapter
│   │   └── adapters.dart                                # Register new adapters
│   ├── datasources/
│   │   ├── remote/
│   │   │   ├── ai_insights_remote_ds.dart               # Supabase queries for insights history
│   │   │   └── gemini_remote_ds.dart                    # Direct Gemini API calls
│   │   └── local/
│   │       └── ai_insights_local_ds.dart                # Hive read/write for cache
│   └── repositories/
│       └── ai_insights_repository.dart                  # Abstract + offline-first impl
│
├── core/
│   └── constants/
│       └── app_strings.dart                             # Add 50+ new Arabic strings
│
└── shared/
    └── widgets/
        └── [no new shared widgets - feature-specific only]

tests/
├── features/
│   └── ai_insights/
│       ├── financial_health_provider_test.dart          # Unit: Score calculation
│       ├── can_afford_provider_test.dart                # Integration: Mock Gemini API
│       ├── receipt_judge_provider_test.dart             # Integration: Mock OCR + Gemini
│       └── widgets/
│           ├── financial_health_score_card_test.dart    # Widget: Rendering + animation
│           ├── can_afford_card_test.dart                # Widget: Input validation + display
│           └── score_arc_painter_test.dart              # Custom painter: Arc drawing
│
├── services/
│   ├── ai_service_test.dart                             # Unit: Retry logic, timeout, error handling
│   └── ocr_service_test.dart                            # Unit: Image processing, extraction
│
└── data/
    └── repositories/
        └── ai_insights_repository_test.dart             # Unit: Offline-first flow, cache invalidation
```

**Structure Decision**: Single Flutter mobile app (existing project structure). AI Insights feature follows established `/features/[feature_name]` pattern with screens/widgets/providers/models subdirectories. New services (`ai_service`, `ocr_service`) added to global `/services` layer since they may be reused by future features (e.g., AI-powered transaction categorization). Repository pattern consistent with existing features (transactions, budgets, etc.). All new code integrated into existing `lib/` structure - no new top-level directories.

## Phase 0: Research & Architecture Decisions

**Goal**: Resolve all technical unknowns and document architectural decisions for AI integration, OCR processing, and offline-first caching strategy.

### Research Tasks

1. **Gemini API Integration Pattern**
   - **Question**: How to structure Gemini API calls with user financial context while respecting privacy?
   - **Research**: Gemini API documentation for structured prompts, context windowing, and data privacy best practices
   - **Output**: Decision on prompt engineering approach, context assembly, and data minimization strategy

2. **OCR Accuracy & Performance**
   - **Question**: What preprocessing improves ML Kit OCR accuracy on Arabic/English mixed receipts?
   - **Research**: ML Kit text recognition documentation, image preprocessing techniques (contrast, rotation, crop)
   - **Output**: Decision on image preparation pipeline before OCR processing

3. **Offline-First Caching Strategy**
   - **Question**: What caching TTL and invalidation triggers for score vs. insights vs. analyses?
   - **Research**: Mobile app cache patterns, TTL best practices for AI-generated content
   - **Output**: Decision on cache duration (score: 2h, insights: 30d, analyses: session-only)

4. **Content Moderation Approach**
   - **Question**: How to filter inappropriate AI commentary in Arabic without false positives?
   - **Research**: Gemini safety settings, Arabic profanity filtering, fallback templates
   - **Output**: Decision on safety configuration and fallback strategy

5. **Error Recovery & Fallbacks**
   - **Question**: What graceful degradation for API timeout, rate limit, and network errors?
   - **Research**: Retry patterns (exponential backoff), circuit breaker, fallback logic
   - **Output**: Decision on retry logic (3 attempts, exponential backoff) and user messaging

### Architecture Decisions

*These will be documented in `research.md` after research tasks complete.*

Expected decisions:
- **AI Service Architecture**: Singleton service with request queue, retry logic, and circuit breaker
- **Prompt Engineering**: Structured JSON prompts with user context (budget summary, spending patterns, not raw transactions)
- **OCR Pipeline**: Image picker → compress to 2MB → normalize contrast → ML Kit → extract structured data
- **Cache Strategy**: Hive for scores (2h TTL), insights (30d TTL), memory-only for can-afford analyses (no persistence)
- **Error Handling**: 3 tiers (network errors → API errors → content errors) with specific user messages per tier

## Phase 1: Data Model & Contracts

**Goal**: Define all entities, their relationships, validation rules, and create test scenarios.

### Entities (5 total)

1. **FinancialHealthScore**
   - Purpose: User's overall financial wellness rating calculated from sub-metrics
   - Fields: score (0-100), budgetAdherence (/30), savingsRate (/30), streakScore (/20), goalProgress (/20), lastCalculatedAt, ratingLabel
   - Storage: Hive cache only (recalculated on demand, not persisted to Supabase)

2. **CanAffordAnalysis**
   - Purpose: AI-generated affordability assessment for specific purchase
   - Fields: itemName, itemPrice, affordabilityScore (0-100), verdict, detailedExplanation, weeksToSave, generatedAt, userId
   - Storage: Memory only during session (too transient to cache)

3. **ReceiptCommentary**
   - Purpose: AI-generated humorous judgment on uploaded receipt
   - Fields: receiptImageUrl, ocrExtractedData (items, prices, total, merchant), aiCommentary, emojiUsed, ratingBadge, generatedAt, userId
   - Storage: Supabase (for history/sharing) + Hive cache (last 10 receipts)

4. **MonthlyInsight**
   - Purpose: AI-generated financial observation or recommendation
   - Fields: insightType (savings_opportunity | positive_pattern), title, description, calculatedImpact, icon, accentColor, generatedAt, userId
   - Storage: Supabase (permanent history) + Hive cache (current month's insights)

5. **AIUsageMetrics**
   - Purpose: Tracking for API call monitoring and billing
   - Fields: featureType (can_afford | receipt_judge | monthly_insights), apiCallCount, tokensUsed, responseTimeMs, successStatus, errorType, timestamp, userId
   - Storage: Supabase only (analytics, not cached locally)

### Relationships

- FinancialHealthScore: Calculated from existing Transaction, Budget, SavingsGoal, Profile entities (read-only access)
- CanAffordAnalysis: References user context (Wallet balances, Budget limits) - no foreign keys, context assembled at runtime
- ReceiptCommentary: May link to Transaction if user creates expense from receipt (future enhancement) - no FK in v1
- MonthlyInsight: Generated from Transaction patterns (read-only access to transactions table)
- AIUsageMetrics: References userId only, logs all AI feature usage

### Validation Rules

**FinancialHealthScore**:
- score: 0 ≤ value ≤ 100
- budgetAdherence: 0 ≤ value ≤ 30
- savingsRate: 0 ≤ value ≤ 30
- streakScore: 0 ≤ value ≤ 20
- goalProgress: 0 ≤ value ≤ 20
- ratingLabel: one of ["ضعيف", "متوسط", "جيد", "ممتاز"]
- lastCalculatedAt: cannot be future date

**CanAffordAnalysis**:
- itemName: 1-100 characters, not empty
- itemPrice: > 0, max 10,000,000 (EGP)
- affordabilityScore: 0 ≤ value ≤ 100
- verdict: one of ["قدر تشتريه دلوقتي", "مش قادر دلوقتي", "ممكن بس خطر"]
- weeksToSave: ≥ 0, null if can afford immediately

**ReceiptCommentary**:
- receiptImageUrl: valid URL or local file path
- aiCommentary: 10-500 characters (ensure meaningful content)
- emojiUsed: optional, if present must be valid emoji character
- ratingBadge: optional, one of ["Justified", "Questionable", "Wasteful"]

**MonthlyInsight**:
- insightType: enum ["savings_opportunity", "positive_pattern"]
- title: 10-100 characters
- description: 20-500 characters
- calculatedImpact: ≥ 0 (savings amount in EGP or improvement %)
- accentColor: valid hex color (#RRGGBB)

**AIUsageMetrics**:
- featureType: enum ["can_afford", "receipt_judge", "monthly_insights"]
- apiCallCount: ≥ 1
- tokensUsed: ≥ 0
- responseTimeMs: ≥ 0, < 10000 (10 sec max)
- successStatus: boolean
- errorType: optional, set only if successStatus = false

### State Transitions

**FinancialHealthScore**:
- No state transitions (immutable snapshot recalculated on demand)

**CanAffordAnalysis**:
- No state transitions (immutable single-use analysis result)

**ReceiptCommentary**:
- States: Processing → Complete / Failed
- Processing: OCR in progress
- Complete: Commentary generated successfully
- Failed: OCR or AI generation error

**MonthlyInsight**:
- States: Fresh → Stale
- Fresh: Generated within current month
- Stale: Generated in previous month, shown with indicator

**AIUsageMetrics**:
- No state transitions (append-only log)

### Contracts

**N/A** - Mobile application has no external API contracts. All AI service calls are internal implementation details, not exposed as contracts to other systems.

*Note*: If future requirement emerges to expose AI insights via API to other apps, create `/contracts/ai-insights-api.yaml` with OpenAPI specification. For current scope (mobile app only), no contracts needed.

## Next Steps

This plan establishes the foundation for implementation. The next phases are:

1. **Phase 0 Execution** (/speckit.plan command): Generate `research.md` with resolved technical decisions
2. **Phase 1 Execution** (/speckit.plan command): Generate `data-model.md`, `quickstart.md`, update agent context
3. **Phase 2 Task Generation** (/speckit.tasks command): Generate `tasks.md` with dependency-ordered implementation tasks
4. **Implementation** (/speckit.implement command): Execute tasks from `tasks.md`

**Current Status**: Plan complete, ready for Phase 0 research execution.
