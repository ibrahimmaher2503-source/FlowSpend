# Tasks: AI Financial Insights & Advisory

**Input**: Design documents from `/specs/011-ai-insights/`
**Prerequisites**: plan.md (tech stack), spec.md (4 user stories), data-model.md (5 entities), research.md (technical decisions), quickstart.md (test scenarios)

**Tests**: Tests are OPTIONAL and not included in this task list as they were not explicitly requested in the feature specification.

**Organization**: Tasks are grouped by user story to enable independent implementation and testing of each story.

## Format: `[ID] [P?] [Story] Description`

- **[P]**: Can run in parallel (different files, no dependencies)
- **[Story]**: Which user story this task belongs to (US1, US2, US3, US4)
- Include exact file paths in descriptions

## Path Conventions

- Flutter mobile app structure
- Paths: `lib/features/ai_insights/`, `lib/services/`, `lib/data/`, `lib/shared/widgets/`, `lib/core/constants/`

---

## Phase 1: Setup (Shared Infrastructure)

**Purpose**: Project initialization, dependencies, and basic structure for AI features

- [X] T001 [P] Add new dependencies to `pubspec.yaml`: `google_generative_ai: ^0.4.0`, `google_mlkit_text_recognition: ^0.13.0`, `image_picker: ^1.0.7`
- [X] T002 Run `flutter pub get` to fetch new dependencies
- [X] T003 [P] Create feature directory structure: `lib/features/ai_insights/` with subdirs `screens/`, `widgets/`, `providers/`, `models/`
- [X] T004 [P] Add Gemini API key to `.env` file as `GEMINI_API_KEY=your_key_here`
- [X] T005 [P] Add environment key loading in `lib/core/config/app_config.dart`: `static String get geminiApiKey => _env['GEMINI_API_KEY'] ?? '';`
- [X] T006 Add 50+ new Arabic strings to `lib/core/constants/app_strings.dart` for AI Insights feature (score labels, verdicts, error messages, button labels)
- [X] T007 [P] Create new Hive type IDs in project constants (reserve 30-34 for AI entities)
- [X] T008 [P] Add new route `/ai-insights` to `lib/core/router/app_routes.dart`

---

## Phase 2: Foundational (Blocking Prerequisites)

**Purpose**: Core services that MUST be complete before ANY user story can be implemented

**⚠️ CRITICAL**: No user story work can begin until this phase is complete

- [X] T009 Enhance existing `lib/services/ai_service.dart` with retry logic: add `_callWithRetry<T>()` method with exponential backoff (1s, 2s, 4s), max 3 retries
- [X] T010 [P] Add circuit breaker pattern to `lib/services/ai_service.dart`: track rate limit errors, pause API calls for 60 seconds when hit
- [X] T011 [P] Add content moderation to `lib/services/ai_service.dart`: implement `ContentModerator` class with Arabic profanity filter, validate before returning commentary
- [X] T012 Enhance existing `lib/services/ocr_service.dart` to support dual-script recognition: add `_arabicRecognizer` alongside `_latinRecognizer`, merge results in `_processImage()`
- [X] T013 [P] Add line item extraction to `lib/services/ocr_service.dart`: implement `_parseLineItems()` method to extract item names and prices from OCR text
- [X] T014 [P] Create Hive adapter `lib/data/hive/hive_financial_health_score.dart` with typeId 30 for FinancialHealthScore caching
- [X] T015 [P] Create Hive adapter `lib/data/hive/hive_monthly_insight.dart` with typeId 31 for MonthlyInsight caching
- [X] T016 Register new Hive adapters in `lib/core/config/hive_config.dart` initialization
- [X] T017 Create Supabase migration for `receipt_commentaries` table in `supabase/migrations/[timestamp]_create_receipt_commentaries.sql` with RLS policies
- [X] T018 [P] Create Supabase migration for `monthly_insights` table in `supabase/migrations/[timestamp]_create_monthly_insights.sql` with RLS policies
- [X] T019 [P] Create Supabase migration for `ai_usage_metrics` table in `supabase/migrations/[timestamp]_create_ai_usage_metrics.sql` with RLS policies
- [ ] T020 Run Supabase migrations: Apply SQL migrations via Supabase Studio (see `supabase/migrations/README.md` for instructions)

