# FlowSpend — Implementation Tasks
# Send each task block to AI individually for implementation

---

## HOW TO USE
# 1. Copy a task block
# 2. Paste it to AI with this prefix:
#    "You are implementing FlowSpend, a Flutter personal finance app.
#     Tech stack: Flutter + Riverpod + Supabase + Hive + GoRouter + Cairo font.
#     Here is the task:"
# 3. After each task, mark it [x] done

---

## TASK STATUS LEGEND
# [ ] = not started
# [~] = in progress
# [x] = done
# [!] = blocked

---
---

## PHASE 1 — PROJECT SETUP & CORE

---

### TASK-001 [x]
**Title:** Project initialization & pubspec.yaml
**Files:** pubspec.yaml, analysis_options.yaml, .gitignore, .env.example
**Details:**
- Full pubspec.yaml with all dependencies (as listed in docs)
- analysis_options.yaml with strict linting rules
- .gitignore covering Flutter, Dart, .env, build files
- .env.example with placeholder keys:
  SUPABASE_URL, SUPABASE_ANON_KEY, GEMINI_API_KEY, GOLD_API_KEY, EXCHANGE_RATE_API_KEY

---

### TASK-002 [x]
**Title:** App constants — colors, text styles, spacing
**Files:**
- lib/core/constants/app_colors.dart
- lib/core/constants/app_text_styles.dart
- lib/core/constants/app_spacing.dart
- lib/core/constants/app_radius.dart
- lib/core/constants/app_shadows.dart
- lib/core/constants/app_assets.dart
**Details:**
Colors:
  background: #0F0E1A, surface: #1A1830, surfaceElevated: #231F42
  primary: #6C63FF, primaryLight: #8B85FF, secondary: #2DD4BF
  accent: #F59E0B, success: #10B981, danger: #EF4444
  textPrimary: #FFFFFF, textSecondary: #9CA3AF, textMuted: #4B5563
  divider: #2D2A4A, gold: #D4AF37
Text styles all using Cairo font, sizes as per design doc.
Spacing: xs=4, sm=8, md=16, lg=24, xl=32, xxl=48
Radius: sm=8, md=12, lg=16, xl=20, full=100
Shadows: card shadow, glow shadow (purple), none

---

### TASK-003 [x]
**Title:** App theme (dark)
**Files:**
- lib/core/theme/app_theme.dart
- lib/core/theme/app_dark_theme.dart
**Details:**
- Full ThemeData dark
- ColorScheme matching app colors
- TextTheme using Cairo at all sizes
- Card theme, Input decoration theme, Button themes, AppBar theme
- BottomNavigationBar theme
- All using constants from TASK-002

---

### TASK-004 [x]
**Title:** All enums
**Files:** lib/core/enums/ (one file per enum)
**Details:**
- transaction_type.dart:    expense, income, transfer
- wallet_type.dart:         cash, bank, mobile_wallet
- category_type.dart:       expense, income
- mood_type.dart:           happy, normal, stressed, tired
- transaction_source.dart:  manual, sms, voice, recurring, api, ocr
- asset_type.dart:          hardware, gold, real_estate, other
- billing_cycle.dart:       monthly, yearly
- frequency_type.dart:      daily, weekly, monthly, yearly
- impulse_decision.dart:    bought, resisted, pending
Each enum: add toJson(), fromJson(), toArabicLabel(), color getter

---

### TASK-005 [x]
**Title:** Core extensions
**Files:** lib/core/extensions/
**Details:**
- date_extensions.dart:
    isToday(), isYesterday(), isThisMonth(), isThisWeek()
    toArabicDate() → "الثلاثاء، ٢٠ يناير"
    toMonthYear() → "يناير ٢٠٢٥"
    dayOfMonthAr() → "٢٠"
- num_extensions.dart:
    toCurrency() → "١٢,٤٥٠ ج.م"
    toArabicNum() → converts 123 → ١٢٣
    toCompact() → "١٢.٤ ألف"
    isPositive, isNegative
- string_extensions.dart:
    capitalize(), isArabic, isNullOrEmpty
- context_extensions.dart:
    theme, colorScheme, textTheme, screenWidth, screenHeight
    showSnackbar(), showBottomSheet(), pop(), pushNamed()

---

### TASK-006 [x]
**Title:** Error handling
**Files:**
- lib/core/errors/app_exception.dart
- lib/core/errors/failure.dart
- lib/core/errors/error_handler.dart
**Details:**
- AppException: NetworkException, AuthException, DatabaseException, ParseException
- Failure sealed class: NetworkFailure, ServerFailure, CacheFailure, UnknownFailure
- ErrorHandler: static handle(e) → Failure, static message(Failure) → Arabic string

---

### TASK-007 [x]
**Title:** App config & environment
**Files:**
- lib/core/config/app_config.dart
- lib/core/config/supabase_config.dart
- lib/core/config/hive_config.dart
**Details:**
- AppConfig: loads from .env, exposes static getters
- SupabaseConfig: url, anonKey, static init()
- HiveConfig: box names as constants, static init() that registers all adapters
  Box names: transactions, wallets, categories, syncQueue, settings

---

