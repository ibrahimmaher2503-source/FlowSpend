# CLAUDE.md — FlowSpend
> اقرأ الملف ده كله قبل ما تكتب أي سطر كود

---

## 1. Project Identity

```
App Name:     FlowSpend
Developer:    Ibrahim (Full Stack — Laravel, Flutter, WordPress)
Platform:     Flutter (Android + iOS)
Backend:      Supabase (PostgreSQL + Auth + Storage + Edge Functions)
Market:       Egypt — Arabic RTL
Philosophy:   Minimum effort, maximum clarity
```

---

## 2. Tech Stack — الأدوات المستخدمة

```
State Management:   flutter_riverpod + riverpod_annotation
Navigation:         go_router
Local Storage:      hive_flutter (offline-first)
Backend:            supabase_flutter
Models:             freezed + json_serializable
Background Tasks:   workmanager
Notifications:      flutter_local_notifications
Charts:             fl_chart
Voice:              speech_to_text
OCR:                google_mlkit_text_recognition
Location:           geolocator
SMS:                telephony (Android only)
Home Widget:        home_widget
AI:                 google_generative_ai (Gemini)
Biometric:          local_auth
Export:             pdf + share_plus
Animations:         lottie + flutter_animate
Font:               Cairo (Arabic + Latin)
```

---

## 3. Design System — لازم تطبقه في كل ملف

### Colors
```dart
// Background layers
static const background      = Color(0xFF0F0E1A);
static const surface         = Color(0xFF1A1830);
static const surfaceElevated = Color(0xFF231F42);
static const divider         = Color(0xFF2D2A4A);

// Brand
static const primary         = Color(0xFF6C63FF);
static const primaryLight    = Color(0xFF8B85FF);
static const secondary       = Color(0xFF2DD4BF);
static const accent          = Color(0xFFF59E0B);
static const gold            = Color(0xFFD4AF37);

// Semantic
static const success         = Color(0xFF10B981);
static const danger          = Color(0xFFEF4444);

// Text
static const textPrimary     = Color(0xFFFFFFFF);
static const textSecondary   = Color(0xFF9CA3AF);
static const textMuted       = Color(0xFF4B5563);
```

### Typography — Cairo font only
```dart
// Always use Cairo — never use default font
Display:        Cairo Bold,    40sp,  White
ScreenTitle:    Cairo Bold,    24sp,  White
SectionTitle:   Cairo SemiBold,18sp,  White
CardTitle:      Cairo Medium,  16sp,  White
Body:           Cairo Regular, 14sp,  #9CA3AF
Caption:        Cairo Regular, 12sp,  #6B7280
AmountPositive: Cairo Bold,    20sp,  #2DD4BF  (income/secondary)
AmountNegative: Cairo Bold,    20sp,  #EF4444  (expense/danger)
```

### Spacing
```dart
static const xs  = 4.0;
static const sm  = 8.0;
static const md  = 16.0;
static const lg  = 24.0;
static const xl  = 32.0;
static const xxl = 48.0;
```

### Radius
```dart
static const sm   = 8.0;
static const md   = 12.0;
static const lg   = 16.0;
static const xl   = 20.0;   // cards
static const full = 100.0;  // chips/pills
```

### Component Specs
```
Card:
  background:   surface (#1A1830)
  radius:       20px
  border:       1px solid #2D2A4A
  shadow:       0 8px 32px rgba(0,0,0,0.4)
  padding:      20px

GlassCard (hero):
  background:   rgba(108,99,255,0.08) + blur
  border:       1px solid rgba(108,99,255,0.2)
  radius:       20px

PrimaryButton:
  gradient:     #6C63FF → #4F46E5
  radius:       14px
  height:       52px
  glow:         rgba(108,99,255,0.4) blur 20

FAB:
  gradient:     #6C63FF → #2DD4BF diagonal
  size:         58x58
  radius:       18px
  glow:         rgba(108,99,255,0.5) blur 20

CategoryIcon:
  size:         40x40
  radius:       12px
  bg:           category.color with 15% opacity

ProgressBar:
  height:       8px
  radius:       100px
  healthy:      teal → purple gradient
  warning:      amber (>80%)
  exceeded:     danger (#EF4444)

BottomNav:
  bg:           #0F0E1A
  border-top:   1px solid #2D2A4A
  active:       #6C63FF
  inactive:     #4B5563
  tabs:         5 (Home/Transactions/Analytics/Manage/Settings)
```