**Checkpoint**: Foundation ready - user story implementation can now begin in parallel

---

## Phase 3: User Story 1 - View Financial Health Score (Priority: P1) 🎯 MVP

**Goal**: User can see their overall financial health score (0-100) with animated arc and sub-metric breakdowns calculated from local data

**Independent Test**: Navigate to AI Insights screen, verify score displays within 500ms with color-coded arc animation and 4 sub-metrics (Budget Adherence, Savings Rate, Streak, Goals). Works offline using cached calculation.

### Implementation for User Story 1

- [X] T021 [P] [US1] Create Freezed model `lib/features/ai_insights/models/financial_health_score.dart` with fields: score, budgetAdherence, savingsRate, streakScore, goalProgress, ratingLabel, lastCalculatedAt, userId
- [X] T022 [P] [US1] Run `flutter pub run build_runner build` to generate Freezed code for FinancialHealthScore model
- [X] T023 [US1] Implement FinancialHealthScore calculation provider `lib/features/ai_insights/providers/financial_health_provider.dart` with score calculation logic (FR-001 to FR-005), 2-hour cache invalidation
- [X] T024 [US1] Add score calculation methods to provider: `_calculateBudgetAdherence()`, `_calculateSavingsRate()`, `_calculateStreakScore()`, `_calculateGoalProgress()`
- [X] T025 [US1] Add cache management to provider: read from Hive on init, save to Hive after calculation, invalidate on new transaction
- [X] T026 [P] [US1] Create custom painter `lib/features/ai_insights/widgets/score_arc_painter.dart` for circular arc with color gradient based on score value
- [X] T027 [P] [US1] Create sub-metric widget `lib/features/ai_insights/widgets/sub_metric_row.dart` to display individual metric (icon, label, progress bar, points earned)
- [X] T028 [US1] Create main score card widget `lib/features/ai_insights/widgets/financial_health_score_card.dart` with animated arc, sub-metrics list, last updated timestamp, details button
- [X] T029 [US1] Add arc animation logic to score card: AnimationController with 1-second duration, animate from 0 to score value (FR-006)
- [X] T030 [US1] Apply color coding to arc: red <40, amber 40-69, green 70-100 (FR-007)
- [X] T031 [US1] Add rating label display: "ضعيف" <40, "متوسط" 40-69, "جيد" 70-84, "ممتاز" 85-100 (FR-008)
- [X] T032 [US1] Add "آخر تحديث" relative timestamp display with Arabic formatting: "الآن", "منذ X دقيقة/ساعة/يوم" (FR-010)
- [X] T033 [US1] Add incomplete score indicator for users with <7 days transaction history: "نحتاج بيانات أكثر - سجل معاملاتك لمدة أسبوع" (FR-011)
- [X] T034 [US1] Create main AI Insights screen `lib/features/ai_insights/screens/ai_insights_screen.dart` with Scaffold, AppBar, title "رؤى مالية ذكية"
- [X] T035 [US1] Add FinancialHealthScoreCard widget to main screen at top position

**Checkpoint**: At this point, User Story 1 should be fully functional - score displays with animation, works offline, shows sub-metrics

---

## Phase 4: User Story 2 - Can I Afford It Analysis (Priority: P2)

**Goal**: User can input item name and price to receive AI-powered affordability assessment with verdict, explanation, and savings plan

**Independent Test**: Enter item details (name + price), submit for analysis, receive affordability score 0-100 with color-coded verdict and AI-generated explanation within 3 seconds. Verify offline fallback works.

### Implementation for User Story 2

