# Quickstart Guide: AI Financial Insights

**Feature**: 011-ai-insights | **Date**: 2026-02-25 | **Phase**: 1 (Quickstart)

This document provides test scenarios and manual testing procedures for each user story in the AI Financial Insights feature.

---

## Prerequisites

### Test Data Setup

Before running test scenarios, ensure you have:

1. **Active Supabase Account**:
   - User authenticated via Google Sign-In
   - `profiles` table has user row with `finance_score` initialized
   - At least 3 months of transaction history (50-100 transactions)

2. **Wallets**:
   - At least 1 active wallet with balance > 0
   - Recommended: 1 cash wallet (500 EGP), 1 bank wallet (5000 EGP)

3. **Categories**:
   - Default 25 categories seeded
   - At least 3 categories with monthly budgets set

4. **Transactions**:
   - Last 30 days: 20-30 expense transactions across multiple categories
   - At least 1 income transaction
   - Mix of small (10-50 EGP) and large (200-1000 EGP) amounts

5. **Gemini API**:
   - `GEMINI_API_KEY` configured in `.env`
   - Key has remaining free tier quota (test early in month)

6. **Test Images** (for Receipt Judge):
   - 3 sample receipt images in `test_data/receipts/`:
     - `receipt_supermarket.jpg` (clear text, Arabic + English)
     - `receipt_restaurant.jpg` (handwritten, difficult OCR)
     - `receipt_blank.jpg` (no text, test error handling)

---

## User Story 1: View Financial Health Score (Priority: P1)

### Overview
User can see their overall financial health score (0-100) with sub-metric breakdowns, displayed as an animated circular arc.

### Test Scenarios

#### Scenario 1.1: First-Time Score Display

**Given**:
- User has logged in for the first time
- User has 0 transactions (new account)

**When**:
- User navigates to AI Insights screen (`/ai-insights`)

**Then**:
- Financial Health Score card displays at top
- Score shows: **0/100** with label "ضعيف"
- Sub-metrics all show 0:
  - Budget Adherence: 0/30
  - Savings Rate: 0/30
  - Streak: 0/20
  - Goals: 0/20
- Arc animation plays from 0° to 0° (empty arc)
- Loading state shows < 500ms (meets SC-001)

**Pass Criteria**: ✅ Score displays within 500ms, shows 0 for new users

---

#### Scenario 1.2: Excellent Score (80-100)

**Given**:
- User has 30-day transaction history
- Budget adherence: 90% (9/10 categories within budget)
- Savings rate: 25% (1000 EGP saved from 4000 EGP income)
- Streak: 30 days
- Goals: 2/2 goals at 50% progress

**When**:
- User navigates to AI Insights screen

**Then**:
- Score displays: **88/100** (calculation: 27 + 25 + 20 + 16 = 88)
- Rating label: "ممتاز"
- Arc color: Success green (`AppColors.success`)
- Arc animates from 0° to 316° (88% of 360°) in 1 second
- Sub-metrics display with correct values:
  - 📊 Budget Adherence: 27/30
  - 💰 Savings Rate: 25/30
  - 🔥 Streak: 20/20
  - 🎯 Goals: 16/20
- Tooltip on tap shows calculation breakdown

**Pass Criteria**: ✅ Score calculation accurate, animation smooth (60fps), displays within 500ms

---

#### Scenario 1.3: Poor Score (0-40)

**Given**:
- User has 30-day transaction history
- Budget adherence: 20% (2/10 categories within budget)
- Savings rate: -10% (spending more than income)
- Streak: 5 days
- Goals: 0 goals set

**When**:
- User navigates to AI Insights screen

**Then**:
- Score displays: **9/100** (calculation: 6 + 0 + 3 + 0 = 9)
- Rating label: "ضعيف"
- Arc color: Danger red (`AppColors.danger`)
- Arc shows small segment (9% of 360°)
- Motivational message below score: "ابدأ بتسجيل مصاريفك يومياً — هيفرق معاك!"

**Pass Criteria**: ✅ Low score displays correctly with encouraging message

---

#### Scenario 1.4: Score Refresh on New Transaction

**Given**:
- User has score cached (last calculated 1 hour ago)
- Cached score: 60/100

**When**:
- User adds new transaction (expense: 200 EGP)
- User returns to AI Insights screen within 10 seconds

**Then**:
- Score recalculates automatically (cache invalidated)
- New score displays: 55/100 (savings rate decreased)
- Animation plays again from 0° to new score
- `lastCalculatedAt` updates to current time