---

## 4. Project Structure — مسارات الملفات

```
lib/
├── main.dart                         # init Supabase, Hive, Notifications, WorkManager
├── app.dart                          # MaterialApp.router + GoRouter + Theme + RTL
│
├── core/
│   ├── constants/
│   │   ├── app_colors.dart
│   │   ├── app_text_styles.dart
│   │   ├── app_spacing.dart
│   │   ├── app_radius.dart
│   │   ├── app_shadows.dart
│   │   ├── app_assets.dart
│   │   └── app_strings.dart
│   ├── theme/
│   │   └── app_theme.dart
│   ├── router/
│   │   ├── app_router.dart
│   │   ├── app_routes.dart
│   │   └── route_guards.dart
│   ├── config/
│   │   ├── app_config.dart           # .env loader
│   │   ├── supabase_config.dart
│   │   └── hive_config.dart
│   ├── enums/                        # all enums (see section 6)
│   ├── errors/
│   │   ├── app_exception.dart
│   │   ├── failure.dart
│   │   └── error_handler.dart
│   ├── extensions/
│   │   ├── date_extensions.dart
│   │   ├── num_extensions.dart
│   │   ├── string_extensions.dart
│   │   └── context_extensions.dart
│   └── utils/
│       ├── currency_formatter.dart
│       ├── date_formatter.dart
│       ├── arabic_number_converter.dart
│       └── depreciation_calculator.dart
│
├── data/
│   ├── supabase_client.dart
│   ├── models/                       # Freezed models (see section 7)
│   ├── hive/                         # HiveType models + adapters
│   ├── datasources/
│   │   ├── remote/                   # Supabase queries
│   │   └── local/                    # Hive read/write
│   └── repositories/                 # offline-first logic
│
├── services/
│   ├── sms_parser_service.dart
│   ├── notification_service.dart
│   ├── geo_service.dart
│   ├── sync_service.dart
│   ├── background_service.dart
│   ├── gold_price_service.dart
│   ├── exchange_rate_service.dart
│   ├── ocr_service.dart
│   ├── voice_service.dart
│   ├── export_service.dart
│   ├── widget_service.dart
│   └── ai_service.dart
│
├── features/
│   ├── auth/
│   ├── onboarding/
│   ├── home/
│   ├── transactions/
│   ├── add_transaction/
│   ├── analytics/
│   ├── budgets/
│   ├── manage/
│   │   ├── subscriptions/
│   │   ├── installments/
│   │   ├── reimbursements/
│   │   └── assets/
│   ├── shopping_list/
│   ├── impulse_buy/
│   ├── ai_insights/
│   └── settings/
│       ├── screens/
│       └── widgets/
│
└── shared/
    ├── widgets/
    └── animations/
```

---

## 5. Database Schema — الجداول والعلاقات

### Tables
```
profiles            → user settings, salary, streak, finance_score
wallets             → cash / bank / mobile_wallet, balance auto-updated by trigger
categories          → expense/income, icon, color, monthly_budget
transactions        → CORE TABLE — all money movement
subscriptions       → recurring services (Netflix, AWS...)
installments        → payment plans (Valu, Aman, Bank)
assets              → hardware + gold, depreciation
savings_goals       → visual goals with progress
recurring_transactions → auto-add monthly expenses
shopping_list       → items that become transactions when purchased
impulse_buys        → 30-day waiting list
known_locations     → geo-fencing learned places
notification_log    → history of sent notifications
ai_insights         → saved AI analysis
```