### TASK-008 [x]
**Title:** GoRouter setup
**Files:**
- lib/core/router/app_router.dart
- lib/core/router/app_routes.dart
- lib/core/router/route_guards.dart
**Details:**
- AppRoutes: all route name constants as static strings
- Route guards: redirect to /login if not authenticated, /onboarding if not onboarded
- Full GoRouter with all routes (shell route for bottom nav)
- Named routes for all screens listed in project structure
- Transitions: fade + slide up

---

---

## PHASE 2 — DATA LAYER

---

### TASK-009 [ ]
**Title:** All Freezed data models
**Files:** lib/data/models/ (one file per model)
**Details:**
Create Freezed + JsonSerializable models for:
- ProfileModel: id, fullName, avatarUrl, salary, salaryDate, monthlyLimit,
  defaultCurrency, financeScore, streakDays, lastStreakDate,
  includeDepreciation, privacyMode, onboardingDone, createdAt
- WalletModel: id, userId, name, nameAr, balance, type(WalletType),
  icon, color, isHidden, isActive, sortOrder, createdAt
- CategoryModel: id, userId, name, nameAr, icon, color, type(CategoryType),
  monthlyBudget, isSystem, sortOrder
- TransactionModel: all fields from schema including all FK ids and meta fields
- SubscriptionModel: all fields from schema
- InstallmentModel: all fields from schema
- AssetModel: all fields from schema
- SavingsGoalModel: all fields from schema
- RecurringTransactionModel: all fields from schema
- ShoppingItemModel: all fields from schema
- ImpulseBuyModel: all fields from schema
- NetWorthModel: cashTotal, assetTotal, savingsTotal, remainingDebt, netWorth
Each model: fromJson(), toJson(), copyWith(), fromMap() helper

---

### TASK-010 [ ]
**Title:** Hive local models
**Files:** lib/data/hive/
**Details:**
- HiveTransaction: mirrors TransactionModel, HiveType(0)
- HiveWallet: mirrors WalletModel, HiveType(1)
- HiveCategory: mirrors CategoryModel, HiveType(2)
- HiveSyncQueueItem: HiveType(3)
  Fields: id(String), table(String), operation(String: insert/update/delete),
          payload(String: jsonEncoded), createdAt(DateTime), retryCount(int)
Register all adapters in HiveConfig

---

### TASK-011 [ ]
**Title:** Supabase client singleton
**Files:** lib/data/supabase_client.dart
**Details:**
- SupabaseClientProvider: Riverpod provider exposing SupabaseClient
- Helper methods:
    currentUserId → String
    isAuthenticated → bool
    supabase → SupabaseClient (static shortcut)

---

### TASK-012 [ ]
**Title:** Remote datasources
**Files:** lib/data/datasources/remote/
**Details:**
Create one datasource per feature, each:
- transaction_remote_ds.dart:
    getAll(userId, {dateFrom, dateTo, categoryId, type, projectTag}) → List<TransactionModel>
    getById(id) → TransactionModel
    insert(TransactionModel) → TransactionModel
    update(TransactionModel) → TransactionModel
    softDelete(id) → void
    getMonthlySummary(userId, month) → Map
    getCategorySpending(userId, month) → List
- wallet_remote_ds.dart: CRUD + updateBalance()
- category_remote_ds.dart: CRUD
- profile_remote_ds.dart: get(), update(), updateFinanceScore()
- subscription_remote_ds.dart: CRUD + getUpcoming(days)
- installment_remote_ds.dart: CRUD + getActive()
- asset_remote_ds.dart: CRUD + updateMarketValue()
- savings_goal_remote_ds.dart: CRUD + contribute(id, amount)
- shopping_list_remote_ds.dart: CRUD + markPurchased(id, actualPrice)
- impulse_buy_remote_ds.dart: CRUD + decide(id, decision)

---

### TASK-013 [ ]
**Title:** Local datasources
**Files:** lib/data/datasources/local/
**Details:**
- transaction_local_ds.dart:
    getAll() → List<HiveTransaction>
    insert(HiveTransaction) → void
    update(HiveTransaction) → void
    delete(id) → void
    getByDateRange(from, to) → List<HiveTransaction>
- wallet_local_ds.dart: get/insert/update/delete
- sync_queue_ds.dart:
    addToQueue(HiveSyncQueueItem) → void
    getAll() → List<HiveSyncQueueItem>
    remove(id) → void
    clear() → void
    getPending() → List<HiveSyncQueueItem>

---

### TASK-014 [ ]
**Title:** Repositories
**Files:** lib/data/repositories/
**Details:**
Each repository: abstract class + implementation
Offline-first pattern:
  - Read: return Hive cache first, then fetch Supabase in background
  - Write: write Hive immediately, add to sync queue, attempt Supabase
  - On connectivity: drain sync queue

- transaction_repository.dart
- wallet_repository.dart
- category_repository.dart
- profile_repository.dart
- subscription_repository.dart
- installment_repository.dart
- asset_repository.dart
- savings_goal_repository.dart
- shopping_list_repository.dart
- impulse_buy_repository.dart
- analytics_repository.dart:
    getMonthlySummary(), getCategoryBreakdown(), getProjectSummary(),
    getNetWorth(), getDailySpending(month), getSubscriptionCosts()
- ai_repository.dart:
    getMonthlyInsights(), canAffordAnalysis(item, price),
    judgeReceipt(imageBase64), generateMonthlyRecap()

---

---

## PHASE 3 — SERVICES

---