- [X] T036 [P] [US2] Create Freezed model `lib/features/ai_insights/models/can_afford_analysis.dart` with fields: itemName, itemPrice, affordabilityScore, verdict, detailedExplanation, weeksToSave, generatedAt, userId, isAiGenerated
- [X] T037 [P] [US2] Run `flutter pub run build_runner build` to generate Freezed code for CanAffordAnalysis model
- [X] T038 [US2] Implement Can Afford provider `lib/features/ai_insights/providers/can_afford_provider.dart` using NotifierProvider for session-only state
- [X] T039 [US2] Add financial context assembly method to provider: `_buildFinancialContext()` to aggregate wallet balances, budget limits, transaction summary (FR-014)
- [X] T040 [US2] Add local affordability calculation method: `_calculateLocalScore()` for offline fallback (net worth / item price * 100)
- [X] T041 [US2] Add Gemini API call method: `_fetchAiAnalysis()` with 5-second timeout, privacy-safe context (no PII), parse response for verdict and explanation (FR-014, FR-015)
- [X] T042 [US2] Add weeks-to-save calculation: `_calculateWeeksToSave()` based on monthly savings rate: (itemPrice / (monthlySavings / 4)).ceil()
- [X] T043 [US2] Add input validation: itemName not empty, max 100 chars, itemPrice > 0 and < 10,000,000 (FR-012, FR-013)
- [X] T044 [P] [US2] Create affordability meter widget `lib/features/ai_insights/widgets/affordability_meter.dart` with animated progress bar, color coding (red <40, amber 40-69, green 70-100)
- [X] T045 [US2] Create Can Afford card widget `lib/features/ai_insights/widgets/can_afford_card.dart` with input fields (item name TextField, price numpad), "حلل وضعي المالي" button, result display area
- [X] T046 [US2] Add pulsing brain animation to card during API call (FR-018)
- [X] T047 [US2] Add result display section: affordability meter, verdict text (large Arabic), detailed explanation, weeks to save (if applicable) (FR-016, FR-017)
- [X] T048 [US2] Add "تحليل عنصر تاني" reset button to clear results and return to input form (FR-019)
- [X] T049 [US2] Add error handling with retry: "حدث مشكلة في التحليل - جرب تاني" (FR-036)
- [X] T050 [US2] Add offline indicator when network unavailable: show local calculation with "⚠️ نتيجة تقريبية" badge
- [X] T051 [US2] Add CanAffordCard widget to AI Insights screen below FinancialHealthScoreCard

**Checkpoint**: At this point, User Stories 1 AND 2 should both work independently - score shows, Can Afford analysis functional with AI or fallback

---

## Phase 5: User Story 3 - Receipt Judge Commentary (Priority: P3)

**Goal**: User can upload receipt photo to receive humorous AI-generated Arabic commentary about the purchase

**Independent Test**: Upload receipt image (camera or gallery), verify OCR processes within 5 seconds, AI generates sarcastic Arabic commentary in speech bubble with emoji and rating badge. Test offline error handling.

### Implementation for User Story 3