### Key Relationships
```
transactions.wallet_id      → wallets.id
transactions.category_id    → categories.id
transactions.subscription_id → subscriptions.id
transactions.installment_id  → installments.id
transactions.savings_goal_id → savings_goals.id
transactions.recurring_id    → recurring_transactions.id
```

### Auto-Triggers (already in DB)
```
on INSERT transaction  → update wallet balance
on UPDATE transaction  → reverse old + apply new balance
on DELETE transaction  → reverse balance
on INSERT transaction with installment_id → update installment progress
on INSERT transaction with savings_goal_id → update goal progress
on INSERT transaction → update streak_days in profiles
on auth.users INSERT → create profile + seed 25 default categories
```

### Views Available
```
v_monthly_summary              → income/expenses/savings per month
v_category_spending_current_month → spent vs budget per category
v_net_worth                    → cash + assets - debt
v_upcoming_bills               → subscriptions + installments due in 30 days
v_reimbursements               → pending money owed to user
v_project_summary              → cost per project_tag
v_subscription_costs           → monthly/yearly totals + unused count
```

### RLS
```
Every table has Row Level Security enabled.
Policy: auth.uid() = user_id
Users can ONLY read and write their own data.
Always pass user_id when inserting — never hardcode.
```

---

## 6. Enums

```dart
enum TransactionType   { expense, income, transfer }
enum WalletType        { cash, bank, mobileWallet }
enum CategoryType      { expense, income }
enum MoodType          { happy, normal, stressed, tired }
enum TransactionSource { manual, sms, voice, recurring, api, ocr }
enum AssetType         { hardware, gold, realEstate, other }
enum BillingCycle      { monthly, yearly }
enum FrequencyType     { daily, weekly, monthly, yearly }
enum ImpulseDecision   { bought, resisted, pending }
```

Each enum has:
- `toJson()` / `fromJson()`
- `toArabicLabel()` → Arabic display string
- `color` getter → Color from design system

---

## 7. Data Models (Freezed)

All models use `@freezed` and `@JsonSerializable`.
All have: `fromJson()`, `toJson()`, `copyWith()`, `fromMap()`.

```
ProfileModel        → id, fullName, salary, salaryDate, monthlyLimit,
                      defaultCurrency, financeScore, streakDays,
                      includeDepreciation, privacyMode, onboardingDone

WalletModel         → id, userId, name, nameAr, balance, type,
                      icon, color, isHidden, isActive, sortOrder

CategoryModel       → id, userId, name, nameAr, icon, color,
                      type, monthlyBudget, isSystem, sortOrder

TransactionModel    → id, userId, walletId, categoryId, toWalletId,
                      amount, type, description, note, date,
                      projectTag, isReimbursable, reimburseAt,
                      subscriptionId, installmentId, recurringId,
                      savingsGoalId, receiptUrl, locationLat, locationLng,
                      locationName, mood, source, rawSms,
                      isDeleted, deletedAt, createdAt

SubscriptionModel   → id, userId, categoryId, name, logoUrl, cost,
                      billingCycle, nextRenewalDate, reminderDays,
                      lastUsedDate, isActive

InstallmentModel    → id, userId, name, totalAmount, paidAmount,
                      monthlyInstallment, totalInstallments,
                      paidInstallments, startDate, endDate,
                      dayOfMonth, provider, walletId, isCompleted

AssetModel          → id, userId, name, type, purchasePrice,
                      purchaseDate, lifespanMonths, quantity,
                      currentMarketValue, lastValueUpdate

SavingsGoalModel    → id, userId, name, nameAr, targetAmount,
                      currentAmount, monthlyTarget, deadline,
                      imageUrl, icon, color, isCompleted,
                      completedAt, autoContribute

RecurringModel      → id, userId, walletId, categoryId, amount,
                      type, description, frequency, dayOfMonth,
                      nextDate, lastRunDate, isActive, autoAdd

ShoppingItemModel   → id, userId, categoryId, name, estimatedPrice,
                      actualPrice, projectTag, priority,
                      isPurchased, purchasedAt, walletId

ImpulseBuyModel     → id, userId, name, estimatedPrice, url,
                      imageUrl, reason, addedAt, decisionDate,
                      decision, decidedAt

NetWorthModel       → cashTotal, assetTotal, savingsTotal,
                      remainingDebt, netWorth
```