**Pass Criteria**: ✅ Score cache invalidates on new transaction, recalculates correctly

---

#### Scenario 1.5: Offline Score Display

**Given**:
- User has score cached (calculated 30 minutes ago)
- Device has no internet connection

**When**:
- User navigates to AI Insights screen

**Then**:
- Cached score displays immediately (< 100ms)
- Score shows: [cached value] with "(من الكاش)" indicator
- No network error shown
- All sub-metrics render from local Hive data

**Pass Criteria**: ✅ Offline-first works, score displays from cache without network

---

## User Story 2: Can I Afford It Analysis (Priority: P2)

### Overview
User can input an item name and price to receive AI-powered affordability analysis with verdict and savings timeline.

### Test Scenarios

#### Scenario 2.1: Can Afford Immediately

**Given**:
- User has net worth: 10,000 EGP
- Monthly savings: 1,000 EGP
- Gemini API is available

**When**:
- User taps "Can I Afford It?" card
- User enters: Item = "ساعة ذكية", Price = "2500"
- User taps "تحليل" button

**Then**:
- Loading indicator shows (< 3 seconds per SC-003)
- Affordability meter animates to score: 75/100
- Verdict displays: "قدر تشتريه دلوقتي" (green text)
- AI explanation shows personalized advice (Arabic, 2-4 sentences):
  - Example: "عندك 10,000 ج.م متاحين دلوقتي والساعة سعرها 2,500 ج.م بس. تقدر تشتريها عادي من غير ما تأثر على ميزانيتك، بس متنساش إنك بتوفر 1,000 ج.م شهرياً — فكر لو الفلوس دي ممكن تخدمك أكتر في حاجة تانية."
- "Weeks to Save" field shows: N/A (can afford now)
- "✨ AI-Generated" badge shows at bottom

**Pass Criteria**: ✅ Analysis completes < 3 seconds, verdict correct, AI explanation contextual

---

#### Scenario 2.2: Cannot Afford (Need to Save)

**Given**:
- User has net worth: 1,500 EGP
- Monthly income: 4,000 EGP
- Monthly expenses: 3,500 EGP
- Monthly savings: 500 EGP

**When**:
- User enters: Item = "لابتوب", Price = "15000"
- User taps "تحليل"

**Then**:
- Affordability meter animates to score: 10/100
- Verdict displays: "مش قادر دلوقتي" (red text)
- AI explanation:
  - Example: "اللابتوب ده سعره 15,000 ج.م وأنت عندك 1,500 ج.م بس دلوقتي. بتوفر 500 ج.م شهرياً، يعني محتاج حوالي 27 أسبوع (7 شهور تقريباً) عشان توفر المبلغ. نصيحتي: حاول تزود التوفير أو دور على لابتوب أرخص."
- "Weeks to Save" displays: "27 أسبوع"
- Progress bar shows savings timeline (500 EGP/month × 7 months)

**Pass Criteria**: ✅ Verdict correct, weeks calculation accurate, AI provides actionable advice

---

#### Scenario 2.3: Risky Purchase (Can Afford but Risky)

**Given**:
- User has net worth: 3,000 EGP
- Monthly savings: 200 EGP

**When**:
- User enters: Item = "بلايستيشن 5", Price = "12000"
- User taps "تحليل"

**Then**:
- Affordability meter animates to score: 25/100
- Verdict displays: "ممكن بس خطر" (amber text)
- AI explanation:
  - Example: "فلوسك الحالية 3,000 ج.م والبلايستيشن 12,000 ج.م. تقنياً تقدر تشتريه لو استنيت 60 أسبوع (سنة تقريباً)، بس ده هيأثر جداً على توفيرك. لو بتوفر 200 ج.م بس شهرياً، الشراء ده مش حكمة — حاول تزود دخلك الأول."
- "Weeks to Save" displays: "60 أسبوع"
- Warning icon shows next to verdict

**Pass Criteria**: ✅ Risky verdict triggers correctly, AI discourages impulsive purchase

---

#### Scenario 2.4: AI Unavailable (Fallback)

**Given**:
- User has net worth: 5,000 EGP
- Gemini API is unavailable (network error or rate limit)

**When**:
- User enters: Item = "سماعات", Price = "800"
- User taps "تحليل"

**Then**:
- Loading indicator shows briefly (< 1 second, no API call)
- Affordability meter animates to score: 62/100 (local calculation: 5000/800 = 625%)
- Verdict displays: "قدر تشتريه دلوقتي"
- Fallback explanation (no AI):
  - "تقدر تشتريه دلوقتي بس فكر كويس — هيأثر على توفيرك"