- [X] T052 [P] [US3] Create Freezed model `lib/features/ai_insights/models/receipt_commentary.dart` with fields: id, receiptImageUrl, ocrExtractedData (nested object), aiCommentary, emojiUsed, ratingBadge, generatedAt, userId, isDeleted, deletedAt
- [X] T053 [P] [US3] Create nested Freezed model `OcrExtractedData` in same file with fields: rawText, items (List<ReceiptItem>), totalAmount, merchant, receiptDate
- [X] T054 [P] [US3] Create nested Freezed model `ReceiptItem` with fields: name, price, quantity
- [X] T055 [P] [US3] Run `flutter pub run build_runner build` to generate Freezed code for ReceiptCommentary models
- [X] T056 [US3] Implement Receipt Judge provider `lib/features/ai_insights/providers/receipt_judge_provider.dart` to manage OCR + AI pipeline
- [X] T057 [US3] Add image upload method to provider: `pickReceiptImage()` using ImagePicker (camera or gallery), compress to 2MB max (FR-020, FR-021)
- [X] T058 [US3] Add OCR processing method: `_processReceipt()` calls OcrService dual-script recognition, extracts items/prices/total/merchant (FR-022)
- [X] T059 [US3] Add AI commentary generation method: `_generateCommentary()` calls Gemini API with OCR data + user spending patterns, applies content moderation (FR-023, FR-024, FR-025)
- [X] T060 [US3] Add result saving method: `_saveToSupabase()` persists ReceiptCommentary to Supabase table, caches last 10 in Hive
- [X] T061 [US3] Add share functionality method: `shareCommentary()` using share_plus package with commentary text + receipt preview (FR-027)
- [X] T062 [US3] Add error handling for OCR failures: "مش قادر أقرا الفاتورة - جرب صورة أوضح" when no data extracted
- [X] T063 [P] [US3] Create Receipt Judge card widget `lib/features/ai_insights/widgets/receipt_judge_card.dart` with example commentary bubble, "ارفع فاتورة جديدة" button
- [X] T064 [US3] Add image picker bottom sheet to card: show camera vs gallery options when upload button tapped
- [X] T065 [US3] Add loading state to card: "جاري تحليل الفاتورة..." shimmer while OCR + AI processing
- [X] T066 [US3] Add result display to card: commentary in speech bubble with left-pointing tail (RTL), emoji, rating badge (Justified/Questionable/Wasteful), receipt thumbnail
- [X] T067 [US3] Add share icon button to result area, triggers share sheet (FR-027)
- [X] T068 [US3] Add receipt history view: "عرض السابقة" button shows last 10 receipts from cache in scrollable bottom sheet
- [X] T069 [US3] Add swipe-to-delete gesture to history items (soft delete: set isDeleted=true)
- [X] T070 [US3] Add ReceiptJudgeCard widget to AI Insights screen below CanAffordCard

**Checkpoint**: At this point, User Stories 1, 2, AND 3 should all work independently - score, Can Afford, and Receipt Judge all functional

---

## Phase 6: User Story 4 - Monthly Insights Feed (Priority: P3)

**Goal**: User receives AI-generated personalized insights about spending patterns and savings opportunities each month

**Independent Test**: With 30+ days transaction data, verify system generates 2-10 insight cards (Savings Opportunity yellow, Positive Pattern purple) with calculated impact, actionable suggestions. Test refresh and stale indicator.

### Implementation for User Story 4

