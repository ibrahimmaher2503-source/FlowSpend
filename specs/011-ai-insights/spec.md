# Feature Specification: AI Financial Insights & Advisory

**Feature Branch**: `011-ai-insights`
**Created**: 2026-02-25
**Status**: Draft
**Input**: User description: "AI Insights screen with Gemini integration for affordability analysis, financial health scoring, receipt judgment, and personalized monthly insights"

## User Scenarios & Testing *(mandatory)*

### User Story 1 - View Financial Health Score (Priority: P1)

User can see their overall financial health score (0-100) with breakdown of contributing factors to understand their financial wellness at a glance.

**Why this priority**: Core value proposition - provides immediate, actionable feedback on financial behavior. Essential MVP that delivers value without requiring additional AI API calls.

**Independent Test**: User navigates to AI Insights screen and sees their financial health score calculated from existing transaction and budget data. Score displays with color-coded arc and sub-metric breakdown. Can be fully tested without external dependencies.

**Acceptance Scenarios**:

1. **Given** user has transaction history for at least 7 days, **When** they open AI Insights screen, **Then** financial health score (0-100) displays in center of circular arc with rating label (Poor <40, Fair 40-69, Good 70-84, Excellent 85-100)
2. **Given** user views score display, **When** arc animation completes, **Then** four sub-metrics are shown below: Budget Adherence (/30), Savings Rate (/30), Daily Streak (/20), Goal Progress (/20)
3. **Given** user taps "التفاصيل" (Details) button, **When** details panel opens, **Then** each sub-metric shows: icon, Arabic label, mini progress bar, and points earned with calculation explanation
4. **Given** user has insufficient data (<7 days), **When** they view score, **Then** incomplete score indicator displays with message "نحتاج بيانات أكثر - سجل معاملاتك لمدة أسبوع" (We need more data - record transactions for a week)
5. **Given** score is displayed, **When** user views it, **Then** "آخر تحديث" (Last updated) timestamp shows relative time (e.g., "منذ ساعتين" = 2 hours ago)

---

### User Story 2 - Can I Afford It Analysis (Priority: P2)

User can input an item name and price to receive AI-powered analysis on whether they can afford the purchase based on budget, income, and savings goals.

**Why this priority**: High-value AI feature that provides personalized purchase guidance. Requires Gemini API integration but delivers unique value users can't get from basic budgeting.

**Independent Test**: User enters item details, submits for analysis, receives affordability score with explanation and savings plan. Verifiable by checking API call, response parsing, and UI display of results.

**Acceptance Scenarios**:

1. **Given** user is on AI Insights screen, **When** they view "هل أقدر أشتري ده؟" (Can I afford this?) card, **Then** input fields for item name (text) and price (numpad) are displayed with placeholder "مثال: آيفون ١٥ برو ماكس"
2. **Given** user enters item name and price, **When** they tap "حلل وضعي المالي" (Analyze my financial situation), **Then** pulsing brain animation plays for 1-3 seconds during API call
3. **Given** API analysis completes successfully, **When** result loads, **Then** affordability meter animates from 0 to calculated score (0-100) with color coding: red <40 (can't afford), amber 40-69 (risky), green 70-100 (can afford)
4. **Given** meter animation completes, **When** result displays, **Then** large Arabic verdict text appears ("قدر تشتريه دلوقتي" / "مش قادر دلوقتي" / "ممكن بس خطر") with detailed explanation
5. **Given** verdict shows "can't afford", **When** user views details, **Then** system displays weeks needed to save for item based on current savings rate and personalized advice (e.g., "لو قللت مصاريف الأكل برا 20%، هتقدر تشتريه بعد 6 أسابيع")
6. **Given** analysis result is displayed, **When** user views it, **Then** "تحليل عنصر تاني" (Analyze another item) reset button appears at bottom
7. **Given** API call fails or times out (>5 seconds), **When** error occurs, **Then** error message displays with retry button: "حصل مشكلة في التحليل - جرب تاني"

---

### User Story 3 - Receipt Judge Commentary (Priority: P3)

User can upload a receipt photo to receive humorous AI-generated Arabic commentary about the purchase to encourage mindful spending through entertaining feedback.

**Why this priority**: Engagement/gamification feature that makes financial awareness fun. Nice-to-have that enhances user experience but not critical for core value.

**Independent Test**: User uploads receipt image, OCR processes it, AI generates sarcastic Arabic commentary, user views and can share. Testable independently from other features.

**Acceptance Scenarios**:

1. **Given** user is on AI Insights screen, **When** they view "قاضي الفواتير" (Receipt Judge) card, **Then** example commentary speech bubble is displayed above upload button
2. **Given** user taps "ارفع فاتورة جديدة" (Upload new receipt), **When** picker opens, **Then** user can choose between camera capture or gallery selection
3. **Given** user selects receipt image, **When** upload starts, **Then** loading indicator shows "جاري تحليل الفاتورة..." (Analyzing receipt...) while OCR and AI processing occur
4. **Given** receipt processing completes, **When** commentary is generated, **Then** AI commentary displays in Arabic speech bubble format with chat-tail pointing left (RTL)
5. **Given** commentary is displayed, **When** user views it, **Then** commentary includes: sarcastic observation about specific items/prices, emoji (e.g., 🪐☕️), and optional rating badge (Justified/Questionable/Wasteful)
6. **Given** receipt has unusually high price for common item, **When** commentary generates, **Then** AI specifically calls out the price disparity with humor (e.g., "قهوة بـ ٣٥ جنيه؟ هو البن ده مزروع في المريخ ولا إيه؟")
7. **Given** commentary is displayed, **When** user taps share icon, **Then** share sheet opens with commentary text and receipt preview for social media sharing
8. **Given** OCR fails to read receipt, **When** error occurs, **Then** message shows "مش قادر أقرا الفاتورة - جرب صورة أوضح"

---

### User Story 4 - Monthly Insights Feed (Priority: P3)

User receives AI-generated personalized insights about spending patterns, savings opportunities, and positive behavior changes each month.

**Why this priority**: Proactive guidance that increases engagement and provides actionable advice. Enhances long-term value but not essential for initial user experience.

**Independent Test**: System generates insights based on transaction patterns, user views feed with different insight types, insights are actionable and relevant. Can be tested by simulating transaction patterns and validating insight generation logic.

**Acceptance Scenarios**:

1. **Given** user has transaction data for at least 30 days, **When** they scroll to "رؤى شهرية ذكية" (Smart Monthly Insights) section, **Then** scrollable list of insight cards is displayed
2. **Given** insights feed loads, **When** insights are generated, **Then** two types of cards appear: yellow-accented "فرصة توفير" (Savings Opportunity) and purple-accented "نمط إنفاق إيجابي" (Positive Spending Pattern)
3. **Given** savings opportunity insight is displayed, **When** user views card, **Then** it shows: icon (💡 lightbulb), title, pattern detected (e.g., "لاحظت إنك بتطلب أكل ٥ مرات في الأسبوع"), calculated savings potential (e.g., "لو طبخت مرتين بس، هتوفر حوالي ٨٠٠ جنيه شهرياً"), and actionable suggestion
4. **Given** positive pattern insight is displayed, **When** user views card, **Then** it shows: icon (📈 trending up), title, behavior recognition, percentage improvement (e.g., "مصاريف المواصلات قلت بنسبة ١٥٪"), and motivational message (e.g., "عاش يا بطل! 🚌")
5. **Given** user has less than 30 days of data, **When** they view insights section, **Then** message displays "هنبدأ نديك رؤى شهرية بعد ٣٠ يوم من استخدامك للتطبيق"
6. **Given** insights are more than 7 days old, **When** user views feed, **Then** "تحديث الرؤى" (Refresh insights) button appears to trigger new AI generation
7. **Given** AI insight generation fails, **When** error occurs, **Then** cached/previous insights display with stale indicator and retry option

---

### Edge Cases

- **What happens when user has no internet connection?** Score displays using cached calculation (refreshed every 2 hours), Can Afford and Receipt Judge features show offline message "تحتاج اتصال بالإنترنت لاستخدام هذه الميزة", Monthly Insights show last cached version with stale indicator
- **What happens when Gemini API rate limit is reached?** User sees friendly message "الخدمة مشغولة دلوقتي - جرب بعد شوية" with countdown timer (5 minutes), request is queued for retry, or fallback to rule-based analysis for Can Afford
- **What happens when user enters extremely large amount (>EGP 10,000,000)?** System formats with M suffix (e.g., "10.5M ج.م"), affordability analysis proceeds normally but likely returns "can't afford" verdict with multi-year savings plan
- **What happens when OCR can't detect any numbers on receipt?** Receipt Judge generates commentary based on visible items/text only, or shows humorous fallback: "الفاتورة دي واضح إنها محسوبة بالحبر السري 🕵️"
- **What happens when user has exactly 7 days of data (minimum threshold)?** System displays score with disclaimer "لسه بنتعلم عن عاداتك المالية - الدقة هتتحسن مع الوقت"
- **What happens when user's savings rate is negative (spending > income)?** Savings Rate sub-metric shows 0/30 points, Can Afford analysis emphasizes need to reduce spending before new purchases
- **What happens when streak days exceeds 30?** Streak score maxes out at 20/20 points, but actual streak count continues incrementing for gamification purposes
- **What happens when user uploads non-receipt image (e.g., selfie)?** OCR detects no receipt-like structure, shows error "مش شبه فاتورة - تأكد إنك رفعت صورة الفاتورة الصح"
- **What happens when AI generates inappropriate/offensive commentary?** Content moderation filter catches inappropriate language, regenerates commentary with safer parameters, or uses pre-approved template
- **What happens when monthly insights are all negative (only showing overspending)?** System includes at least one positive insight even if small (e.g., "استخدمت التطبيق ٢٠ يوم متتالية - دي بداية قوية!") to avoid demotivation

## Requirements *(mandatory)*

### Functional Requirements

- **FR-001**: System MUST calculate financial health score (0-100) from four sub-metrics with specified weights: Budget Adherence (30%), Savings Rate (30%), Daily Streak (20%), Goal Progress (20%)
- **FR-002**: System MUST calculate Budget Adherence score as (number of categories within budget / total active categories) * 30 points
- **FR-003**: System MUST calculate Savings Rate score as ((monthly income - monthly expenses) / monthly income) * 30 points, clamped to 0-30
- **FR-004**: System MUST calculate Streak Score as min(daily_streak_days / 30, 1.0) * 20 points
- **FR-005**: System MUST calculate Goal Progress score as (average percentage of all active goals completed) * 20 points
- **FR-006**: System MUST display score with animated circular arc that animates from 0 to calculated value over 1 second
- **FR-007**: System MUST apply color coding to score arc: red for <40, amber for 40-69, green for 70-100
- **FR-008**: System MUST display rating label based on score: "ضعيف" (Poor) <40, "متوسط" (Fair) 40-69, "جيد" (Good) 70-84, "ممتاز" (Excellent) 85-100
- **FR-009**: System MUST refresh financial health score calculation every 2 hours while app is active, or when new transaction is added
- **FR-010**: System MUST display "آخر تحديث" (Last updated) timestamp in relative format: "الآن" (now), "منذ X دقيقة/ساعة/يوم"
- **FR-011**: System MUST show incomplete score indicator when user has less than 7 days of transaction history
- **FR-012**: Can Afford feature MUST accept item name (required, max 100 characters) and price (required, numeric, positive value)
- **FR-013**: System MUST validate Can Afford inputs: name not empty, price is valid number > 0
- **FR-014**: System MUST call Gemini API with user context including: current wallet balances, monthly budget limits, last 3 months transaction history, active savings goals, monthly income average
- **FR-015**: System MUST timeout Gemini API call after 5 seconds and show retry option
- **FR-016**: Can Afford analysis MUST return affordability score (0-100) with color-coded verdict: <40 red "مش قادر دلوقتي", 40-69 amber "ممكن بس خطر", 70-100 green "قدر تشتريه دلوقتي"
- **FR-017**: Can Afford result MUST include detailed explanation in Arabic with: current budget status, weeks/months needed to save (if can't afford), specific spending reduction suggestions
- **FR-018**: System MUST display pulsing brain animation during AI processing
- **FR-019**: System MUST provide reset button to analyze another item, clearing previous results
- **FR-020**: Receipt Judge MUST support image upload via camera capture or gallery selection
- **FR-021**: System MUST compress uploaded receipt images to max 2MB before processing
- **FR-022**: System MUST perform OCR on receipt image to extract: item names, prices, total amount, merchant name (if visible)
- **FR-023**: System MUST call Gemini API with OCR results and user spending patterns context to generate Arabic commentary
- **FR-024**: Receipt commentary MUST be in Arabic, include humor/sarcasm, reference specific items or prices, and include relevant emoji
- **FR-025**: System MUST apply content moderation to AI-generated commentary to filter offensive language
- **FR-026**: Receipt Judge result MUST display commentary in speech bubble format with left-pointing tail (RTL layout)
- **FR-027**: System MUST provide share functionality to export commentary and receipt preview for social media
- **FR-028**: Monthly Insights MUST generate when user has at least 30 days of transaction data
- **FR-029**: System MUST generate two types of insights: "فرصة توفير" (Savings Opportunity) with yellow accent, "نمط إنفاق إيجابي" (Positive Pattern) with purple accent
- **FR-030**: Each insight card MUST include: icon, title in bold, detailed description in Arabic, date generated
- **FR-031**: Savings opportunity insights MUST include: pattern detected, calculated savings amount per month, actionable suggestion
- **FR-032**: Positive pattern insights MUST include: behavior recognized, percentage improvement, motivational message
- **FR-033**: System MUST generate at least 2 insights per month, maximum 10, prioritized by impact (savings amount or improvement percentage)
- **FR-034**: System MUST refresh monthly insights on first day of each month or when user manually requests refresh (if >7 days old)
- **FR-035**: System MUST cache last generated insights for offline viewing
- **FR-036**: System MUST handle API failures gracefully with user-friendly Arabic error messages and retry options
- **FR-037**: System MUST log all AI API calls for usage tracking and billing purposes (without logging sensitive user data)
- **FR-038**: System MUST require GEMINI_API_KEY configuration in environment variables before enabling AI features
- **FR-039**: System MUST disable Can Afford, Receipt Judge, and Monthly Insights features when offline, but keep Financial Health Score functional

### Key Entities

- **Financial Health Score**: User's overall financial wellness rating (0-100) calculated from sub-metrics. Attributes: score value, sub-metrics (budget_adherence, savings_rate, streak_score, goal_progress), last_calculated_at timestamp, rating label
- **Can Afford Analysis**: AI-generated affordability assessment for specific purchase. Attributes: item_name, item_price, affordability_score (0-100), verdict, detailed_explanation, weeks_to_save, generated_at timestamp, user_id
- **Receipt Commentary**: AI-generated humorous judgment on uploaded receipt. Attributes: receipt_image_url, ocr_extracted_data (items, prices, total, merchant), ai_commentary, emoji_used, rating_badge, generated_at timestamp, user_id
- **Monthly Insight**: AI-generated financial observation or recommendation. Attributes: insight_type (savings_opportunity | positive_pattern), title, description, calculated_impact (savings amount or improvement %), icon, accent_color, generated_at timestamp, user_id
- **AI Usage Metrics**: Tracking for API call monitoring. Attributes: feature_type (can_afford | receipt_judge | monthly_insights), api_call_count, tokens_used, response_time_ms, success_status, error_type (if failed), timestamp, user_id

## Success Criteria *(mandatory)*

### Measurable Outcomes

- **SC-001**: Financial Health Score displays within 500ms of screen load on mid-range Android devices
- **SC-002**: Score arc animation completes smoothly at 60fps without frame drops on target devices
- **SC-003**: 80% of Can Afford analyses complete within 3 seconds from button press to result display
- **SC-004**: Can Afford predictions align with user's actual affordability within 15% margin
- **SC-005**: Users perform Can Afford analysis at least once per week (averaged across active users)
- **SC-006**: 60% of users tap "التفاصيل" to view Financial Health Score breakdown within first week
- **SC-007**: Receipt Judge generates shareable commentary for 40% of uploaded receipts
- **SC-008**: OCR successfully extracts at least total amount from 85% of uploaded receipts
- **SC-009**: Monthly Insights identify spending patterns with 80% relevance (based on user feedback)
- **SC-010**: Zero crashes occur from AI feature usage across 10,000 screen views
- **SC-011**: Gemini API rate limiting affects less than 5% of user requests during normal usage
- **SC-012**: All AI-generated content passes content moderation (0% inappropriate commentary)
- **SC-013**: Users engage with Monthly Insights at rate of 50% or higher
- **SC-014**: App remains responsive during AI processing in background
- **SC-015**: Error recovery (retry after API failure) succeeds on first retry for 90% of failed requests

## Assumptions *(if applicable)*

- **A-001**: Gemini API key is properly configured in environment variables before deployment
- **A-002**: Gemini API supports Arabic language input and output with high quality
- **A-003**: Users have stable internet connection for AI features (WiFi or 4G with >512 kbps)
- **A-004**: Transaction data is already structured and available (wallet balances, categories, amounts, timestamps)
- **A-005**: OCR service can handle Arabic and English text on receipts (mixed language)
- **A-006**: Receipt images are reasonably clear (not blurry or torn) for OCR accuracy
- **A-007**: Animation assets are included in app bundle (no external loading)
- **A-008**: Gemini API free tier or configured billing supports expected usage volume (estimate: 10 requests/user/month for 1000 active users)
- **A-009**: Content moderation for Arabic text is available either via Gemini safety settings or custom filter
- **A-010**: Users have granted necessary permissions for camera/gallery access (handled by OS permission system)
- **A-011**: Financial Health Score calculation logic is deterministic and reproducible (same inputs = same score)
- **A-012**: Monthly insights generation is non-blocking (runs in background without freezing UI)
- **A-013**: Caching strategy for score and insights fits within app storage limits (estimated 1MB per user for cached data)
- **A-014**: RTL (right-to-left) layout is properly configured for Arabic UI throughout the app
- **A-015**: Design includes all required animation files and they are properly licensed for commercial use