### TASK-015 [ ]
**Title:** Sync service (Offline → Supabase)
**Files:** lib/services/sync_service.dart
**Details:**
- SyncService class with:
    init() → listen to connectivity changes
    syncNow() → drain sync queue to Supabase
    _processQueueItem(item) → route to correct datasource
    syncAll() → full re-sync all tables for current user
- Riverpod provider: syncServiceProvider
- Runs automatically when app goes back online

---

### TASK-016 [ ]
**Title:** SMS parser service
**Files:** lib/services/sms_parser_service.dart
**Details:**
- Request READ_SMS permission
- SmsParserService:
    requestPermission() → bool
    fetchUnparsedSms() → List<RawSms>
    parseTransaction(sms) → TransactionModel?
- Regex patterns for:
    CIB: extract amount, merchant, date
    Banque Misr: extract amount, merchant
    NBE: extract amount
    Vodafone Cash: extract amount, sender/receiver
    Instapay: extract amount, reference
- parsedSource = TransactionSource.sms
- Store raw_sms text in transaction
- Return null if SMS doesn't match any pattern

---

### TASK-017 [ ]
**Title:** Notification service
**Files:** lib/services/notification_service.dart
**Details:**
- NotificationService:
    init() → setup flutter_local_notifications
    requestPermission() → bool
    scheduleInstallmentReminder(installment)
    scheduleSubscriptionReminder(subscription)
    showBudgetWarning(category, percentage)
    showWeeklyDigest(summary)
    showDailyInsight(insight)
    showStreakMilestone(days)
    cancelAll(), cancelById(id)
- Notification channels:
    bills (high priority), insights (low), streak (default)
- Max 2 notifications per day rule

---

### TASK-018 [ ]
**Title:** Geo service
**Files:** lib/services/geo_service.dart
**Details:**
- GeoService:
    requestPermission() → bool
    getCurrentPosition() → Position?
    checkNearbyKnownLocation(position) → KnownLocationModel?
    saveLocation(name, position, categoryId) → void
    distance(pos1, pos2) → double (meters)
- Suggestion logic:
    On AddTransaction open → check if within 50m of known location
    If yes → return suggested category
    After transaction saved at new location → ask user to save it

---

### TASK-019 [ ]
**Title:** OCR service
**Files:** lib/services/ocr_service.dart
**Details:**
- OcrService:
    scanFromCamera() → String? (raw text)
    scanFromImage(File) → String? (raw text)
    parseAmount(text) → double?
    parseDate(text) → DateTime?
    parseMerchant(text) → String?
- Uses google_mlkit_text_recognition
- parseAmount: regex for EGP amounts, numbers with decimal

---

### TASK-020 [ ]
**Title:** Voice service
**Files:** lib/services/voice_service.dart
**Details:**
- VoiceService:
    init() → bool
    startListening(onResult) → void
    stopListening() → void
    parseVoiceInput(text) → VoiceParseResult
- VoiceParseResult: amount, description, categoryHint
- Arabic NLP patterns:
    "صرفت [amount] على/في [description]"
    "دفعت [amount] [description]"
    "اشتريت [description] بـ/ب [amount]"
- Number words to digits:
    عشرة=10, عشرين=20, خمسين=50, مية=100, ميتين=200, etc.

---

### TASK-021 [ ]
**Title:** Gold price & exchange rate services
**Files:**
- lib/services/gold_price_service.dart
- lib/services/exchange_rate_service.dart
**Details:**
gold_price_service.dart:
    fetchGoldPriceEGP() → double (price per gram in EGP)
    getCachedPrice() → double?
    lastUpdateTime() → DateTime?
    Cache in Hive, refresh max once per day

exchange_rate_service.dart:
    fetchRates() → Map<String, double> (USD, EUR to EGP)
    convert(amount, fromCurrency, toCurrency) → double
    Cache in Hive, refresh daily

---

### TASK-022 [ ]
**Title:** Export service
**Files:** lib/services/export_service.dart
**Details:**
- ExportService:
    exportToPdf(transactions, dateRange) → File
    exportToExcel(transactions, dateRange) → File (use csv or simple xlsx)
    shareFile(file) → void
- PDF report includes:
    Header: FlowSpend logo + date range
    Summary table: income, expenses, savings
    Category breakdown table
    Transaction list (date, description, category, amount)
    Footer: generated date

---

### TASK-023 [ ]
**Title:** AI service (Gemini)
**Files:** lib/services/ai_service.dart
**Details:**
- AiService:
    getMonthlyInsights(summary) → List<String>
    canAffordAnalysis(itemName, price, netWorth, monthlyExpenses) → AffordabilityResult
    judgeReceipt(transactions) → String (sarcastic/encouraging comment)
    generateMonthlyRecap(monthData) → MonthlyRecapData
- AffordabilityResult: canAfford(bool), score(int), advice(String), weeksNeeded(int?)
- MonthlyRecapData: headline, topCategory, savingsStatement, vsLastMonth, shareableText
- All prompts in Arabic, responses in Arabic
- Error fallback: return default Arabic message if API fails

---

### TASK-024 [ ]
**Title:** Background service
**Files:** lib/services/background_service.dart
**Details:**
- WorkManager tasks:
    "sms_sync": runs every 30 min, calls SmsParserService
    "recurring_check": runs daily at 8am, adds due recurring transactions
    "subscription_reminder": runs daily, checks upcoming renewals
    "installment_reminder": runs daily, checks upcoming installments
    "sync_queue": runs every 15 min when online
    "gold_rate_update": runs daily