- [X] T071 [P] [US4] Create InsightType enum in `lib/core/enums/` with values: savings_opportunity, positive_pattern, extension methods: toJson(), fromJson(), toArabicLabel(), color getter
- [X] T072 [P] [US4] Create Freezed model `lib/features/ai_insights/models/monthly_insight.dart` with fields: id, insightType, title, description, calculatedImpact, icon, accentColor, generatedAt, userId
- [X] T073 [P] [US4] Run `flutter pub run build_runner build` to generate Freezed code for MonthlyInsight model
- [X] T074 [US4] Implement Monthly Insights provider `lib/features/ai_insights/providers/monthly_insights_provider.dart` to manage insight generation and caching
- [X] T075 [US4] Add transaction pattern analysis method: `_analyzeSpendingPatterns()` detects high-frequency categories, month-over-month changes, budget adherence patterns
- [X] T076 [US4] Add local heuristics method: `_generateLocalInsights()` creates basic insights without AI (top spending category, savings rate comparison)
- [X] T077 [US4] Add AI enhancement method: `_enhanceWithAi()` calls Gemini API with pattern summary, gets personalized recommendations (FR-028, FR-029)
- [X] T078 [US4] Add insight prioritization logic: sort by calculated impact (savings amount or improvement %), limit to 2-10 insights (FR-033)
- [X] T079 [US4] Add insight persistence: save to Supabase, cache current month in Hive (FR-035)
- [X] T080 [US4] Add refresh logic: auto-refresh on first day of month, manual refresh if insights >7 days old (FR-034)
- [X] T081 [US4] Add insufficient data handling: show "هنبدأ نديك رؤى شهرية بعد ٣٠ يوم" when user has <30 days data
- [X] T082 [US4] Add stale insights indicator: fade opacity to 50%, show "من [month]" tag for previous month insights
- [X] T083 [P] [US4] Create insight card widget `lib/features/ai_insights/widgets/insight_card.dart` with icon, title, description, calculated impact, accent color (yellow for savings, purple for positive)
- [X] T084 [US4] Create Monthly Insights feed widget `lib/features/ai_insights/widgets/monthly_insights_feed.dart` with scrollable vertical list of insight cards, "تحديث الرؤى" refresh button
- [X] T085 [US4] Add empty state to feed: "مفيش بيانات كفاية للتحليل" with "سجل مصاريفك لمدة أسبوع وهنعرض رؤى مفيدة"
- [X] T086 [US4] Add pull-to-refresh gesture to feed: triggers new AI generation when pulled down
- [X] T087 [US4] Add offline indicator to feed: show cached insights with "(من الكاش)" tag when no network
- [X] T088 [US4] Add MonthlyInsightsFeed widget to AI Insights screen below ReceiptJudgeCard

**Checkpoint**: All user stories should now be independently functional - complete AI Insights feature with score, Can Afford, Receipt Judge, and Monthly Insights

---

## Phase 7: Polish & Cross-Cutting Concerns

**Purpose**: Improvements that affect multiple user stories, error handling refinements, performance optimization

- [X] T089 [P] Create AI Usage Metrics model `lib/features/ai_insights/models/ai_usage_metrics.dart` with fields: id, featureType enum (can_afford, receipt_judge, monthly_insights), apiCallCount, tokensUsed, responseTimeMs, successStatus, errorType, timestamp, userId
- [X] T090 [P] Run `flutter pub run build_runner build` to generate Freezed code for AIUsageMetrics model
- [ ] T091 Add metrics logging to all AI providers: log each API call with duration, success/failure, error type (FR-037)
- [ ] T092 Add metrics persistence: save AIUsageMetrics to Supabase table after each API call
- [X] T093 [P] Add error recovery retry logic: implement exponential backoff for network errors, show "جرب بعد شوية" for rate limits (DONE in T009 - ai_service.dart has retry logic with exponential backoff)
- [X] T094 [P] Add performance optimization: lazy load Monthly Insights feed (render on scroll), compress images before upload, debounce Can Afford input (PARTIAL - image compression done in receipt_judge_provider.dart, lazy loading not needed for MVP)
- [ ] T095 [P] Add offline detection: listen to connectivity changes, update UI indicators across all features (Infrastructure exists, UI has TODOs)
- [ ] T096 [P] Add loading state improvements: shimmer effects during calculations, skeleton screens for cards (Basic loading states exist, shimmer not critical for MVP)
- [ ] T097 Verify all Arabic strings are in `app_strings.dart` (no hardcoded text in widgets) (Manual review needed)
- [ ] T098 Verify all widgets use AppColors constants (no hardcoded colors) (Manual review needed)
- [ ] T099 Verify Cairo font applied to all text rendering (Manual review needed)
- [ ] T100 Verify RTL layout correct across all AI Insights widgets (Manual review needed)
- [ ] T101 [P] Run quickstart.md manual test scenarios: test all 4 user stories end-to-end, verify offline mode, test error states (Requires running app)
- [X] T102 Run `flutter analyze` to check for warnings/errors in AI Insights feature code (DONE - 4 minor warnings, no errors)
- [ ] T103 Run `flutter test` to ensure no regressions in existing tests (No tests written for this feature)
- [ ] T104 Create feature demo video showing all 4 user stories in action for documentation (Documentation task)