---

## 8. Offline-First Architecture

```
WRITE FLOW:
User action → write to Hive immediately (instant) →
add to HiveSyncQueue → return success to UI →
background: attempt Supabase → on success: remove from queue

READ FLOW:
return Hive cache immediately (fast) →
background: fetch from Supabase → update Hive → UI reacts via Riverpod

CONFLICT RESOLUTION:
Last write wins — based on updated_at timestamp

SYNC QUEUE ITEM:
{ id, table, operation(insert/update/delete), payload(json), createdAt, retryCount }

CONNECTIVITY:
SyncService listens to connectivity changes
On reconnect → drain queue → max 3 retries per item
```

---

## 9. Repository Pattern

Every feature follows this pattern:

```dart
// Abstract
abstract class TransactionRepository {
  Future<List<TransactionModel>> getAll({filters});
  Future<TransactionModel> insert(TransactionModel);
  Future<void> update(TransactionModel);
  Future<void> softDelete(String id);
}

// Implementation — offline-first
class TransactionRepositoryImpl implements TransactionRepository {
  final TransactionRemoteDs _remote;
  final TransactionLocalDs  _local;
  final SyncQueueDs         _queue;

  Future<List<TransactionModel>> getAll({filters}) async {
    // 1. return local immediately
    final cached = await _local.getAll();
    // 2. fetch remote in background
    _remote.getAll(filters).then(_local.saveAll);
    return cached;
  }

  Future<TransactionModel> insert(TransactionModel tx) async {
    await _local.insert(tx);                    // immediate
    try {
      await _remote.insert(tx);                 // attempt remote
    } catch (_) {
      await _queue.add('transactions', 'insert', tx.toJson());
    }
    return tx;
  }
}
```

---

## 10. Riverpod Providers Convention

```dart
// Repository providers
final transactionRepoProvider = Provider<TransactionRepository>(
  (ref) => TransactionRepositoryImpl(...),
);

// State providers per feature
final transactionsProvider = StateNotifierProvider<TransactionsNotifier,
    AsyncValue<List<TransactionModel>>>(
  (ref) => TransactionsNotifier(ref.watch(transactionRepoProvider)),
);

// Simple data providers
final walletListProvider = FutureProvider<List<WalletModel>>(
  (ref) => ref.watch(walletRepoProvider).getAll(),
);

// Filtered providers
final filteredTransactionsProvider = Provider<List<TransactionModel>>((ref) {
  final all    = ref.watch(transactionsProvider).valueOrNull ?? [];
  final filter = ref.watch(transactionFilterProvider);
  return filter.apply(all);
});
```

---

## 11. Navigation (GoRouter)

```dart
// Route names — always use constants
class AppRoutes {
  static const login          = '/login';
  static const onboarding     = '/onboarding';
  static const home           = '/home';
  static const transactions   = '/transactions';
  static const addTransaction = '/add-transaction';
  static const analytics      = '/analytics';
  static const manage         = '/manage';
  static const budgets        = '/budgets';
  static const aiInsights     = '/ai-insights';
  static const settings       = '/settings';
  // ... etc
}

// Shell route wraps all main screens with bottom nav
// Guards: redirect to /login if no session
//         redirect to /onboarding if onboardingDone == false
```

---

## 12. Services Reference

### SMS Parser
```dart
// Regex patterns for Egyptian banks
CIB:          r'EGP\s*([\d,]+\.?\d*)'
Vodafone Cash: r'تم تحويل\s*([\d,]+)\s*جنيه'
Instapay:     r'Amount:\s*([\d,]+\.?\d*)\s*EGP'
Banque Misr:  r'جنيه\s*([\d,]+)'
NBE:          r'([\d,]+\.?\d*)\s*ج\.م'
// Returns TransactionModel? — null if no pattern matches
// Sets source = TransactionSource.sms
// Stores raw SMS in rawSms field
```