- All tasks must be idempotent
- registerAllTasks() called in main.dart

---

---

## PHASE 4 — SHARED WIDGETS

---

### TASK-025 [ ]
**Title:** Base card widgets
**Files:** lib/shared/widgets/
**Details:**
- app_card.dart:
    AppCard({child, padding, onTap, color, borderColor, borderRadius})
    Uses surface color, border, shadow from constants
- glass_card.dart:
    GlassCard({child, padding, onTap, glowColor})
    rgba(primary, 0.08) bg + blur effect + rgba(primary, 0.2) border
- section_header.dart:
    SectionHeader({title, actionLabel, onAction})
    Title in SemiBold + optional "عرض الكل" link

---

### TASK-026 [ ]
**Title:** Button widgets
**Files:** lib/shared/widgets/
**Details:**
- gradient_button.dart:
    GradientButton({label, onTap, isLoading, icon})
    gradient #6C63FF → #4F46E5, radius 14, height 52
    Loading state: CircularProgressIndicator in white
- icon_button_circle.dart:
    AppIconButton({icon, onTap, color, size=44})
    Circular, surface color background
- app_bottom_sheet.dart:
    Base wrapper: drag handle + rounded top 24 + padding
    showAppBottomSheet(context, child, title)

---

### TASK-027 [ ]
**Title:** Amount & category display widgets
**Files:** lib/shared/widgets/
**Details:**
- amount_display.dart:
    AmountDisplay({amount, type, size, showSign, showCurrency})
    Colors: income=secondary, expense=danger, transfer=textSecondary
    Format using num_extensions
- category_icon.dart:
    CategoryIcon({icon, color, size=40})
    Rounded square (radius 12) with 15% opacity background of category color
    Icon/emoji centered
- tag_chip.dart:
    TagChip({label, color, icon, onTap})
    Pill shape, 15% opacity background, small text

---

### TASK-028 [ ]
**Title:** Loading, empty state & error widgets
**Files:** lib/shared/widgets/
**Details:**
- loading_shimmer.dart:
    ShimmerList({itemCount}) → shimmer placeholders
    ShimmerCard() → single card placeholder
    Uses shimmer package with surface/surfaceElevated colors
- empty_state.dart:
    EmptyState({imagePath, title, subtitle, actionLabel, onAction})
    SVG illustration + Arabic text + optional button
- app_error_widget.dart:
    AppErrorWidget({message, onRetry})
    Error icon + Arabic message + retry button

---

### TASK-029 [ ]
**Title:** Progress bar & circular progress
**Files:** lib/shared/widgets/
**Details:**
- progress_bar.dart:
    AppProgressBar({value, height=8, showLabel, warningAt=0.8})
    value: 0.0 to 1.0+
    Color: success(<60%) → accent(60-80%) → danger(>80%)
    Gradient fill, rounded track
    if value > 1.0: shows "تجاوزت الحد" in red
- circular_progress.dart:
    CircularProgress({value, size, strokeWidth, child, color})
    Animated arc progress indicator
    Optional child widget in center

---

### TASK-030 [ ]
**Title:** Numpad & month picker
**Files:** lib/shared/widgets/
**Details:**
- numpad.dart:
    AppNumpad({onInput, onDelete, onDecimal, onDone})
    Custom numeric keyboard (1-9, 0, ., ⌫, ✓)
    Dark surface color, tap highlight
- month_picker.dart:
    MonthPicker({selectedMonth, onChanged})
    "< يناير ٢٠٢٥ >" with left/right arrows
    Tap month → full month picker dialog
- privacy_blur.dart:
    PrivacyBlur({child, isBlurred})
    Wraps any widget, applies blur filter when privacy mode on
    Tap to reveal temporarily

---

### TASK-031 [ ]
**Title:** App scaffold with bottom navigation
**Files:** lib/shared/widgets/app_scaffold.dart
**Details:**
- AppScaffold({body, currentIndex, onTabChanged})
- 5 tabs: Home(🏠) / Transactions(💳) / Analytics(📊) / Manage(⚙️) / Settings(👤)
- Bottom nav: #0F0E1A bg, top border divider, active #6C63FF
- Active indicator: small pill/dot under icon
- FAB positioned above bottom nav (expandable, see TASK-032)

---

### TASK-032 [ ]
**Title:** Expandable FAB
**Files:** lib/shared/widgets/app_fab.dart
**Details:**
- AppFab
- Default state: gradient circular FAB (+), subtle purple glow
- On tap: rotates 45°, expands 3 sub-buttons with labels:
    💸 مصروف (opens AddTransaction with expense preselected)
    💰 دخل (opens AddTransaction with income preselected)
    📷 مسح فاتورة (opens OCR camera)
- Sub-buttons animate in with stagger fan-out
- Tap outside or tap again → collapses

---

### TASK-033 [ ]
**Title:** Animations
**Files:** lib/shared/animations/
**Details:**
- fade_slide_transition.dart:
    FadeSlideTransition({child, delay, offset})
    Fades in + slides up simultaneously
- count_up_animation.dart:
    CountUpAnimation({end, duration, style, prefix, suffix})
    Animates number from 0 to end
- confetti_overlay.dart:
    ConfettiOverlay({isPlaying})
    Full-screen confetti using confetti package (add to pubspec)