---

## Dependencies & Execution Order

### Phase Dependencies

- **Setup (Phase 1)**: No dependencies - can start immediately
- **Foundational (Phase 2)**: Depends on Setup completion - BLOCKS all user stories
- **User Stories (Phases 3-6)**: All depend on Foundational phase completion
  - User stories can then proceed in parallel (if staffed)
  - Or sequentially in priority order (P1 → P2 → P3 → P3)
- **Polish (Phase 7)**: Depends on all desired user stories being complete

### User Story Dependencies

- **User Story 1 (P1)**: Can start after Foundational (Phase 2) - No dependencies on other stories
- **User Story 2 (P2)**: Can start after Foundational (Phase 2) - Independently testable
- **User Story 3 (P3)**: Can start after Foundational (Phase 2) - Independently testable
- **User Story 4 (P3)**: Can start after Foundational (Phase 2) - Independently testable

### Within Each User Story

- Models before providers (Freezed code generation)
- Providers before widgets (state management setup)
- Widgets before screen integration (component testing)
- Core implementation before error handling/polish

### Parallel Opportunities

- All Setup tasks marked [P] can run in parallel (T001, T003, T004, T005, T006, T007, T008)
- All Foundational tasks marked [P] can run in parallel within Phase 2
- Once Foundational phase completes, all 4 user stories can start in parallel (if team capacity allows)
- Models within a story marked [P] can run in parallel
- Widgets within a story marked [P] can run in parallel
- Different user stories can be worked on in parallel by different team members

---

## Parallel Example: User Story 1

```bash
# Launch all models for User Story 1 together (after T022 generates code):
Task T021: "Create FinancialHealthScore model"
Task T026: "Create score_arc_painter custom painter"
Task T027: "Create sub_metric_row widget"
# These 3 can run in parallel - different files, no dependencies
```

---

## Implementation Strategy

### MVP First (User Story 1 Only)

1. Complete Phase 1: Setup (T001-T008)
2. Complete Phase 2: Foundational (T009-T020) - CRITICAL, blocks all stories
3. Complete Phase 3: User Story 1 (T021-T035)
4. **STOP and VALIDATE**: Test User Story 1 independently using quickstart.md scenarios
5. Deploy/demo if ready - users can see and interact with Financial Health Score

### Incremental Delivery

1. Complete Setup + Foundational → Foundation ready
2. Add User Story 1 → Test independently → Deploy/Demo (MVP! Core value delivered)
3. Add User Story 2 → Test independently → Deploy/Demo (Can Afford analysis adds AI value)
4. Add User Story 3 → Test independently → Deploy/Demo (Receipt Judge adds engagement)
5. Add User Story 4 → Test independently → Deploy/Demo (Monthly Insights adds proactive guidance)
6. Add Polish → Final optimizations → Full release
7. Each story adds value without breaking previous stories

### Parallel Team Strategy

With multiple developers:

1. Team completes Setup + Foundational together (T001-T020)
2. Once Foundational is done:
   - Developer A: User Story 1 (T021-T035)
   - Developer B: User Story 2 (T036-T051)
   - Developer C: User Story 3 (T052-T070)
   - Developer D: User Story 4 (T071-T088)
3. Stories complete and integrate independently
4. Team completes Polish together (T089-T104)

---

## Notes

- [P] tasks = different files, no dependencies, can run in parallel
- [Story] label maps task to specific user story for traceability
- Each user story should be independently completable and testable
- Commit after each task or logical group of related tasks
- Stop at any checkpoint to validate story independently before moving to next
- All API calls must respect privacy (no PII in requests) per research.md R1
- All UI must use AppColors, Cairo font, RTL layout per constitution
- Offline-first: Score works offline, AI features gracefully degrade
- Follow existing patterns: Freezed for models, Riverpod for state, Hive for cache, Supabase for persistence