### Voice Input
```dart
// Arabic phrase patterns
"صرفت [amount] على [description]"
"دفعت [amount] [description]"
"اشتريت [description] بـ [amount]"

// Number words → digits
عشرة=10, عشرين=20, خمسة وعشرين=25,
تلاتين=30, خمسين=50, ستين=60, مية=100,
ميتين=200, تلتمية=300, ألف=1000
```

### Finance Score Formula
```dart
double score = (
  budgetAdherence  * 0.30 +   // % categories within budget
  savingsRate      * 0.30 +   // (income - expense) / income
  streakScore      * 0.20 +   // min(streak/30, 1.0)
  goalProgress     * 0.20     // avg % of goals completed
) * 100;
// Clamped 0-100, saved to profiles.finance_score
```

### Asset Depreciation
```dart
double monthlyDepreciation(AssetModel asset) {
  if (asset.type == AssetType.hardware && asset.lifespanMonths > 0) {
    return asset.purchasePrice / asset.lifespanMonths;
  }
  return 0; // gold doesn't depreciate
}
```

### Net Worth
```dart
netWorth = cashWallets + bankWallets + mobileWallets
         + assetCurrentValues
         + savingsGoalCurrentAmounts
         - remainingInstallmentDebt;
```

### Background Tasks (WorkManager)
```
"sms_sync"            every 30min   → SmsParserService.fetchAndParse()
"recurring_check"     daily 8am     → add due recurring transactions
"subscription_alert"  daily 9am     → check next_renewal_date in 3 days
"installment_alert"   daily 9am     → check installment due this week
"sync_queue"          every 15min   → drain offline sync queue
"gold_rate"           daily 10am    → fetch gold price EGP
"exchange_rate"       daily 10am    → fetch USD/EUR rates
```

---

## 13. Key Business Rules

```
1. Soft delete only — never hard delete transactions
   Set is_deleted=true, deleted_at=now()
   Recoverable within 30 days

2. Wallet balance is calculated by triggers — never update manually
   Always go through a transaction insert/update/delete

3. Installments: paid_installments + 1 per payment transaction
   is_completed = (paid_installments >= total_installments)

4. Savings goals: current_amount increases per contribution transaction
   is_completed = (current_amount >= target_amount)

5. Streak: increments only if last_streak_date = yesterday
   Resets to 1 if gap > 1 day

6. Notifications: max 2 per day per user
   Bills channel = high priority
   Insights channel = low priority

7. Reimbursable transactions:
   Do NOT deduct from personal budget stats
   Appear only in v_reimbursements view
   On settle: create matching income transaction

8. Privacy mode:
   Blur amounts in UI only — data unchanged in DB
   Fake screen: show 50-70% of real amounts (UI only)

9. Recurring auto_add=false → send notification, user confirms
   Recurring auto_add=true  → create transaction silently

10. Impulse buy: decision_date = added_at + 30 days
    On expiry: show "هل لسه عايزها؟" prompt
    Resisted → increment resisted_count in gamification
```

---

## 14. Arabic Localization Rules

```
1. All UI text in Arabic
2. RTL layout — set directionality on root widget
3. Numbers: use Western digits (0123) by default
   Optional Eastern Arabic (٠١٢٣) — user preference
4. Amounts: "١٢,٤٥٠ ج.م" or "12,450 EGP"
5. Dates: "الثلاثاء، ٢٠ يناير ٢٠٢٥"
6. Month names in Arabic:
   يناير، فبراير، مارس، أبريل، مايو، يونيو،
   يوليو، أغسطس، سبتمبر، أكتوبر، نوفمبر، ديسمبر
7. Days in Arabic:
   الأحد، الاثنين، الثلاثاء، الأربعاء، الخميس، الجمعة، السبت
8. Always use Cairo font — no fallback to system font
```