- lottie_player.dart:
    LottiePlayer({assetPath, width, height, repeat, autoPlay, onComplete})
    Reusable Lottie wrapper

---

---

## PHASE 5 — FEATURES

---

### TASK-034 [ ]
**Title:** Auth — Login screen
**Files:** lib/features/auth/
**Details:**
- login_screen.dart:
    Full dark screen, centered FlowSpend logo + tagline
    "تسجيل الدخول بـ Google" button with Google icon
    Privacy note at bottom: "بياناتك محمية ومشفرة"
- auth_provider.dart (Riverpod):
    authStateProvider: stream from Supabase auth
    signInWithGoogle() → void
    signOut() → void
    currentUser getter
- google_sign_in_button.dart:
    Styled button with Google logo + Arabic label

---

### TASK-035 [ ]
**Title:** Onboarding — 3-step flow
**Files:** lib/features/onboarding/
**Details:**
- onboarding_screen.dart:
    PageView with 3 slides + dot indicator + skip button
    Slide 1: illustration + welcome text
    Slide 2: auto-import illustration + description
    Slide 3: setup form (salary input + salary day picker + first goal)
- onboarding_provider.dart:
    currentStep, salary, salaryDate, firstGoal
    completeOnboarding() → saves to profile + sets onboardingDone=true
- salary_input_step.dart: large number input with EGP label
- goal_picker_step.dart: chips: سفر / موبايل / طوارئ / تاني (custom text)

---

### TASK-036 [ ]
**Title:** Home screen — Dashboard
**Files:** lib/features/home/
**Details:**
- home_screen.dart: SliverScrollView with all widgets below
- home_provider.dart:
    Fetches: net worth, monthly summary, budget health,
    upcoming bills (next 7 days), recent transactions (last 5),
    geo suggestion, streak
- net_worth_card.dart:
    Glassmorphism card, privacy mode support (blur amounts)
    Animated count-up on load, 3 sub-pills (assets/debt/cash)
- quick_actions_row.dart: 4 icon buttons (add/scan/voice/shopping)
- spending_trend_chart.dart: 7-day line chart using fl_chart, teal color
- budget_health_card.dart: overall budget bar + % text
- upcoming_bills_list.dart: horizontal scroll, compact cards
- recent_transactions_list.dart: last 5, "عرض الكل" button
- geo_suggestion_banner.dart: conditional teal banner
- alert_banner.dart: conditional amber banner for upcoming bills

---

### TASK-037 [ ]
**Title:** Transactions screen
**Files:** lib/features/transactions/
**Details:**
- transactions_screen.dart:
    Grouped list by date, lazy loading (pagination: 20 per page)
    Date group header: date label + daily total
    Filter chips row (scrollable): الكل/اليوم/الأسبوع/الشهر + categories
    Search bar (slides down on icon tap)
- transactions_provider.dart:
    Riverpod: filtered, grouped transactions
    filters: dateRange, categoryId, type, projectTag, searchQuery
- transaction_list_item.dart:
    Category icon (40x40) + description + chips row + amount + time
    Swipe left: red delete zone (soft delete)
    Swipe right: teal "تمت التسوية" (if reimbursable)
- transaction_detail_screen.dart:
    All transaction fields displayed
    Edit button → opens AddTransaction prefilled
    Receipt image if exists
    Delete button (with confirmation)

---

### TASK-038 [ ]
**Title:** Add transaction bottom sheet
**Files:** lib/features/add_transaction/
**Details:**
- add_transaction_sheet.dart:
    Bottom sheet (draggable, full height option)
    type_toggle_pills: expense/income/transfer tabs
    amount_input: centered, giant, Cairo Bold 48sp, color by type
    Taps numpad (TASK-030)
    description text field
    options_row: icons for category/date/wallet/project/receipt/recurring
- add_transaction_provider.dart:
    form state: type, amount, description, categoryId, walletId,
    date, projectTag, isReimbursable, subscriptionId, installmentId,
    recurringConfig, receiptFile, mood
    submit() → calls repository, updates wallet balance
    loadGeoSuggestion() → checks nearby location
- category_picker_sheet.dart:
    Grid 4 columns, all user categories + "إضافة تصنيف" button
    Selected category: highlighted border
- wallet_picker_sheet.dart: list of wallets with balances
- project_tag_picker.dart: existing tags + add new chip
- recurring_options_sheet.dart:
    Toggle: enable recurring
    Frequency picker (daily/weekly/monthly/yearly)
    Day of month picker
    Auto-add toggle
- reimbursable_toggle.dart:
    Switch + "مدفوعة لـ" text field (person name)

---

### TASK-039 [ ]
**Title:** Analytics screen
**Files:** lib/features/analytics/
**Details:**
- analytics_screen.dart:
    Top: month picker
    Tab bar: شخصي / مشاريع / أصول
- analytics_provider.dart:
    monthlyData, categoryBreakdown, dailySpending(30 days),
    projectSummary, assetData, depreciation
- spending_line_chart.dart:
    fl_chart LineChart, teal line (this month), ghost line (last month)
    Gradient fill below line, no harsh grid, smooth curve
    Tap point: tooltip with date + amount
- category_donut_chart.dart:
    fl_chart PieChart (donut), center shows total
    Legend below: color dot + name + % + amount