- "⚠️ نتيجة تقريبية" badge shows (not AI-generated)
- No "Weeks to Save" (requires AI context)

**Pass Criteria**: ✅ Fallback works offline, local calculation provides basic guidance

---

#### Scenario 2.5: Invalid Input Handling

**Given**:
- User is on Can Afford card

**When**:
- User enters: Item = "", Price = "abc"
- User taps "تحليل"

**Then**:
- Validation errors display:
  - Item field: "اسم العنصر مطلوب"
  - Price field: "السعر يجب أن يكون رقماً"
- "تحليل" button remains disabled
- No API call made

**Pass Criteria**: ✅ Client-side validation prevents invalid submissions

---

## User Story 3: Receipt Judge Commentary (Priority: P3)

### Overview
User can upload a receipt photo to receive AI-generated humorous Arabic commentary on their spending.

### Test Scenarios

#### Scenario 3.1: Successful OCR + AI Commentary (Clear Receipt)

**Given**:
- User has test image: `receipt_supermarket.jpg`
  - Contains: "Carrefour", "Total: 450 EGP", date "25/02/2026"
  - Items: Milk (50 EGP), Bread (25 EGP), Chicken (150 EGP), Vegetables (225 EGP)
- Gemini API is available

**When**:
- User taps "Receipt Judge" card
- User taps "📷 Upload Receipt"
- User selects `receipt_supermarket.jpg` from gallery
- User waits for processing

**Then**:
- Loading shimmer shows "جاري قراءة الفاتورة..." (< 5 seconds per SC-006)
- OCR extracts data successfully:
  - Merchant: "Carrefour"
  - Total: 450 EGP
  - Items: [Milk, Bread, Chicken, Vegetables]
  - Date: 25/02/2026
- AI commentary displays in speech bubble:
  - Example: "كارفور تاني؟ 😄 شكلك بتعشق السوبرماركت! 450 ج.م على خضار ولحمة — ده كويس، بس الحليب بـ 50 ج.م غالي شوية. جرب العطار المرة الجاية."
- Emoji badge shows: 😄
- Rating badge shows: "Justified"
- Receipt thumbnail displays with tap-to-enlarge

**Pass Criteria**: ✅ OCR accurate, AI commentary humorous and contextual, completes < 5 seconds

---

#### Scenario 3.2: Difficult OCR (Handwritten Receipt)

**Given**:
- User has test image: `receipt_restaurant.jpg`
  - Handwritten text, poor lighting, skewed angle
  - Partially readable: "Total: 3?0 EGP"

**When**:
- User uploads `receipt_restaurant.jpg`

**Then**:
- OCR processes longer (up to 8 seconds)
- OCR extracts partial data:
  - Merchant: null (not detected)
  - Total: 350 EGP (best guess from "3?0")
  - Items: [] (no items extracted)
- AI commentary uses available data:
  - Example: "مطعم مش واضح اسمه — سري كده؟ 😏 صرفت حوالي 350 ج.م على وجبة. لو أكل برا كتير، حاول تقلل شوية — الطبخ في البيت أوفر."
- Emoji badge shows: 😏
- Rating badge shows: "Questionable"
- Warning icon shows: "الفاتورة مش واضحة — النتيجة تقريبية"

**Pass Criteria**: ✅ Partial OCR handled gracefully, AI generates commentary from limited data

---

#### Scenario 3.3: OCR Failure (Blank/Unreadable Image)

**Given**:
- User has test image: `receipt_blank.jpg` (plain white paper, no text)

**When**:
- User uploads `receipt_blank.jpg`

**Then**:
- OCR processes (2-3 seconds)
- OCR returns no data:
  - rawText: ""
  - Total: null
  - Merchant: null
- Error state displays:
  - Icon: ⚠️
  - Message: "مفيش فاتورة واضحة في الصورة — جرب صورة أوضح"
  - Retry button: "📷 جرب تاني"
- No API call to Gemini (no data to analyze)

**Pass Criteria**: ✅ OCR failure detected, user prompted to retry with better image

---

#### Scenario 3.4: AI Moderation (Content Blocked)

**Given**:
- User has valid receipt: Total 5000 EGP (unusually high for daily purchase)
- Gemini API returns safety block (offensive language detected in generated commentary)

**When**:
- User uploads receipt
- OCR succeeds: Total 5000 EGP
- AI generates commentary but Gemini blocks it (`FinishReason.SAFETY`)

**Then**:
- Fallback commentary displays (safe template):
  - "مصاريفك ماشية كويس — استمر في تسجيل كل حاجة! 📊"