---

## 15. Default Categories (seeded per new user)

### Expense (19)
```
أكل برا       🍽️  #F59E0B
أوردر         🛵  #EF4444
سوبرماركت    🛒  #10B981
مواصلات       🚗  #6C63FF
بنزين         ⛽  #374151
إيجار         🏠  #2DD4BF
كهرباء        💡  #FBBF24
ميه           💧  #60A5FA
إنترنت        📡  #8B5CF6
موبايل        📱  #EC4899
صحة           💊  #34D399
دكتور         🏥  #F87171
ترفيه         🎮  #A78BFA
ملابس         👕  #FB923C
تعليم         📚  #22D3EE
شغل           💼  #6B7280
اشتراكات      🔄  #7C3AED
أقساط         📦  #DC2626
تاني          📋  #9CA3AF
```

### Income (6)
```
مرتب          💰  #10B981
شغل حر        🧑‍💻 #2DD4BF
مشروع جانبي   🚀  #6C63FF
هدية          🎁  #F59E0B
فلوس رجعت     🔄  #34D399
دخل تاني      📈  #9CA3AF
```

---

## 16. External APIs

```
Supabase:
  URL:     from .env SUPABASE_URL
  Key:     from .env SUPABASE_ANON_KEY (client-side)
  Service: from .env SUPABASE_SERVICE_KEY (server/edge functions only)

Gemini AI:
  Key:     from .env GEMINI_API_KEY
  Model:   gemini-1.5-flash (fast + cheap)
  Use for: monthly insights, can-afford analysis, receipt judge, recap

Gold Price:
  API:     https://www.goldapi.io/api/XAU/EGP
  Key:     from .env GOLD_API_KEY
  Cache:   24 hours in Hive

Exchange Rate:
  API:     https://api.exchangerate-api.com/v4/latest/EGP
  Key:     from .env EXCHANGE_RATE_API_KEY
  Cache:   24 hours in Hive
```

---

## 17. What NOT To Do

```
❌ Never use default Flutter font — always Cairo
❌ Never use light theme — dark only
❌ Never hard delete transactions — soft delete only
❌ Never update wallet.balance directly — use transactions
❌ Never hardcode user_id — always from auth.currentUser
❌ Never skip RLS — every Supabase query goes through authenticated client
❌ Never block UI for network — always show cache first
❌ Never use WidgetsBinding.instance.addPostFrameCallback for navigation
   — use ref.listen in Riverpod instead
❌ Never use BuildContext across async gaps without mounted check
❌ Never use print() — use developer.log() or a logger
❌ Never use Arabic text as hardcoded strings — use app_strings.dart
❌ Never use percentage width for Supabase table columns
❌ Never expose service_role key in Flutter code
```

---

## 18. Code Style

```dart
// File naming:     snake_case.dart
// Class naming:    PascalCase
// Variable naming: camelCase
// Constants:       kCamelCase or SCREAMING_SNAKE in enums

// Always use const constructors where possible
// Always handle AsyncValue states: data / loading / error
// Always add error handling to repository methods
// Always use named parameters for widgets with > 2 params
// Separate business logic from UI — no logic in build()
// Max file length: 300 lines — split if longer
// Max widget build() length: 80 lines — extract widgets

// Riverpod: prefer AsyncNotifierProvider for async state
// Hive: always close boxes in tests — never in production
// Supabase: always use .select() after insert to get returned data
```

---

## 19. Testing Checklist (per feature)

```
□ Model fromJson/toJson roundtrip
□ Repository: insert → local saved immediately
□ Repository: insert → Supabase called
□ Repository: offline → added to sync queue
□ Provider: loading state shown
□ Provider: error state shown with retry
□ Widget: renders in RTL
□ Widget: amounts show correct color (income=teal, expense=red)
□ Widget: empty state shown when no data
□ Widget: Cairo font applied
```

---

## 20. Environment Variables (.env)