- month_bar_chart.dart:
    6-month comparison, gradient bars, amounts above bars
- spending_heatmap.dart:
    Calendar grid (current month), day squares colored by spend intensity
    Color scale: surface(0) → teal(low) → accent(mid) → danger(high)
- project_cost_card.dart: project selector + total + transaction count
- ai_insight_card.dart: 💡 purple gradient border, italic Arabic insight text

---

### TASK-040 [ ]
**Title:** Budgets & Goals screen
**Files:** lib/features/budgets/
**Details:**
- budgets_screen.dart: two tabs (الميزانية / أهداف التوفير)
- budgets_provider.dart:
    categoryBudgets with spent amounts from current month
    savingsGoals with progress
- budget_category_card.dart:
    AppCard with category icon + name + "صرفت X من Y"
    AppProgressBar (color based on %)
    "باقي Z ج.م" caption
    Tap → edit budget amount inline
- savings_jar_card.dart:
    Background: blurred/tinted goal image (or gradient if no image)
    Goal name + target amount
    CircularProgress around jar emoji
    "X% مكتمل" + "باقي Y ج.م"
    Monthly target chip
    Long-press: edit goal
- add_goal_sheet.dart:
    name, targetAmount, deadline date picker, image picker, monthly target (auto-calculated)
- goal_milestone_overlay.dart:
    Full-screen overlay at 25/50/75/100% with ConfettiOverlay + LottiePlayer

---

### TASK-041 [ ]
**Title:** Manage screen — Subscriptions tab
**Files:** lib/features/manage/subscriptions/
**Details:**
- subscriptions_provider.dart:
    list of active subscriptions, total monthly/yearly cost, unused count
- subscription_card.dart:
    Service name + logo/icon, billing cycle badge (شهري/سنوي)
    Amount per month prominent
    Next renewal date + days remaining pill (green/amber/red)
    Swipe left: pause/cancel actions
- subscription_summary_card.dart:
    Total monthly: X ج.م | Total yearly: Y ج.م | Unused: Z subscriptions
- add_subscription_sheet.dart:
    name, cost, billing_cycle toggle, next_renewal_date, reminder_days, category

---

### TASK-042 [ ]
**Title:** Manage screen — Installments tab
**Files:** lib/features/manage/installments/
**Details:**
- installments_provider.dart:
    active installments, total remaining debt
- installment_card.dart:
    Name + provider badge (Valu/Aman/Bank)
    "دفعت X قسط من Y" + AppProgressBar
    Monthly installment amount + end date
    "باقي Z شهر" chip
    Red highlight if payment due this month
- installment_summary_card.dart:
    "إجمالي المتبقي: X ج.م" with installment count
- add_installment_sheet.dart:
    name, totalAmount, monthlyInstallment (auto-calculate totalInstallments),
    startDate, provider picker, dayOfMonth, walletId

---

### TASK-043 [ ]
**Title:** Manage screen — Reimbursements tab
**Files:** lib/features/manage/reimbursements/
**Details:**
- reimbursements_provider.dart:
    pending reimbursements, settled history, total owed
- reimbursement_row.dart:
    Person name + reason + amber amount + date
    "تم التسوية" button
- reimbursements_summary.dart:
    "فلوس عند الناس: X ج.م" banner
- settle_confirmation_dialog.dart:
    Confirm dialog → on confirm: marks reimbursed_at + creates income transaction

---

### TASK-044 [ ]
**Title:** Manage screen — Assets tab
**Files:** lib/features/manage/assets/
**Details:**
- assets_provider.dart:
    all assets, total current value, monthly depreciation
    goldPricePerGram (from gold service)
- asset_card.dart:
    Device icon + name + "تكلف X ج.م"
    Current value + depreciation/month chip
    "يستهلك Y ج.م/شهر" in muted text
- gold_asset_card.dart:
    Gold icon + grams + "سعر اليوم: X ج.م/جرام"
    Total value = grams × price, updates live
    "آخر تحديث: ..." timestamp
- depreciation_timeline_sheet.dart:
    Simple line chart: asset value over lifespan months
    Current month highlighted
- add_asset_sheet.dart:
    type picker, name, purchasePrice, purchaseDate
    If hardware: lifespanMonths
    If gold: quantity (grams)

---

### TASK-045 [ ]
**Title:** Shopping list screen
**Files:** lib/features/shopping_list/
**Details:**
- shopping_list_screen.dart:
    Two tabs: نشطة / مكتملة
    FAB: add new item
- shopping_list_provider.dart: active + completed items
- shopping_item_tile.dart:
    Checkbox (unchecked/checked animation)
    Item name + estimated price if set
    Category chip + project tag if set
    Completed: strikethrough + actual price shown
- purchase_confirm_sheet.dart:
    On checkbox tap → bottom sheet:
    "بكام اشتريتها؟" + amount input + wallet selector
    "أضف وعلم" button → creates transaction + marks purchased
- add_shopping_item_sheet.dart:
    name, estimatedPrice, categoryId, projectTag, priority

---

### TASK-046 [ ]
**Title:** Impulse buy (waiting list) screen
**Files:** lib/features/impulse_buy/
**Details:**
- impulse_buy_screen.dart:
    Header + "قائمة الانتظار 🤔" subtitle
    Pending items list
    Empty state: "مفيش حاجة في الانتظار — كويس! 🎉"