- No offensive content shown
- "⚠️ نتيجة عامة" badge shows (not personalized AI)
- No rating badge (fallback has no judgment)

**Pass Criteria**: ✅ Content moderation works, safe fallback used

---

#### Scenario 3.5: Receipt History (View Past Receipts)

**Given**:
- User has 15 past receipts uploaded
- Hive cache contains last 10 receipts

**When**:
- User scrolls down on Receipt Judge card
- User taps "عرض السابقة" (View History)

**Then**:
- Bottom sheet displays last 10 receipts in reverse chronological order
- Each receipt card shows:
  - Thumbnail image
  - Merchant name (if detected)
  - Total amount
  - AI commentary (truncated to 1 line)
  - Date uploaded
- User can tap any receipt to view full details
- Swipe-to-delete enabled (soft delete, `is_deleted=true`)

**Pass Criteria**: ✅ History loads from cache, displays correctly, swipe-to-delete works

---

## User Story 4: Monthly Insights Feed (Priority: P3)

### Overview
User receives AI-generated personalized insights about spending patterns and savings opportunities.

### Test Scenarios

#### Scenario 4.1: First Monthly Insights Generation

**Given**:
- User has 30+ transactions in current month
- No insights generated yet for this month
- Gemini API is available

**When**:
- User navigates to AI Insights screen
- System auto-generates insights on screen load

**Then**:
- Loading shimmer shows "جاري توليد الرؤى..." (< 3 seconds)
- 3-5 insight cards display in vertical feed:
  1. **Savings Opportunity** (amber accent):
     - Icon: 💡
     - Title: "قلل أكل برا بـ 20%"
     - Description: "صرفت 800 ج.م على أكل برا الشهر ده — لو قللت 20% هتوفر 160 ج.م شهرياً (1920 ج.م سنوياً)."
     - Impact: "160 ج.م/شهر"
  2. **Positive Pattern** (green accent):
     - Icon: 🎯
     - Title: "بتلتزم بميزانية المواصلات"
     - Description: "ميزانيتك للمواصلات 300 ج.م وصرفت 280 ج.م بس — كده تمام! استمر."
     - Impact: "20 ج.م توفير"
  3. **Savings Opportunity**:
     - Icon: 💡
     - Title: "اشتراكات مش مستخدمة"
     - Description: "عندك نتفلكس (120 ج.م/شهر) آخر استخدام ليه من شهرين — لو ألغيته هتوفر 1440 ج.م سنوياً."
     - Impact: "120 ج.م/شهر"
- Insights stored in Supabase (for history)
- Insights cached in Hive (current month)

**Pass Criteria**: ✅ Insights generate < 3 seconds, mix of savings/positive, actionable

---

#### Scenario 4.2: Insights Refresh (Pull-to-Refresh)

**Given**:
- User has 3 insights generated yesterday
- User added 10 new transactions today

**When**:
- User pulls down on Monthly Insights feed
- User releases to trigger refresh

**Then**:
- Loading indicator shows "جاري التحديث..."
- API call to Gemini with updated transaction data
- New insights display (may replace old ones if patterns changed):
  - Example: Previous "قلل أكل برا" → Now "صرفت على أوردر كتير"
- Refresh completes < 3 seconds
- New insights saved to Supabase with new `generated_at` timestamp
- Hive cache updates

**Pass Criteria**: ✅ Refresh works, insights update based on new data

---

#### Scenario 4.3: Stale Insights (Previous Month)

**Given**:
- Today is March 5, 2026
- User has insights generated on February 28, 2026

**When**:
- User views Monthly Insights feed

**Then**:
- February insights display with "من فبراير" tag
- Accent color fades to 50% opacity (visual indicator of staleness)
- Top of feed shows prompt: "🔄 شهر جديد — حدّث الرؤى"
- User can tap "تحديث" to generate March insights
- February insights remain visible (not deleted) for historical reference

**Pass Criteria**: ✅ Stale insights visually indicated, user prompted to refresh

---

#### Scenario 4.4: No Insights (Insufficient Data)

**Given**:
- User has only 5 transactions in current month
- Not enough data for meaningful patterns

**When**:
- User views Monthly Insights feed
- System attempts to generate insights

**Then**:
- API call to Gemini with minimal data
- Gemini returns generic insight (no personalization possible)
- Fallback empty state displays:
  - Icon: 📊
  - Message: "مفيش بيانات كفاية للتحليل"
  - Subtitle: "سجل مصاريفك لمدة أسبوع وهنعرض رؤى مفيدة"
  - CTA button: "ابدأ تسجيل"