```bash
SUPABASE_URL=https://your-project.supabase.co
SUPABASE_ANON_KEY=eyJhbGc...
SUPABASE_SERVICE_KEY=eyJhbGc...    # server only — never in Flutter
GEMINI_API_KEY=AIza...
GOLD_API_KEY=goldapi_...
EXCHANGE_RATE_API_KEY=...
```

---

## 21. Screens List

```
/login                  → Google Sign-In
/onboarding             → 3-step setup (salary + day + first goal)
/home                   → Dashboard
/transactions           → Full list with filters
/transactions/:id       → Transaction detail + edit
/add-transaction        → Bottom sheet (expense/income/transfer)
/analytics              → Charts + AI insights (3 tabs)
/budgets                → Budget bars + Savings jars (2 tabs)
/manage                 → Subs + Installments + Reimburse + Assets (4 tabs)
/shopping-list          → Shopping list with purchase flow
/impulse-buy            → 30-day waiting list
/ai-insights            → Can Afford + Receipt Judge + Score
/settings               → Main settings
/settings/profile       → Edit profile
/settings/wallets       → Manage wallets
/settings/categories    → Manage categories
/settings/projects      → Project tags
/settings/notifications → Notification preferences
/settings/security      → Biometric + fake screen + auto-lock
/settings/export        → PDF/CSV export
/monthly-recap          → Spotify Wrapped style monthly summary
```

---

## 22. Quick Reference — Supabase Queries

```dart
// Get transactions for current month
supabase
  .from('transactions')
  .select('*, categories(*), wallets(*)')
  .eq('user_id', userId)
  .eq('is_deleted', false)
  .gte('date', firstDayOfMonth)
  .lte('date', lastDayOfMonth)
  .order('date', ascending: false);

// Get net worth (use view)
supabase
  .from('v_net_worth')
  .select()
  .eq('user_id', userId)
  .single();

// Get upcoming bills
supabase
  .from('v_upcoming_bills')
  .select()
  .eq('user_id', userId)
  .order('days_until');

// Get category spending this month
supabase
  .from('v_category_spending_current_month')
  .select()
  .eq('user_id', userId);

// Soft delete transaction
supabase
  .from('transactions')
  .update({'is_deleted': true, 'deleted_at': DateTime.now().toIso8601String()})
  .eq('id', transactionId);

// Calculate finance score (call DB function)
supabase.rpc('calculate_finance_score', params: {'p_user_id': userId});
```

---

*Last updated: 2025 | FlowSpend v1.0*

## Active Technologies
- Dart 3.5+, Flutter SDK ^3.5.0 + freezed ^2.5.2, json_serializable ^6.8.0, freezed_annotation ^2.4.4, json_annotation ^4.9.0, build_runner (001-freezed-data-models)
- Supabase PostgreSQL (remote, schema not yet created) + Hive (local) (001-freezed-data-models)
- Dart 3.5+, Flutter SDK ^3.5.0 + hive ^2.2.3, hive_flutter ^1.1.0, hive_generator ^2.0.1, build_runner (002-hive-local-models)
- Hive (local binary storage on device) (002-hive-local-models)
- Dart 3.5+, Flutter SDK ^3.5.0 + supabase_flutter ^2.12.0, flutter_riverpod ^3.2.1 (003-supabase-client)
- N/A — this is a client accessor, not a storage layer (003-supabase-client)
- Supabase PostgreSQL (remote); no local storage in this feature (004-remote-datasources)
- Dart 3.5+, Flutter SDK ^3.5.0 + `hive_flutter ^1.x` (local storage), `hive ^2.x` (core) (005-local-datasources)
- Hive boxes — `transactions` (HiveTransaction), `wallets` (HiveWallet), `syncQueue` (HiveSyncQueueItem) (005-local-datasources)

## Recent Changes
- 001-freezed-data-models: Added Dart 3.5+, Flutter SDK ^3.5.0 + freezed ^2.5.2, json_serializable ^6.8.0, freezed_annotation ^2.4.4, json_annotation ^4.9.0, build_runner