- impulse_buy_provider.dart: pending + decided items
- impulse_item_card.dart:
    Product name + estimated price + date added
    countdown_timer_widget: circular 30-day countdown
    Days remaining: purple(>20) → amber(7-20) → green(<7, time's up)
    When expired: card glow + "هل لسه عايزها؟" two buttons
- countdown_timer_widget.dart:
    Circular progress showing days elapsed / 30
    Days remaining number in center
- decision_dialog.dart:
    "اشتريتها؟" or "قاومت الإغراء؟"
    Bought → opens AddTransaction prefilled
    Resisted → resistance_celebration
- resistance_celebration.dart:
    Micro confetti + "💪 قاومت!" lottie animation

---

### TASK-047 [ ]
**Title:** AI Insights screen
**Files:** lib/features/ai_insights/
**Details:**
- ai_insights_screen.dart:
    "مستشارك المالي 🧠" header
    Sections: Can I Afford It + Receipt Judge + Monthly Insights + Finance Score
- ai_insights_provider.dart:
    affordabilityResult, receiptJudgeComment, monthlyInsights, financeScore
    All fetched lazily
- can_afford_card.dart:
    Text input "عايز تشتري إيه؟" + amount input
    "حلل وضعي" button → shows loading shimmer → result
    Result: score meter (0-100) + verdict + advice Arabic text
- receipt_judge_card.dart:
    "ارفع فاتورتك" upload button or shows last analysis
    AI comment styled as a chat bubble (AI voice, sarcastic/funny in Arabic)
- insight_bubble.dart:
    Chat bubble shape, left side, purple accent
    Arabic insight text + timestamp
    Save icon (bookmark insight)
- finance_score_card.dart:
    Animated arc from 0 to score on enter
    Score number large + "/100" small
    4 sub-metrics: budget adherence, savings rate, streak, goals
- score_sub_metric.dart:
    Icon + label + small progress bar + score/30 etc.

---

### TASK-048 [ ]
**Title:** Settings screen
**Files:** lib/features/settings/screens/settings_screen.dart
**Details:**
- Profile section top:
    Avatar + name + Finance Score badge "72/100 🏆"
- Grouped sections using settings_section.dart:
    💳 المحافظ → wallets_screen
    📅 الراتب والميزانية → edit salary + monthly limit
    🔔 الإشعارات → notifications_settings_screen
    🔒 الأمان → security_screen
    🏷️ التصنيفات → categories_screen
    🔖 مشاريع → project_tags_screen
    📤 تصدير → export_screen
    ⚙️ عام → currency, language, depreciation toggle
    🚪 تسجيل الخروج → signOut with confirmation

---

### TASK-049 [ ]
**Title:** Settings — Security screen
**Files:** lib/features/settings/screens/security_screen.dart
**Details:**
- Biometric toggle: enable/disable fingerprint/Face ID
- Fake screen toggle:
    When ON: show fake lower balance (50-70% of real)
    Quick toggle accessible from home screen privacy eye icon
- Auto-lock delay picker: immediate / 1 min / 2 min / 5 min
- Privacy mode: blur all amounts in app
- Settings stored in Hive settings box

---

### TASK-050 [ ]
**Title:** Settings — Export screen
**Files:** lib/features/settings/screens/export_screen.dart
**Details:**
- Date range picker (from / to)
- Export format: PDF toggle / Excel/CSV toggle
- "تصدير" button → shows loading → share sheet
- PDF uses export_service.dart (TASK-022)
- After export: "تم التصدير ✓" with file size shown

---

### TASK-051 [ ]
**Title:** Settings — Wallets screen
**Files:** lib/features/settings/screens/wallets_screen.dart
**Details:**
- List of wallets with balance + type badge
- Reorder by drag
- Tap: edit name/icon/color
- Toggle visibility (is_hidden)
- Add wallet FAB: name, type picker, initial balance, icon, color
- Transfer between wallets from here too

---

### TASK-052 [ ]
**Title:** Settings — Categories screen
**Files:** lib/features/settings/screens/categories_screen.dart
**Details:**
- Two tabs: مصاريف / دخل
- List of categories (system ones have lock icon — can't delete)
- Each: colored icon + name + monthly budget chip
- Tap: edit budget amount inline
- Add custom category: name, name_ar, icon (emoji picker), color picker, type, budget
- Swipe to delete (non-system only)

---

---

## PHASE 6 — MAIN ENTRY & WIRING

---

### TASK-053 [ ]
**Title:** main.dart & app.dart
**Files:** lib/main.dart, lib/app.dart
**Details:**
main.dart:
    WidgetsFlutterBinding.ensureInitialized()
    Load .env
    Init Supabase (SupabaseConfig.init())
    Init Hive (HiveConfig.init())
    Init notifications (NotificationService.init())
    Register WorkManager tasks (BackgroundService.registerAllTasks())
    SystemChrome: dark status bar, portrait only
    runApp(ProviderScope(child: FlowSpendApp()))

app.dart:
    FlowSpendApp: ConsumerWidget
    MaterialApp.router with:
        router: appRouter
        theme: AppTheme.dark
        locale: Locale('ar', 'EG')
        supportedLocales: ar, en
        RTL text direction
        Cairo font family fallback

---

### TASK-054 [ ]
**Title:** Riverpod providers wiring
**Files:** lib/data/repositories/ (provider definitions)
**Details:**
Create Riverpod providers for all repositories:
- transactionRepositoryProvider
- walletRepositoryProvider
- categoryRepositoryProvider
- profileRepositoryProvider
- subscriptionRepositoryProvider
- installmentRepositoryProvider
- assetRepositoryProvider
- savingsGoalRepositoryProvider
- analyticsRepositoryProvider
- aiRepositoryProvider
All as Provider<XRepository> or StateNotifierProvider where appropriate
Shared instances across features

---

### TASK-055 [ ]
**Title:** Android permissions & manifest
**Files:** android/app/src/main/AndroidManifest.xml
**Details:**
Add permissions:
- RECEIVE_SMS, READ_SMS
- ACCESS_FINE_LOCATION, ACCESS_COARSE_LOCATION, ACCESS_BACKGROUND_LOCATION
- CAMERA
- RECORD_AUDIO (voice input)
- VIBRATE
- RECEIVE_BOOT_COMPLETED (WorkManager restart)
- INTERNET
- FOREGROUND_SERVICE
Also configure:
- WorkManager initialization
- FileProvider for sharing exported files

---

### TASK-056 [ ]
**Title:** iOS permissions — Info.plist
**Files:** ios/Runner/Info.plist
**Details:**
Add usage descriptions (Arabic):
- NSLocationWhenInUseUsageDescription: "لاقتراح التصنيف المناسب بناءً على موقعك"
- NSLocationAlwaysUsageDescription: same
- NSCameraUsageDescription: "لمسح الفواتير وإضافة الصور"
- NSMicrophoneUsageDescription: "لتسجيل المصاريف بالصوت"
- NSSpeechRecognitionUsageDescription: "لتحويل الكلام لنص عربي"
- NSFaceIDUsageDescription: "لحماية التطبيق بالبصمة"

---

---

## PHASE 7 — POLISH

---

### TASK-057 [ ]
**Title:** Home screen widget (Android + iOS)
**Files:** lib/services/widget_service.dart + native code
**Details:**
Android widget:
    2 buttons: 🔴 مصروف | 🟢 دخل
    Shows today's total expense
    Tapping opens AddTransaction sheet with type preselected
    Updated by widget_service after each transaction
iOS widget (WidgetKit):
    Same layout
    Use home_widget package for communication

---

### TASK-058 [ ]
**Title:** Streak & gamification logic
**Files:** lib/services/ + home widgets
**Details:**
- StreakService:
    checkAndUpdateStreak() → called after each transaction insert
    getStreakMilestones() → [7, 14, 30, 60, 100] days
    isMilestoneReached(days) → bool
- BadgeService:
    checkAndAwardBadges(userId) → List<Badge> (newly earned)
    Badges:
      🥇 أول معاملة
      🔥 7 أيام متتالية
      💎 30 يوم متتالي
      🎯 أول هدف مكتمل
      💪 أول مقاومة شراء
      🏆 Finance Score 80+
      💰 وفرت 1000 ج.م في شهر
- Show badge unlock overlay when new badge earned (Lottie)

---

### TASK-059 [ ]
**Title:** Monthly recap generation
**Files:** lib/services/ai_service.dart (extend)
**Details:**
- MonthlyRecapService:
    generateRecap(userId, month) → MonthlyRecapData
    Collects: income, expenses, top category, savings, vs last month
    Calls Gemini for recap headline (1 sentence Arabic)
    Schedules notification on 1st of month
- MonthlyRecapData:
    income, expenses, savings, topCategory, topCategoryAmount,
    vsLastMonthPct, headline, streakDays, goalsCompleted
- monthly_recap_screen.dart:
    Full-screen beautiful summary (Spotify Wrapped style)
    Animated numbers, large text, share button

---

### TASK-060 [ ]
**Title:** Final integration testing checklist
**Files:** test/ (basic smoke tests)
**Details:**
Write basic tests for:
- TransactionModel: fromJson / toJson roundtrip
- CurrencyFormatter: EGP formatting
- ArabicNumberConverter: 123 → ١٢٣
- SmsParserService: test against sample SMS strings from CIB, Vodafone Cash
- DepreciationCalculator: laptop 12000 EGP / 48 months = 250/month
- FinanceScoreCalculator: test score calculation with sample data
- DateExtensions: isToday, isThisMonth, toArabicDate

---

---

## QUICK REFERENCE

### Task count by phase:
# Phase 1 — Setup:       TASK-001 to TASK-008   (8 tasks)
# Phase 2 — Data Layer:  TASK-009 to TASK-014   (6 tasks)
# Phase 3 — Services:    TASK-015 to TASK-024  (10 tasks)
# Phase 4 — UI Shared:   TASK-025 to TASK-033   (9 tasks)
# Phase 5 — Features:    TASK-034 to TASK-052  (19 tasks)
# Phase 6 — Wiring:      TASK-053 to TASK-056   (4 tasks)
# Phase 7 — Polish:      TASK-057 to TASK-060   (4 tasks)
# TOTAL: 60 tasks

### Dependency order (don't skip):
# 001→002→003→004→005→006→007→008  (setup first)
# 009→010→011→012→013→014           (data layer)
# 015→016→017→018→019→020→021→022   (services)
# 025→026→027→028→029→030→031→032→033 (shared UI)
# 053→054 (wiring) before running any screen
# Features can run in parallel after wiring is done