- No insight cards shown
- No API quota wasted on meaningless calls

**Pass Criteria**: ✅ Insufficient data detected, user guided to add more transactions

---

#### Scenario 4.5: Offline Insights Display

**Given**:
- User has 4 insights cached in Hive (generated yesterday)
- Device has no internet connection

**When**:
- User views Monthly Insights feed

**Then**:
- Cached insights display immediately (< 100ms)
- No loading indicator
- Insights show with "(من الكاش)" tag
- Pull-to-refresh shows error: "مفيش إنترنت — عرض الكاش"
- Insights remain interactive (tap to expand, swipe to dismiss)

**Pass Criteria**: ✅ Offline-first works, cached insights display without network

---

## Cross-Feature Test Scenarios

### Scenario X.1: Full Flow (End-to-End)

**Given**:
- New user with 2 weeks of transaction history

**When**:
- User opens AI Insights screen for first time
- Score calculates: 45/100 (needs improvement)
- User taps "Can Afford" → enters "iPhone 15" at 45000 EGP
- Result: "مش قادر دلوقتي" + 104 weeks to save
- User uploads Carrefour receipt (850 EGP)
- AI judges: "Wasteful" with commentary about expensive groceries
- User scrolls to Monthly Insights
- Sees 3 insights: 2 savings opportunities, 1 positive pattern

**Then**:
- All features work together
- User gains financial awareness from multiple angles
- No errors, smooth transitions between features
- All API calls complete < 3 seconds each

**Pass Criteria**: ✅ End-to-end flow smooth, all features function correctly

---

### Scenario X.2: Rate Limit Handling (Circuit Breaker)

**Given**:
- User has made 50 AI requests today (approaching free tier limit)
- Next request will trigger HTTP 429 (rate limit exceeded)

**When**:
- User taps "Can Afford" → enters item
- API returns 429 error
- Circuit breaker activates (60-second cooldown)

**Then**:
- Error message displays: "وصلت للحد اليومي — جرب بكره 🔄"
- Local fallback result shows (no AI explanation)
- For next 60 seconds:
  - All AI features use fallback templates (no API calls)
  - "⚠️ نتيجة تقريبية" badge shows on all features
- After 60 seconds, circuit breaker resets
- API calls resume normally

**Pass Criteria**: ✅ Circuit breaker prevents cascade failure, user still gets results

---

## Performance Benchmarks

| Feature | Success Criteria | Target | Maximum Acceptable |
|---------|-----------------|--------|-------------------|
| **Financial Health Score Load** | SC-001 | < 200ms | 500ms |
| **Can Afford Analysis** | SC-003 | < 2s | 3s |
| **Receipt OCR Processing** | SC-006 | < 3s | 5s |
| **Monthly Insights Generation** | SC-008 | < 2s | 3s |
| **UI Responsiveness** | General | 60fps | 30fps |

---

## Manual Testing Checklist

Before marking feature complete, manually test:

- [ ] All 4 user stories work as expected
- [ ] Offline mode works (Airplane mode test)
- [ ] Arabic RTL layout correct throughout
- [ ] Cairo font renders on all text
- [ ] Dark theme colors consistent (no light theme leakage)
- [ ] Animations smooth (60fps on mid-range device)
- [ ] Error states display helpful messages
- [ ] Loading states show within 100ms
- [ ] No console errors or warnings
- [ ] No memory leaks (run for 5 minutes, check DevTools)
- [ ] API calls log metrics to `ai_usage_metrics` table
- [ ] RLS enforced (cannot view other users' data)
- [ ] Soft delete works (receipts/insights)
- [ ] Cache invalidation triggers correctly

---

## Automated Test Coverage

Recommended widget tests (to be created in Phase 2):

- `financial_health_score_card_test.dart`: Score display, animation, sub-metrics
- `can_afford_card_test.dart`: Input validation, loading states, result display
- `receipt_judge_card_test.dart`: Image upload, OCR processing, commentary display
- `monthly_insights_feed_test.dart`: Insights list, refresh, empty state

Recommended unit tests:

- `financial_health_provider_test.dart`: Score calculation logic
- `ai_service_test.dart`: Retry logic, circuit breaker, fallback templates
- `ocr_service_test.dart`: Image processing, text extraction, pattern matching

---

## Phase 1 Quickstart Complete

All test scenarios documented for manual testing and future automation.

**Next**: Update agent context with Phase 0/1 artifacts, re-evaluate Constitution Check.
