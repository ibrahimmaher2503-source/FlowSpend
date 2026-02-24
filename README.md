# FlowSpend — Enhanced Implementation Tasks
# Every task contains full code specs, edge cases, and implementation notes
# Read CLAUDE.md before starting any task

---

## HOW TO USE
# 1. Open Claude Desktop (with MCP configured)
# 2. Start message with:
#    "Read CLAUDE.md for full project context. Implement the following task completely:"
# 3. Paste the full task block below
# 4. Claude will implement everything — do NOT skip sub-steps
# 5. After completion, mark [x] and move to next task

## TASK STATUS
# [ ] = not started
# [~] = in progress
# [x] = done
# [!] = blocked — needs manual action first

---

## ════════════════════════════════════════
## PHASE 1 — PROJECT SETUP & CORE
## ════════════════════════════════════════

---

### TASK-001 [x]
**Title:** Project initialization — pubspec, linting, gitignore, env
**Priority:** CRITICAL — must be first
**Depends on:** nothing
**Files to create:**
- pubspec.yaml
- analysis_options.yaml
- .gitignore
- .env.example
- README.md

**pubspec.yaml — full content:**
```yaml
name: flowspend
description: Personal finance app for Egyptian market
publish_to: none
version: 1.0.0+1

environment:
  sdk: '>=3.5.0 <4.0.0'

dependencies:
  flutter:
    sdk: flutter
  flutter_localizations:
    sdk: flutter

  # Backend & Auth
  supabase_flutter: ^2.5.6
  google_sign_in: ^6.2.1

  # State Management
  flutter_riverpod: ^2.5.1
  riverpod_annotation: ^2.3.5

  # Navigation
  go_router: ^14.2.7

  # Local Storage / Offline
  hive_flutter: ^1.1.0
  flutter_secure_storage: ^9.2.2

  # Environment
  flutter_dotenv: ^5.1.0

  # Models
  freezed_annotation: ^2.4.4
  json_annotation: ^4.9.0

  # Charts
  fl_chart: ^0.68.0

  # Notifications & Background
  flutter_local_notifications: ^17.2.2
  workmanager: ^0.5.2

  # Voice & OCR
  speech_to_text: ^6.6.2
  google_mlkit_text_recognition: ^0.13.1

  # Location
  geolocator: ^12.0.0

  # SMS (Android only)
  telephony: ^0.2.0

  # Home Screen Widget
  home_widget: ^0.7.0

  # AI
  google_generative_ai: ^0.4.6

  # Biometric
  local_auth: ^2.3.0

  # Camera & Image
  image_picker: ^1.1.2
  cached_network_image: ^3.4.1

  # Export
  pdf: ^3.11.1
  share_plus: ^10.0.2
  path_provider: ^2.1.4

  # Animations
  lottie: ^3.1.2
  flutter_animate: ^4.5.0
  confetti: ^0.7.0
  shimmer: ^3.0.0

  # Connectivity
  connectivity_plus: ^6.0.5

  # Utils
  intl: ^0.19.0
  equatable: ^2.0.5
  uuid: ^4.4.2
  url_launcher: ^6.3.0
  permission_handler: ^11.3.1
  package_info_plus: ^8.0.2
  device_info_plus: ^10.1.2
  collection: ^1.18.0
  rxdart: ^0.28.0
  dartz: ^0.10.1

dev_dependencies:
  flutter_test:
    sdk: flutter
  flutter_lints: ^4.0.0
  build_runner: ^2.4.12
  riverpod_generator: ^2.4.3
  freezed: ^2.5.7
  json_serializable: ^6.8.0
  hive_generator: ^2.0.1
  custom_lint: ^0.6.7
  riverpod_lint: ^2.3.13
  mockito: ^5.4.4
  fake_async: ^1.3.1

flutter:
  uses-material-design: true
  generate: true
  assets:
    - assets/images/
    - assets/images/empty_states/
    - assets/images/onboarding/
    - assets/animations/
    - assets/fonts/
    - .env
  fonts:
    - family: Cairo
      fonts:
        - asset: assets/fonts/Cairo-Regular.ttf
          weight: 400
        - asset: assets/fonts/Cairo-Medium.ttf
          weight: 500
        - asset: assets/fonts/Cairo-SemiBold.ttf
          weight: 600
        - asset: assets/fonts/Cairo-Bold.ttf
          weight: 700
```

**analysis_options.yaml:**
```yaml
include: package:flutter_lints/flutter.yaml

analyzer:
  plugins:
    - custom_lint
  errors:
    invalid_annotation_target: ignore
  exclude:
    - "**/*.g.dart"
    - "**/*.freezed.dart"

linter:
  rules:
    prefer_const_constructors: true
    prefer_const_widgets: true
    avoid_print: true
    always_use_package_imports: true
    prefer_final_locals: true
    avoid_unnecessary_containers: true
    sized_box_for_whitespace: true
    use_build_context_synchronously: true
    cancel_subscriptions: true
    close_sinks: true
```

**.gitignore — must include:**
```
.env
*.g.dart
*.freezed.dart
/build
.dart_tool/
.packages
pubspec.lock  # keep this if team project, remove for solo
google-services.json
GoogleService-Info.plist
**/android/key.properties
**/android/*.jks
```

**.env.example:**
```
SUPABASE_URL=https://your-project.supabase.co
SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9...
GEMINI_API_KEY=AIzaSy...
GOLD_API_KEY=goldapi_...
EXCHANGE_RATE_API_KEY=...
```

**Implementation notes:**
- Download Cairo font from Google Fonts (all 4 weights)
- Create all asset folders even if empty
- Run `flutter pub get` after creating pubspec
- Run `dart run build_runner build --delete-conflicting-outputs` to verify build_runner works

---

### TASK-002 [x]
**Title:** App constants — complete design system in code
**Priority:** CRITICAL
**Depends on:** TASK-001
**Files to create:**
- lib/core/constants/app_colors.dart
- lib/core/constants/app_text_styles.dart
- lib/core/constants/app_spacing.dart
- lib/core/constants/app_radius.dart
- lib/core/constants/app_shadows.dart
- lib/core/constants/app_assets.dart
- lib/core/constants/app_strings.dart
- lib/core/constants/app_durations.dart

**app_colors.dart — full implementation:**
```dart
import 'package:flutter/material.dart';

class AppColors {
  AppColors._();

  // Background layers
  static const Color background      = Color(0xFF0F0E1A);
  static const Color surface         = Color(0xFF1A1830);
  static const Color surfaceElevated = Color(0xFF231F42);
  static const Color divider         = Color(0xFF2D2A4A);

  // Brand
  static const Color primary         = Color(0xFF6C63FF);
  static const Color primaryLight    = Color(0xFF8B85FF);
  static const Color primaryDark     = Color(0xFF4F46E5);
  static const Color secondary       = Color(0xFF2DD4BF);
  static const Color accent          = Color(0xFFF59E0B);
  static const Color gold            = Color(0xFFD4AF37);

  // Semantic
  static const Color success         = Color(0xFF10B981);
  static const Color danger          = Color(0xFFEF4444);
  static const Color warning         = Color(0xFFFBBF24);
  static const Color info            = Color(0xFF60A5FA);

  // Text
  static const Color textPrimary     = Color(0xFFFFFFFF);
  static const Color textSecondary   = Color(0xFF9CA3AF);
  static const Color textMuted       = Color(0xFF4B5563);
  static const Color textDisabled    = Color(0xFF374151);

  // Glassmorphism helpers
  static Color get primaryGlass      => primary.withOpacity(0.08);
  static Color get primaryGlassBorder => primary.withOpacity(0.2);
  static Color get primaryGlow       => primary.withOpacity(0.4);
  static Color get secondaryGlass    => secondary.withOpacity(0.1);

  // Amount colors
  static const Color income          = Color(0xFF2DD4BF); // same as secondary
  static const Color expense         = Color(0xFFEF4444); // same as danger
  static const Color transfer        = Color(0xFF9CA3AF); // same as textSecondary

  // Category defaults (used when no custom color set)
  static const List<Color> categoryPalette = [
    Color(0xFF6C63FF), Color(0xFF2DD4BF), Color(0xFFF59E0B),
    Color(0xFFEF4444), Color(0xFF10B981), Color(0xFF60A5FA),
    Color(0xFFA78BFA), Color(0xFFFB923C), Color(0xFF34D399),
    Color(0xFFF87171), Color(0xFF818CF8), Color(0xFFFBBF24),
  ];
}
```

**app_text_styles.dart — full implementation:**
```dart
// All styles use Cairo font
// Define: display, h1, h2, h3, h4, body, bodySmall, caption, label
// Define amount positive/negative variants
// Define button text style
// Use AppColors for all color references
```

**app_strings.dart — all Arabic strings:**
```dart
class AppStrings {
  // Common
  static const String appName        = 'FlowSpend';
  static const String save           = 'حفظ';
  static const String cancel         = 'إلغاء';
  static const String delete         = 'حذف';
  static const String edit           = 'تعديل';
  static const String confirm        = 'تأكيد';
  static const String loading        = 'جاري التحميل...';
  static const String retry          = 'حاول مجدداً';
  static const String viewAll        = 'عرض الكل';
  static const String add            = 'إضافة';
  static const String close          = 'إغلاق';
  static const String yes            = 'نعم';
  static const String no             = 'لا';

  // Transactions
  static const String expense        = 'مصروف';
  static const String income         = 'دخل';
  static const String transfer       = 'تحويل';
  static const String transactions   = 'المعاملات';
  static const String addTransaction = 'إضافة معاملة';
  static const String description    = 'الوصف';
  static const String amount         = 'المبلغ';
  static const String category       = 'التصنيف';
  static const String wallet         = 'المحفظة';
  static const String date           = 'التاريخ';
  static const String note           = 'ملاحظة';
  static const String receipt        = 'فاتورة';
  static const String reimbursable   = 'فلوس هترجع ليا';
  static const String paidFor        = 'مدفوعة لـ';
  static const String settleUp       = 'تمت التسوية';
  static const String projectTag     = 'مشروع';

  // Currency
  static const String egp            = 'ج.م';
  static const String usd            = 'USD';
  static const String eur            = 'EUR';

  // Home
  static const String netWorth       = 'صافي الثروة';
  static const String thisMonth      = 'هذا الشهر';
  static const String upcomingBills  = 'الالتزامات القادمة';
  static const String recentTx       = 'آخر المعاملات';
  static const String budgetHealth   = 'صحة الميزانية';

  // Errors (Arabic)
  static const String networkError   = 'تحقق من اتصالك بالإنترنت';
  static const String serverError    = 'خطأ في الخادم، حاول مجدداً';
  static const String authError      = 'خطأ في تسجيل الدخول';
  static const String unknownError   = 'حدث خطأ غير متوقع';
  static const String cacheError     = 'خطأ في التخزين المحلي';

  // ... (continue for all screens)
}
```

**app_durations.dart:**
```dart
class AppDurations {
  static const Duration fast        = Duration(milliseconds: 150);
  static const Duration normal      = Duration(milliseconds: 300);
  static const Duration slow        = Duration(milliseconds: 500);
  static const Duration verySlow    = Duration(milliseconds: 800);
  static const Duration countUp     = Duration(milliseconds: 1200);
  static const Duration chartDraw   = Duration(milliseconds: 1000);
  static const Duration fabExpand   = Duration(milliseconds: 250);
  static const Duration shimmer     = Duration(milliseconds: 1500);
}
```

**Implementation notes:**
- Every color, string, style, spacing value must come from these constants
- Never hardcode values like `Color(0xFF...)` or `'some text'` directly in widgets
- The `AppStrings` class must cover every single text visible in the app

---

### TASK-003 [x]
**Title:** Complete dark theme — ThemeData covering every Flutter widget
**Priority:** CRITICAL
**Depends on:** TASK-002
**Files to create:**
- lib/core/theme/app_theme.dart
- lib/core/theme/app_dark_theme.dart
- lib/core/theme/component_themes.dart

**Implement ThemeData.dark() with overrides for:**
```dart
// In app_dark_theme.dart:

ThemeData get darkTheme => ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  fontFamily: 'Cairo',

  // Colors
  colorScheme: ColorScheme.dark(
    primary:          AppColors.primary,
    onPrimary:        AppColors.textPrimary,
    secondary:        AppColors.secondary,
    onSecondary:      AppColors.background,
    surface:          AppColors.surface,
    onSurface:        AppColors.textPrimary,
    background:       AppColors.background,
    onBackground:     AppColors.textPrimary,
    error:            AppColors.danger,
    onError:          AppColors.textPrimary,
    outline:          AppColors.divider,
    surfaceVariant:   AppColors.surfaceElevated,
  ),

  scaffoldBackgroundColor: AppColors.background,

  // AppBar
  appBarTheme: AppBarTheme(
    backgroundColor:  AppColors.background,
    elevation:        0,
    scrolledUnderElevation: 0,
    centerTitle:      false,
    titleTextStyle:   AppTextStyles.h1,
    iconTheme:        IconThemeData(color: AppColors.textPrimary),
  ),

  // Cards
  cardTheme: CardTheme(
    color:      AppColors.surface,
    elevation:  0,
    shape:      RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(AppRadius.xl),
      side: BorderSide(color: AppColors.divider, width: 1),
    ),
    margin:     EdgeInsets.zero,
  ),

  // Input
  inputDecorationTheme: InputDecorationTheme(
    filled:       true,
    fillColor:    AppColors.surfaceElevated,
    border:       OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppRadius.lg),
      borderSide: BorderSide(color: AppColors.divider, width: 1.5),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppRadius.lg),
      borderSide: BorderSide(color: AppColors.divider, width: 1.5),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppRadius.lg),
      borderSide: BorderSide(color: AppColors.primary, width: 1.5),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppRadius.lg),
      borderSide: BorderSide(color: AppColors.danger, width: 1.5),
    ),
    contentPadding: EdgeInsets.symmetric(horizontal: AppSpacing.md, vertical: AppSpacing.md),
    hintStyle:    AppTextStyles.body.copyWith(color: AppColors.textMuted),
    labelStyle:   AppTextStyles.bodySmall.copyWith(color: AppColors.textSecondary),
    prefixIconColor: AppColors.textSecondary,
    suffixIconColor: AppColors.textSecondary,
  ),

  // Buttons
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor:  AppColors.primary,
      foregroundColor:  Colors.white,
      minimumSize:      Size(double.infinity, 52),
      shape:            RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.lg)),
      textStyle:        AppTextStyles.button,
    ),
  ),

  textButtonTheme: TextButtonThemeData(
    style: TextButton.styleFrom(
      foregroundColor:  AppColors.primary,
      textStyle:        AppTextStyles.button,
    ),
  ),

  outlinedButtonTheme: OutlinedButtonThemeData(
    style: OutlinedButton.styleFrom(
      foregroundColor:  AppColors.primary,
      side:             BorderSide(color: AppColors.primary, width: 1.5),
      minimumSize:      Size(double.infinity, 52),
      shape:            RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.lg)),
      textStyle:        AppTextStyles.button,
    ),
  ),

  // Chips
  chipTheme: ChipThemeData(
    backgroundColor:   AppColors.surfaceElevated,
    selectedColor:     AppColors.primary.withOpacity(0.2),
    labelStyle:        AppTextStyles.caption,
    side:              BorderSide(color: AppColors.divider),
    shape:             RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.full)),
    padding:           EdgeInsets.symmetric(horizontal: AppSpacing.sm, vertical: 4),
  ),

  // Dividers
  dividerTheme: DividerThemeData(
    color:      AppColors.divider,
    thickness:  1,
    space:      0,
  ),

  // Switch
  switchTheme: SwitchThemeData(
    thumbColor:  MaterialStateProperty.resolveWith((s) =>
      s.contains(MaterialState.selected) ? AppColors.primary : AppColors.textMuted),
    trackColor:  MaterialStateProperty.resolveWith((s) =>
      s.contains(MaterialState.selected) ? AppColors.primary.withOpacity(0.3) : AppColors.surfaceElevated),
  ),

  // Bottom Sheet
  bottomSheetTheme: BottomSheetThemeData(
    backgroundColor:   AppColors.surface,
    shape:             RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    elevation:         0,
  ),

  // Dialog
  dialogTheme: DialogTheme(
    backgroundColor:   AppColors.surface,
    shape:             RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.xl)),
    titleTextStyle:    AppTextStyles.h2,
    contentTextStyle:  AppTextStyles.body,
  ),

  // SnackBar
  snackBarTheme: SnackBarThemeData(
    backgroundColor:   AppColors.surfaceElevated,
    contentTextStyle:  AppTextStyles.body,
    shape:             RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.md)),
    behavior:          SnackBarBehavior.floating,
  ),

  // List tile
  listTileTheme: ListTileThemeData(
    tileColor:         Colors.transparent,
    textColor:         AppColors.textPrimary,
    iconColor:         AppColors.textSecondary,
    contentPadding:    EdgeInsets.symmetric(horizontal: AppSpacing.md),
  ),

  // Tab Bar
  tabBarTheme: TabBarTheme(
    labelColor:        AppColors.primary,
    unselectedLabelColor: AppColors.textMuted,
    indicatorColor:    AppColors.primary,
    indicatorSize:     TabBarIndicatorSize.label,
    labelStyle:        AppTextStyles.label.copyWith(fontWeight: FontWeight.w600),
    unselectedLabelStyle: AppTextStyles.label,
  ),

  // Progress indicator
  progressIndicatorTheme: ProgressIndicatorThemeData(
    color:             AppColors.primary,
    linearTrackColor:  AppColors.divider,
    circularTrackColor: AppColors.divider,
  ),
);
```

---

### TASK-004 [x]
**Title:** All enums with full behavior
**Priority:** HIGH
**Depends on:** TASK-002
**Files to create:** lib/core/enums/ (9 files)

**Each enum must implement:**
```dart
// Example: transaction_type.dart
enum TransactionType {
  expense,
  income,
  transfer;

  String toJson() => name;

  static TransactionType fromJson(String value) =>
    TransactionType.values.firstWhere(
      (e) => e.name == value,
      orElse: () => TransactionType.expense,
    );

  String toArabicLabel() => switch (this) {
    TransactionType.expense  => 'مصروف',
    TransactionType.income   => 'دخل',
    TransactionType.transfer => 'تحويل',
  };

  String get emoji => switch (this) {
    TransactionType.expense  => '🔴',
    TransactionType.income   => '🟢',
    TransactionType.transfer => '🔵',
  };

  Color get color => switch (this) {
    TransactionType.expense  => AppColors.expense,
    TransactionType.income   => AppColors.income,
    TransactionType.transfer => AppColors.transfer,
  };

  Color get bgColor => color.withOpacity(0.15);

  bool get isExpense  => this == TransactionType.expense;
  bool get isIncome   => this == TransactionType.income;
  bool get isTransfer => this == TransactionType.transfer;
}
```

**All 9 enums with their values, Arabic labels, colors, and helpers:**
- transaction_type: expense(#EF4444) / income(#2DD4BF) / transfer(#9CA3AF)
- wallet_type: cash(💵) / bank(🏦) / mobile_wallet(📱) — each with icon + Arabic label
- category_type: expense / income
- mood_type: happy(😊) / normal(😐) / stressed(😤) / tired(😴) — each with emoji
- transaction_source: manual(✏️) / sms(📱) / voice(🎙️) / recurring(🔄) / api(⚡) / ocr(📷)
- asset_type: hardware(💻) / gold(🥇) / real_estate(🏠) / other(📦)
- billing_cycle: monthly(شهري) / yearly(سنوي) — with toMonthlyAmount() helper
- frequency_type: daily / weekly / monthly / yearly — with toArabicLabel() + nextDate() helper
- impulse_decision: bought / resisted / pending — with color + icon

---

### TASK-005 [x]
**Title:** Core extensions — complete utility layer
**Priority:** HIGH
**Depends on:** TASK-002, TASK-004
**Files to create:**
- lib/core/extensions/date_extensions.dart
- lib/core/extensions/num_extensions.dart
- lib/core/extensions/string_extensions.dart
- lib/core/extensions/context_extensions.dart
- lib/core/extensions/list_extensions.dart
- lib/core/extensions/widget_extensions.dart

**date_extensions.dart — full implementation:**
```dart
extension DateExtensions on DateTime {
  // Comparisons
  bool get isToday     => isSameDay(DateTime.now());
  bool get isYesterday => isSameDay(DateTime.now().subtract(const Duration(days: 1)));
  bool get isThisMonth => month == DateTime.now().month && year == DateTime.now().year;
  bool get isThisWeek  {
    final now   = DateTime.now();
    final start = now.subtract(Duration(days: now.weekday - 1));
    return isAfter(start.subtract(const Duration(days: 1))) && isBefore(now.add(const Duration(days: 1)));
  }
  bool isSameDay(DateTime other) => year == other.year && month == other.month && day == other.day;

  // Formatting — Arabic
  String toArabicDate() {
    const days   = ['الأحد','الاثنين','الثلاثاء','الأربعاء','الخميس','الجمعة','السبت'];
    const months = ['يناير','فبراير','مارس','أبريل','مايو','يونيو',
                    'يوليو','أغسطس','سبتمبر','أكتوبر','نوفمبر','ديسمبر'];
    if (isToday)     return 'اليوم';
    if (isYesterday) return 'أمس';
    return '${days[weekday % 7]}، $day ${months[this.month - 1]}';
  }

  String toArabicDateFull() {
    const months = ['يناير','فبراير','مارس','أبريل','مايو','يونيو',
                    'يوليو','أغسطس','سبتمبر','أكتوبر','نوفمبر','ديسمبر'];
    return '$day ${months[month - 1]} $year';
  }

  String toMonthYear() {
    const months = ['يناير','فبراير','مارس','أبريل','مايو','يونيو',
                    'يوليو','أغسطس','سبتمبر','أكتوبر','نوفمبر','ديسمبر'];
    return '${months[month - 1]} $year';
  }

  String toTimeArabic() {
    final h = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    final m = minute.toString().padLeft(2, '0');
    final period = hour >= 12 ? 'م' : 'ص';
    return '$h:$m $period';
  }

  String get dayOfMonthAr => day.toString().toArabicNumerals();

  // Date math
  DateTime get startOfMonth => DateTime(year, month, 1);
  DateTime get endOfMonth   => DateTime(year, month + 1, 0, 23, 59, 59);
  DateTime get startOfWeek  => subtract(Duration(days: weekday - 1));
  DateTime get startOfDay   => DateTime(year, month, day);
  DateTime get endOfDay     => DateTime(year, month, day, 23, 59, 59);

  String toIsoDateString() => '$year-${month.toString().padLeft(2,'0')}-${day.toString().padLeft(2,'0')}';
  String toMonthKey()      => '$year-${month.toString().padLeft(2,'0')}';
}
```

**num_extensions.dart:**
```dart
extension NumExtensions on num {
  // Currency formatting
  String toCurrency({String symbol = 'ج.م', bool arabicNumerals = false}) {
    final formatted = toStringAsFixed(2)
      .replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]},');
    final result = '$formatted $symbol';
    return arabicNumerals ? result.toArabicNumerals() : result;
  }

  String toCompact() {
    if (this >= 1000000) return '${(this / 1000000).toStringAsFixed(1)} مليون';
    if (this >= 1000)    return '${(this / 1000).toStringAsFixed(1)} ألف';
    return toStringAsFixed(0);
  }

  String toArabicNumerals() => toString().toArabicNumerals();
  String get currencyDisplay => toCurrency();

  bool get isPositive  => this > 0;
  bool get isNegative  => this < 0;
  bool get isZero      => this == 0;

  // Depreciation
  double monthlyDepreciation(int lifespanMonths) =>
    lifespanMonths > 0 ? this / lifespanMonths : 0;
}
```

**string_extensions.dart:**
```dart
extension StringExtensions on String {
  bool get isArabic       => contains(RegExp(r'[\u0600-\u06FF]'));
  bool get isNullOrEmpty  => trim().isEmpty;
  bool get isValidAmount  => double.tryParse(replaceAll(',', '')) != null;
  double toAmount()       => double.tryParse(replaceAll(',', '')) ?? 0;

  String toArabicNumerals() {
    const en = ['0','1','2','3','4','5','6','7','8','9'];
    const ar = ['٠','١','٢','٣','٤','٥','٦','٧','٨','٩'];
    var result = this;
    for (int i = 0; i < en.length; i++) result = result.replaceAll(en[i], ar[i]);
    return result;
  }

  String toWesternNumerals() {
    const ar = ['٠','١','٢','٣','٤','٥','٦','٧','٨','٩'];
    const en = ['0','1','2','3','4','5','6','7','8','9'];
    var result = this;
    for (int i = 0; i < ar.length; i++) result = result.replaceAll(ar[i], en[i]);
    return result;
  }

  String capitalize() => isEmpty ? this : '${this[0].toUpperCase()}${substring(1)}';
  String truncate(int maxLength) => length > maxLength ? '${substring(0, maxLength)}...' : this;
}
```

**list_extensions.dart:**
```dart
extension ListExtensions<T> on List<T> {
  // Group list by key function
  Map<K, List<T>> groupBy<K>(K Function(T) key) {
    final map = <K, List<T>>{};
    for (final item in this) {
      (map[key(item)] ??= []).add(item);
    }
    return map;
  }

  T? firstOrNull(bool Function(T) test) {
    for (final item in this) { if (test(item)) return item; }
    return null;
  }

  List<T> sortedBy<K extends Comparable>(K Function(T) key) =>
    [...this]..sort((a, b) => key(a).compareTo(key(b)));
}
```

---

### TASK-006 [x]
**Title:** Error handling — complete failure architecture with Either
**Priority:** HIGH
**Depends on:** TASK-001
**Files to create:**
- lib/core/errors/app_exception.dart
- lib/core/errors/failure.dart
- lib/core/errors/error_handler.dart

**app_exception.dart:**
```dart
sealed class AppException implements Exception {
  final String message;
  final String? code;
  final Object? originalError;
  const AppException(this.message, {this.code, this.originalError});
}

class NetworkException extends AppException {
  const NetworkException({String? message, Object? originalError})
    : super(message ?? 'Network error', code: 'NETWORK_ERROR', originalError: originalError);
}

class AuthException extends AppException {
  const AuthException({String? message, String? code, Object? originalError})
    : super(message ?? 'Auth error', code: code ?? 'AUTH_ERROR', originalError: originalError);
}

class DatabaseException extends AppException {
  const DatabaseException({String? message, String? code, Object? originalError})
    : super(message ?? 'Database error', code: code ?? 'DB_ERROR', originalError: originalError);
}

class ParseException extends AppException {
  const ParseException({String? message, Object? originalError})
    : super(message ?? 'Parse error', code: 'PARSE_ERROR', originalError: originalError);
}

class CacheException extends AppException {
  const CacheException({String? message, Object? originalError})
    : super(message ?? 'Cache error', code: 'CACHE_ERROR', originalError: originalError);
}

class PermissionException extends AppException {
  const PermissionException({String? message})
    : super(message ?? 'Permission denied', code: 'PERMISSION_ERROR');
}

class ValidationException extends AppException {
  final Map<String, String> fieldErrors;
  const ValidationException(this.fieldErrors)
    : super('Validation failed', code: 'VALIDATION_ERROR');
}
```

**failure.dart — sealed class with Arabic messages:**
```dart
sealed class Failure {
  final String message;
  final String? code;
  const Failure(this.message, {this.code});

  String toArabicMessage() => switch (this) {
    NetworkFailure()    => AppStrings.networkError,
    ServerFailure()     => AppStrings.serverError,
    AuthFailure()       => AppStrings.authError,
    CacheFailure()      => AppStrings.cacheError,
    ValidationFailure() => (this as ValidationFailure).message,
    UnknownFailure()    => AppStrings.unknownError,
  };
}

class NetworkFailure    extends Failure { const NetworkFailure({String? message})           : super(message ?? 'Network failure', code: 'NETWORK'); }
class ServerFailure     extends Failure { const ServerFailure({String? message, String? code}) : super(message ?? 'Server failure', code: code ?? 'SERVER'); }
class AuthFailure       extends Failure { const AuthFailure({String? message})              : super(message ?? 'Auth failure', code: 'AUTH'); }
class CacheFailure      extends Failure { const CacheFailure({String? message})             : super(message ?? 'Cache failure', code: 'CACHE'); }
class ValidationFailure extends Failure { const ValidationFailure(String message)           : super(message, code: 'VALIDATION'); }
class UnknownFailure    extends Failure { const UnknownFailure({String? message})           : super(message ?? 'Unknown failure', code: 'UNKNOWN'); }
```

**error_handler.dart:**
```dart
class ErrorHandler {
  static Failure handle(Object error) {
    if (error is AppException) return _fromException(error);
    if (error is PostgrestException) return _fromPostgrest(error);
    if (error is AuthException) return AuthFailure(message: error.message);
    if (error is SocketException) return const NetworkFailure();
    if (error is TimeoutException) return const NetworkFailure(message: 'Request timed out');
    return UnknownFailure(message: error.toString());
  }

  static Failure _fromException(AppException e) => switch (e) {
    NetworkException()    => NetworkFailure(message: e.message),
    AuthException()       => AuthFailure(message: e.message),
    DatabaseException()   => ServerFailure(message: e.message, code: e.code),
    ParseException()      => ServerFailure(message: e.message),
    CacheException()      => CacheFailure(message: e.message),
    PermissionException() => UnknownFailure(message: e.message),
    ValidationException() => ValidationFailure(e.message),
  };

  static Failure _fromPostgrest(PostgrestException e) {
    return switch (e.code) {
      '23505'  => ServerFailure(message: 'البيانات موجودة بالفعل', code: e.code),
      '23503'  => ServerFailure(message: 'خطأ في العلاقات', code: e.code),
      '42501'  => AuthFailure(message: 'غير مصرح لك بهذا الإجراء'),
      'PGRST116' => ServerFailure(message: 'البيانات غير موجودة', code: e.code),
      _        => ServerFailure(message: e.message, code: e.code),
    };
  }

  // Use in UI: show snackbar
  static void showError(BuildContext context, Failure failure) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(failure.toArabicMessage()),
        backgroundColor: AppColors.danger,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
```

---

### TASK-007 [x]
**Title:** App config, Supabase init, Hive init
**Priority:** CRITICAL
**Depends on:** TASK-001
**Files to create:**
- lib/core/config/app_config.dart
- lib/core/config/supabase_config.dart
- lib/core/config/hive_config.dart

**app_config.dart:**
```dart
class AppConfig {
  static String get supabaseUrl       => dotenv.env['SUPABASE_URL']!;
  static String get supabaseAnonKey   => dotenv.env['SUPABASE_ANON_KEY']!;
  static String get geminiApiKey      => dotenv.env['GEMINI_API_KEY'] ?? '';
  static String get goldApiKey        => dotenv.env['GOLD_API_KEY'] ?? '';
  static String get exchangeRateApiKey => dotenv.env['EXCHANGE_RATE_API_KEY'] ?? '';

  static bool get isDebug      => kDebugMode;
  static bool get hasGeminiKey => geminiApiKey.isNotEmpty;
  static bool get hasGoldKey   => goldApiKey.isNotEmpty;

  static Future<void> load() async => await dotenv.load(fileName: '.env');
}
```

**hive_config.dart — register all adapters:**
```dart
class HiveConfig {
  // Box names
  static const String transactions = 'transactions';
  static const String wallets      = 'wallets';
  static const String categories   = 'categories';
  static const String syncQueue    = 'sync_queue';
  static const String settings     = 'settings';
  static const String cache        = 'cache';  // for gold price, exchange rates

  static Future<void> init() async {
    await Hive.initFlutter();

    // Register all adapters
    Hive.registerAdapter(HiveTransactionAdapter());
    Hive.registerAdapter(HiveWalletAdapter());
    Hive.registerAdapter(HiveCategoryAdapter());
    Hive.registerAdapter(HiveSyncQueueItemAdapter());

    // Open all boxes
    await Future.wait([
      Hive.openBox<HiveTransaction>(transactions),
      Hive.openBox<HiveWallet>(wallets),
      Hive.openBox<HiveCategory>(categories),
      Hive.openBox<HiveSyncQueueItem>(syncQueue),
      Hive.openBox(settings),
      Hive.openBox(cache),
    ]);
  }

  static Box<HiveTransaction>    get txBox       => Hive.box(transactions);
  static Box<HiveWallet>         get walletBox   => Hive.box(wallets);
  static Box<HiveCategory>       get categoryBox => Hive.box(categories);
  static Box<HiveSyncQueueItem>  get syncBox     => Hive.box(syncQueue);
  static Box                     get settingsBox => Hive.box(settings);
  static Box                     get cacheBox    => Hive.box(cache);
}
```

---

### TASK-008 [x]
**Title:** GoRouter — complete navigation with shell routes, guards, transitions
**Priority:** CRITICAL
**Depends on:** TASK-007
**Files to create:**
- lib/core/router/app_router.dart
- lib/core/router/app_routes.dart
- lib/core/router/route_guards.dart

**app_routes.dart:**
```dart
class AppRoutes {
  // Auth
  static const String login         = '/login';
  static const String onboarding    = '/onboarding';

  // Shell (bottom nav)
  static const String home          = '/home';
  static const String transactions  = '/transactions';
  static const String analytics     = '/analytics';
  static const String manage        = '/manage';
  static const String settings      = '/settings';

  // Transaction
  static const String transactionDetail  = '/transactions/:id';
  static const String addTransaction     = '/add-transaction';

  // Manage sub-routes
  static const String subscriptions = '/manage/subscriptions';
  static const String installments  = '/manage/installments';
  static const String reimbursements = '/manage/reimbursements';
  static const String assets        = '/manage/assets';

  // Budget & Goals
  static const String budgets       = '/budgets';
  static const String goals         = '/budgets/goals';

  // Extra features
  static const String shoppingList  = '/shopping-list';
  static const String impulseBuy    = '/impulse-buy';
  static const String aiInsights    = '/ai-insights';
  static const String monthlyRecap  = '/monthly-recap';

  // Settings sub-routes
  static const String profile       = '/settings/profile';
  static const String wallets       = '/settings/wallets';
  static const String categories    = '/settings/categories';
  static const String projectTags   = '/settings/projects';
  static const String notifications = '/settings/notifications';
  static const String security      = '/settings/security';
  static const String export        = '/settings/export';
}
```

**app_router.dart — complete GoRouter:**
```dart
// ShellRoute for bottom nav (home/transactions/analytics/manage/settings)
// Each shell tab has its own navigator key
// Guards:
//   - If not authenticated → redirect to /login (except /login itself)
//   - If authenticated but !onboardingDone → redirect to /onboarding (except /onboarding itself)
// Transitions:
//   - Shell routes: FadeTransition
//   - Push routes (detail screens): SlideTransition from right (RTL: from left)
//   - Bottom sheets: not via router — use showModalBottomSheet
// Error page: custom Arabic 404 page
// refreshListenable: GoRouterRefreshStream(authStream) for auto-redirect on auth change
```

**route_guards.dart:**
```dart
// AuthGuard: checks Supabase.instance.client.auth.currentSession
// OnboardingGuard: checks HiveConfig.settingsBox.get('onboardingDone', defaultValue: false)
// Both implemented as redirect callbacks in GoRouter
// Handle loading state: show splash screen while checking auth
```

---

## ════════════════════════════════════════
## PHASE 2 — DATA LAYER
## ════════════════════════════════════════

---

### TASK-009 [x]
**Title:** All Freezed models — complete type-safe data layer
**Priority:** CRITICAL
**Depends on:** TASK-004
**Files to create:** lib/data/models/ (12 files)

**Each model requirements:**
- `@freezed` annotation
- `factory Model.fromJson(Map<String, dynamic> json)` via `_$ModelFromJson`
- `factory Model.fromMap(Map<String, dynamic> map)` — alias for fromJson
- `Map<String, dynamic> toJson()` via `_$ModelToJson`
- `Map<String, dynamic> toMap()` — alias for toJson
- `copyWith` generated by freezed
- Snake_case ↔ camelCase via `@JsonKey(name: 'field_name')`
- Nullable fields use `String?` not `String`
- All DateTime fields parsed from ISO string

**TransactionModel — most important model:**
```dart
@freezed
class TransactionModel with _$TransactionModel {
  const factory TransactionModel({
    required String id,
    @JsonKey(name: 'user_id')     required String userId,
    @JsonKey(name: 'wallet_id')   String? walletId,
    @JsonKey(name: 'category_id') String? categoryId,
    @JsonKey(name: 'to_wallet_id') String? toWalletId,
    required double amount,
    required TransactionType type,
    String? description,
    String? note,
    required DateTime date,
    @JsonKey(name: 'project_tag')     String? projectTag,
    @JsonKey(name: 'is_reimbursable') @Default(false) bool isReimbursable,
    @JsonKey(name: 'reimbursed_at')   DateTime? reimbursedAt,
    @JsonKey(name: 'reimbursed_by')   String? reimbursedBy,
    @JsonKey(name: 'subscription_id') String? subscriptionId,
    @JsonKey(name: 'installment_id')  String? installmentId,
    @JsonKey(name: 'recurring_id')    String? recurringId,
    @JsonKey(name: 'savings_goal_id') String? savingsGoalId,
    @JsonKey(name: 'receipt_url')     String? receiptUrl,
    @JsonKey(name: 'location_lat')    double? locationLat,
    @JsonKey(name: 'location_lng')    double? locationLng,
    @JsonKey(name: 'location_name')   String? locationName,
    MoodType? mood,
    @Default(TransactionSource.manual) TransactionSource source,
    @JsonKey(name: 'raw_sms')         String? rawSms,
    @JsonKey(name: 'is_deleted')      @Default(false) bool isDeleted,
    @JsonKey(name: 'deleted_at')      DateTime? deletedAt,
    @JsonKey(name: 'created_at')      DateTime? createdAt,
    @JsonKey(name: 'updated_at')      DateTime? updatedAt,

    // Joined data (from Supabase select with *)
    CategoryModel? category,
    WalletModel?   wallet,
  }) = _TransactionModel;

  factory TransactionModel.fromJson(Map<String, dynamic> json) => _$TransactionModelFromJson(json);
  factory TransactionModel.fromMap(Map<String, dynamic> map)   => TransactionModel.fromJson(map);

  // Computed properties (in const extension)
}

// Add computed props via extension:
extension TransactionModelX on TransactionModel {
  bool get isExpense     => type.isExpense;
  bool get isIncome      => type.isIncome;
  bool get isTransfer    => type.isTransfer;
  bool get hasReceipt    => receiptUrl != null;
  bool get hasProject    => projectTag != null;
  bool get isPending     => reimbursedAt == null && isReimbursable;
  Color get amountColor  => type.color;
  String get signedAmount => isExpense ? '- ${amount.toCurrency()}' : '+ ${amount.toCurrency()}';
}
```

**All 12 models to create:**
1. profile_model.dart
2. wallet_model.dart — add computed: isBank, isCash, isMobileWallet
3. category_model.dart — add computed: isExpense, isIncome, colorValue(Color)
4. transaction_model.dart (above)
5. subscription_model.dart — add: monthlyCost, daysUntilRenewal, isExpiringSoon
6. installment_model.dart — add: remainingAmount, remainingInstallments, progressPercent
7. asset_model.dart — add: monthlyDepreciation, currentAge (months), isGold
8. savings_goal_model.dart — add: progressPercent, remainingAmount, monthsToDeadline
9. recurring_transaction_model.dart
10. shopping_item_model.dart
11. impulse_buy_model.dart — add: daysRemaining, isExpired, progressPercent
12. net_worth_model.dart

---

### TASK-010 [x]
**Title:** Hive local models — complete offline storage layer
**Priority:** HIGH
**Depends on:** TASK-009
**Files to create:**
- lib/data/hive/hive_transaction.dart
- lib/data/hive/hive_wallet.dart
- lib/data/hive/hive_category.dart
- lib/data/hive/hive_sync_queue_item.dart
- lib/data/hive/adapters/ (generated)

**Implementation for each:**
```dart
// hive_transaction.dart
@HiveType(typeId: 0)
class HiveTransaction extends HiveObject {
  @HiveField(0)  String id;
  @HiveField(1)  String userId;
  @HiveField(2)  String? walletId;
  @HiveField(3)  String? categoryId;
  @HiveField(4)  double amount;
  @HiveField(5)  String type;          // store as string, convert with TransactionType.fromJson()
  @HiveField(6)  String? description;
  @HiveField(7)  String? note;
  @HiveField(8)  DateTime date;
  @HiveField(9)  String? projectTag;
  @HiveField(10) bool isReimbursable;
  @HiveField(11) DateTime? reimbursedAt;
  @HiveField(12) String? receiptUrl;
  @HiveField(13) bool isDeleted;
  @HiveField(14) DateTime createdAt;
  @HiveField(15) DateTime updatedAt;
  // ... all fields

  HiveTransaction({required this.id, required this.userId, ...});

  // Convert to/from domain model
  TransactionModel toModel()               => TransactionModel.fromMap(_toMap());
  static HiveTransaction fromModel(TransactionModel m) => HiveTransaction(id: m.id, ...);
  Map<String, dynamic> _toMap()            => { 'id': id, 'user_id': userId, ... };
}
```

**HiveSyncQueueItem:**
```dart
@HiveType(typeId: 3)
class HiveSyncQueueItem extends HiveObject {
  @HiveField(0) String id;           // uuid
  @HiveField(1) String tableName;    // 'transactions', 'wallets', etc.
  @HiveField(2) String operation;    // 'insert', 'update', 'delete'
  @HiveField(3) String payload;      // jsonEncode(model.toMap())
  @HiveField(4) DateTime createdAt;
  @HiveField(5) int retryCount;      // max 3
  @HiveField(6) String? errorMessage; // last error for debugging
}
```

**After creating all files:**
- Run `dart run build_runner build --delete-conflicting-outputs`
- Verify adapters generated in lib/data/hive/adapters/
- Register all adapters in HiveConfig.init()

---

### TASK-011 [x]
**Title:** Supabase client provider + helper extensions
**Priority:** CRITICAL
**Depends on:** TASK-007
**Files to create:**
- lib/data/supabase_client.dart

```dart
// Riverpod provider
final supabaseClientProvider = Provider<SupabaseClient>((ref) {
  return Supabase.instance.client;
});

// Extension for easy access
extension SupabaseExt on SupabaseClient {
  String get currentUserId {
    final id = auth.currentUser?.id;
    if (id == null) throw const AuthException(message: 'User not authenticated');
    return id;
  }

  bool get isAuthenticated => auth.currentSession != null;

  // Typed query helpers
  SupabaseQueryBuilder from(String table) => this.from(table);

  Future<T> rpcTyped<T>(
    String function,
    {Map<String, dynamic> params = const {}, required T Function(dynamic) parse}
  ) async {
    final result = await rpc(function, params: params);
    return parse(result);
  }
}

// Static shortcut used everywhere in datasources
class Supa {
  static SupabaseClient get client => Supabase.instance.client;
  static String get userId        => client.currentUserId;
  static bool get isAuth          => client.isAuthenticated;
  static GoTrueClient get auth    => client.auth;
}
```

---

### TASK-012 [x]
**Title:** Remote datasources — all Supabase queries
**Priority:** HIGH
**Depends on:** TASK-009, TASK-011
**Files to create:** lib/data/datasources/remote/ (10 files)

**Base class all datasources extend:**
```dart
abstract class BaseRemoteDs {
  final SupabaseClient _client;
  BaseRemoteDs(this._client);

  String get userId => _client.currentUserId;

  // Wrap every query with error handling
  Future<T> safeQuery<T>(Future<T> Function() query) async {
    try {
      return await query().timeout(const Duration(seconds: 15));
    } on PostgrestException catch (e) {
      throw DatabaseException(message: e.message, code: e.code, originalError: e);
    } on TimeoutException {
      throw const NetworkException(message: 'Request timed out');
    } catch (e) {
      throw DatabaseException(message: e.toString(), originalError: e);
    }
  }
}
```

**transaction_remote_ds.dart — complete implementation:**
```dart
class TransactionRemoteDs extends BaseRemoteDs {
  TransactionRemoteDs(super.client);

  Future<List<TransactionModel>> getAll({
    DateTime? dateFrom,
    DateTime? dateTo,
    String?   categoryId,
    TransactionType? type,
    String?   projectTag,
    String?   searchQuery,
    bool      includeDeleted = false,
    int       page = 0,
    int       pageSize = 20,
  }) => safeQuery(() async {
    var query = _client
      .from('transactions')
      .select('*, categories(*), wallets(*)')
      .eq('user_id', userId);

    if (!includeDeleted) query = query.eq('is_deleted', false);
    if (dateFrom != null) query = query.gte('date', dateFrom.toIsoDateString());
    if (dateTo   != null) query = query.lte('date', dateTo.toIsoDateString());
    if (categoryId != null) query = query.eq('category_id', categoryId);
    if (type != null) query = query.eq('type', type.toJson());
    if (projectTag != null) query = query.eq('project_tag', projectTag);
    if (searchQuery != null) query = query.ilike('description', '%$searchQuery%');

    final data = await query
      .order('date', ascending: false)
      .order('created_at', ascending: false)
      .range(page * pageSize, (page + 1) * pageSize - 1);

    return (data as List).map((e) => TransactionModel.fromMap(e)).toList();
  });

  Future<TransactionModel> getById(String id) => safeQuery(() async {
    final data = await _client
      .from('transactions')
      .select('*, categories(*), wallets(*)')
      .eq('id', id)
      .single();
    return TransactionModel.fromMap(data);
  });

  Future<TransactionModel> insert(TransactionModel tx) => safeQuery(() async {
    final data = await _client
      .from('transactions')
      .insert(tx.toMap()..remove('category')..remove('wallet'))
      .select('*, categories(*), wallets(*)')
      .single();
    return TransactionModel.fromMap(data);
  });

  Future<TransactionModel> update(TransactionModel tx) => safeQuery(() async {
    final data = await _client
      .from('transactions')
      .update(tx.toMap()..remove('category')..remove('wallet'))
      .eq('id', tx.id)
      .select('*, categories(*), wallets(*)')
      .single();
    return TransactionModel.fromMap(data);
  });

  Future<void> softDelete(String id) => safeQuery(() async {
    await _client
      .from('transactions')
      .update({'is_deleted': true, 'deleted_at': DateTime.now().toIso8601String()})
      .eq('id', id);
  });

  Future<Map<String, dynamic>> getMonthlySummary(String month) => safeQuery(() async {
    final data = await _client
      .from('v_monthly_summary')
      .select()
      .eq('user_id', userId)
      .eq('month', month)
      .maybeSingle();
    return data ?? {'total_income': 0, 'total_expenses': 0, 'net_savings': 0, 'transaction_count': 0};
  });

  Future<List<Map<String, dynamic>>> getCategorySpending() => safeQuery(() async {
    final data = await _client
      .from('v_category_spending_current_month')
      .select()
      .eq('user_id', userId);
    return List<Map<String, dynamic>>.from(data);
  });

  Future<List<Map<String, dynamic>>> getDailySpending({
    required DateTime from,
    required DateTime to,
  }) => safeQuery(() async {
    final data = await _client
      .from('transactions')
      .select('date, amount, type')
      .eq('user_id', userId)
      .eq('is_deleted', false)
      .eq('type', 'expense')
      .gte('date', from.toIsoDateString())
      .lte('date', to.toIsoDateString())
      .order('date');
    return List<Map<String, dynamic>>.from(data);
  });

  // Realtime subscription
  RealtimeChannel subscribeToChanges({required void Function(TransactionModel) onInsert}) {
    return _client
      .channel('transactions:$userId')
      .onPostgresChanges(
        event: PostgresChangeEvent.insert,
        schema: 'public',
        table: 'transactions',
        filter: PostgresChangeFilter(type: PostgresChangeFilterType.eq, column: 'user_id', value: userId),
        callback: (payload) => onInsert(TransactionModel.fromMap(payload.newRecord)),
      )
      .subscribe();
  }
}
```

**Implement all 10 datasources with similar patterns:**
- wallet_remote_ds.dart: CRUD + getNetWorth() using v_net_worth view
- category_remote_ds.dart: CRUD + seedDefaults() via RPC call
- profile_remote_ds.dart: getById() + upsert() + updateScore() via RPC
- subscription_remote_ds.dart: CRUD + getUpcomingRenewals(days) + getTotalCosts()
- installment_remote_ds.dart: CRUD + getActive() + recordPayment()
- asset_remote_ds.dart: CRUD + updateGoldValue() + getTotalDepreciation()
- savings_goal_remote_ds.dart: CRUD + contribute(goalId, amount) + getAll()
- shopping_list_remote_ds.dart: CRUD + markPurchased(id, actualPrice, walletId)
- impulse_buy_remote_ds.dart: CRUD + decide(id, decision) + getPending()

---

### TASK-013 [x]
**Title:** Local datasources — complete Hive read/write layer
**Priority:** HIGH
**Depends on:** TASK-010
**Files to create:** lib/data/datasources/local/ (4 files)

**transaction_local_ds.dart:**
```dart
class TransactionLocalDs {
  Box<HiveTransaction> get _box => HiveConfig.txBox;

  List<TransactionModel> getAll() =>
    _box.values.where((t) => !t.isDeleted).map((t) => t.toModel()).toList()
      ..sort((a, b) => b.date.compareTo(a.date));

  List<TransactionModel> getByDateRange(DateTime from, DateTime to) =>
    _box.values
      .where((t) => !t.isDeleted && !t.date.isBefore(from) && !t.date.isAfter(to))
      .map((t) => t.toModel())
      .toList()
      ..sort((a, b) => b.date.compareTo(a.date));

  List<TransactionModel> getCurrentMonth() {
    final now = DateTime.now();
    return getByDateRange(now.startOfMonth, now.endOfMonth);
  }

  TransactionModel? getById(String id) =>
    _box.values.where((t) => t.id == id).firstOrNull?.toModel();

  Future<void> insert(TransactionModel model) async {
    await _box.put(model.id, HiveTransaction.fromModel(model));
  }

  Future<void> update(TransactionModel model) async {
    await _box.put(model.id, HiveTransaction.fromModel(model));
  }

  Future<void> delete(String id) async {
    await _box.delete(id);
  }

  Future<void> saveAll(List<TransactionModel> models) async {
    final map = { for (final m in models) m.id: HiveTransaction.fromModel(m) };
    await _box.putAll(map);
  }

  Future<void> clear() async => await _box.clear();

  // Analytics helpers (computed locally)
  double getTotalByType(TransactionType type, {DateTime? from, DateTime? to}) {
    var list = from != null ? getByDateRange(from, to ?? DateTime.now()) : getAll();
    return list.where((t) => t.type == type).fold(0.0, (sum, t) => sum + t.amount);
  }

  Map<String, double> getCategoryTotals({DateTime? from, DateTime? to}) {
    var list = from != null ? getByDateRange(from, to ?? DateTime.now()) : getAll();
    final map = <String, double>{};
    for (final t in list.where((t) => t.isExpense && t.categoryId != null)) {
      map[t.categoryId!] = (map[t.categoryId!] ?? 0) + t.amount;
    }
    return map;
  }
}
```

**sync_queue_ds.dart:**
```dart
class SyncQueueDs {
  Box<HiveSyncQueueItem> get _box => HiveConfig.syncBox;

  List<HiveSyncQueueItem> getPending() =>
    _box.values.where((item) => item.retryCount < 3).toList()
      ..sort((a, b) => a.createdAt.compareTo(b.createdAt)); // FIFO

  Future<void> add({
    required String table,
    required String operation,
    required Map<String, dynamic> payload,
  }) async {
    final item = HiveSyncQueueItem(
      id:        const Uuid().v4(),
      tableName: table,
      operation: operation,
      payload:   jsonEncode(payload),
      createdAt: DateTime.now(),
      retryCount: 0,
    );
    await _box.put(item.id, item);
  }

  Future<void> markSuccess(String id)               => _box.delete(id);
  Future<void> incrementRetry(String id, String errorMessage) async {
    final item = _box.get(id);
    if (item != null) {
      await _box.put(id, item..retryCount += 1 ..errorMessage = errorMessage);
    }
  }

  Future<void> clear()                              => _box.clear();
  int get pendingCount                              => getPending().length;
  bool get hasPending                               => pendingCount > 0;
}
```

---

### TASK-014 [x]
**Title:** Repositories — complete offline-first implementation
**Priority:** CRITICAL
**Depends on:** TASK-012, TASK-013
**Files to create:** lib/data/repositories/ (12 files)

**Base abstract class:**
```dart
abstract class BaseRepository {
  final SyncQueueDs _syncQueue;
  BaseRepository(this._syncQueue);

  // Template method: write offline-first
  Future<Either<Failure, T>> writeOfflineFirst<T>({
    required String table,
    required String operation,
    required Map<String, dynamic> payload,
    required Future<void> Function() localWrite,
    required Future<T> Function() remoteWrite,
  }) async {
    try {
      await localWrite();
    } catch (e) {
      return Left(CacheFailure(message: e.toString()));
    }
    try {
      final result = await remoteWrite();
      return Right(result);
    } catch (e) {
      // Remote failed — add to sync queue
      await _syncQueue.add(table: table, operation: operation, payload: payload);
      // Return local result anyway (optimistic)
      return Left(NetworkFailure()); // caller handles this gracefully
    }
  }
}
```

**transaction_repository.dart — complete:**
```dart
abstract class TransactionRepository {
  Future<Either<Failure, List<TransactionModel>>> getAll({
    DateTime? dateFrom, DateTime? dateTo,
    String? categoryId, TransactionType? type, String? projectTag,
    String? searchQuery, int page, int pageSize,
  });
  Future<Either<Failure, TransactionModel>> getById(String id);
  Future<Either<Failure, TransactionModel>> insert(TransactionModel tx);
  Future<Either<Failure, TransactionModel>> update(TransactionModel tx);
  Future<Either<Failure, void>> softDelete(String id);
  Future<Either<Failure, Map<String, dynamic>>> getMonthlySummary(String month);
  Future<Either<Failure, List<Map<String, dynamic>>>> getCategorySpending();
}

class TransactionRepositoryImpl extends BaseRepository implements TransactionRepository {
  final TransactionRemoteDs _remote;
  final TransactionLocalDs  _local;

  TransactionRepositoryImpl(this._remote, this._local, super._syncQueue);

  @override
  Future<Either<Failure, List<TransactionModel>>> getAll({...}) async {
    // 1. Return local cache immediately
    try {
      final cached = dateFrom != null
        ? _local.getByDateRange(dateFrom!, dateTo ?? DateTime.now())
        : _local.getAll();

      // 2. Fetch from remote in background (fire and forget)
      unawaited(_fetchAndCacheRemote(dateFrom: dateFrom, dateTo: dateTo));

      return Right(cached);
    } catch (e) {
      // Cache failed — try remote directly
      try {
        final remote = await _remote.getAll(dateFrom: dateFrom, dateTo: dateTo);
        unawaited(_local.saveAll(remote));
        return Right(remote);
      } catch (e) {
        return Left(ErrorHandler.handle(e));
      }
    }
  }

  Future<void> _fetchAndCacheRemote({DateTime? dateFrom, DateTime? dateTo}) async {
    try {
      final remote = await _remote.getAll(dateFrom: dateFrom, dateTo: dateTo);
      await _local.saveAll(remote);
    } catch (_) {} // silently fail background refresh
  }

  @override
  Future<Either<Failure, TransactionModel>> insert(TransactionModel tx) async {
    // Write locally first
    try { await _local.insert(tx); } catch (e) { return Left(CacheFailure()); }

    // Try remote
    try {
      final saved = await _remote.insert(tx);
      await _local.insert(saved); // update with server response (has trigger-updated fields)
      return Right(saved);
    } catch (e) {
      // Queue for later sync
      await _syncQueue.add(table: 'transactions', operation: 'insert', payload: tx.toMap());
      return Right(tx); // return optimistic result
    }
  }

  // ... implement update, softDelete, getMonthlySummary, getCategorySpending
}
```

**Riverpod providers for all repositories:**
```dart
// In lib/data/repositories/providers.dart
final syncQueueDsProvider = Provider((ref) => SyncQueueDs());

final transactionRemoteDsProvider = Provider((ref) =>
  TransactionRemoteDs(ref.watch(supabaseClientProvider)));

final transactionLocalDsProvider = Provider((ref) => TransactionLocalDs());

final transactionRepositoryProvider = Provider<TransactionRepository>((ref) =>
  TransactionRepositoryImpl(
    ref.watch(transactionRemoteDsProvider),
    ref.watch(transactionLocalDsProvider),
    ref.watch(syncQueueDsProvider),
  ));

// Repeat for all 12 repositories
```

---

## ════════════════════════════════════════
## PHASE 3 — SERVICES
## ════════════════════════════════════════

---

### TASK-015 [x]
**Title:** Sync service — complete offline-to-Supabase reconciliation
**Priority:** HIGH
**Depends on:** TASK-013, TASK-014
**Files to create:**
- lib/services/sync_service.dart

```dart
class SyncService {
  final SyncQueueDs        _queue;
  final SupabaseClient     _client;
  StreamSubscription?      _connectivitySub;
  bool                     _isSyncing = false;

  SyncService(this._queue, this._client);

  Future<void> init() async {
    // Listen to connectivity changes
    _connectivitySub = Connectivity().onConnectivityChanged.listen((result) {
      if (result != ConnectivityResult.none) {
        syncNow();
      }
    });
  }

  Future<SyncResult> syncNow() async {
    if (_isSyncing) return SyncResult.alreadyRunning();
    _isSyncing = true;

    int success = 0, failed = 0;
    final pending = _queue.getPending();

    for (final item in pending) {
      try {
        await _processItem(item);
        await _queue.markSuccess(item.id);
        success++;
      } catch (e) {
        await _queue.incrementRetry(item.id, e.toString());
        failed++;
      }
    }

    _isSyncing = false;
    return SyncResult(success: success, failed: failed);
  }

  Future<void> _processItem(HiveSyncQueueItem item) async {
    final payload = jsonDecode(item.payload) as Map<String, dynamic>;

    switch (item.operation) {
      case 'insert':
        await _client.from(item.tableName).insert(payload);
      case 'update':
        await _client.from(item.tableName)
          .update(payload).eq('id', payload['id']);
      case 'delete':
        await _client.from(item.tableName)
          .update({'is_deleted': true, 'deleted_at': DateTime.now().toIso8601String()})
          .eq('id', payload['id']);
    }
  }

  // Full re-sync: download all remote data and update local cache
  Future<void> syncAll() async {
    if (!_client.isAuthenticated) return;
    // Pull all tables and save to Hive
    // This is heavy — only run on first login or manual "sync all" button
    final userId = _client.currentUserId;
    await Future.wait([
      _syncTransactions(userId),
      _syncWallets(userId),
      _syncCategories(userId),
    ]);
  }

  Future<void> dispose() async => await _connectivitySub?.cancel();
}

final syncServiceProvider = Provider((ref) {
  final service = SyncService(
    ref.watch(syncQueueDsProvider),
    ref.watch(supabaseClientProvider),
  );
  ref.onDispose(service.dispose);
  return service;
});
```

---

### TASK-016 [x]
**Title:** SMS parser — regex patterns for all Egyptian banks
**Priority:** HIGH
**Depends on:** TASK-009
**Files to create:** lib/services/sms_parser_service.dart

```dart
class SmsParserService {
  // Regex patterns per bank
  static final _patterns = {
    'CIB': [
      // "Your CIB account has been debited EGP 1,250.00"
      RegExp(r'debited\s+EGP\s*([\d,]+\.?\d*)', caseSensitive: false),
      RegExp(r'EGP\s*([\d,]+\.?\d*)\s*has been deducted', caseSensitive: false),
    ],
    'BanqueMisr': [
      // "تم خصم 500 جنيه من حسابك"
      RegExp(r'تم خصم\s*([\d,]+\.?\d*)\s*جنيه'),
      RegExp(r'بقيمة\s*([\d,]+\.?\d*)\s*ج'),
    ],
    'NBE': [
      RegExp(r'([\d,]+\.?\d*)\s*EGP has been withdrawn'),
      RegExp(r'تم السحب\s*([\d,]+\.?\d*)'),
    ],
    'VodafoneCash': [
      // "تم تحويل 200 جنيه لـ 01012345678"
      RegExp(r'تم تحويل\s*([\d,]+)\s*جنيه'),
      RegExp(r'تم دفع\s*([\d,]+)\s*جنيه'),
      RegExp(r'Paid\s+EGP\s*([\d,]+)', caseSensitive: false),
    ],
    'Instapay': [
      RegExp(r'Amount:\s*([\d,]+\.?\d*)\s*EGP', caseSensitive: false),
      RegExp(r'EGP\s*([\d,]+\.?\d*)\s*sent', caseSensitive: false),
    ],
    'EtisalatCash': [
      RegExp(r'تم خصم\s*([\d,]+)\s*ج\.م'),
    ],
    'Aman': [
      RegExp(r'([\d,]+\.?\d*)\s*EGP\s*deducted', caseSensitive: false),
    ],
  };

  static final _merchantPatterns = [
    RegExp(r'at\s+([A-Za-z0-9\s]+?)(?:\s+on|\s+for|\s*$)', caseSensitive: false),
    RegExp(r'لـ\s+(.+?)(?:\s+بتاريخ|$)'),
    RegExp(r'Merchant:\s*(.+?)(?:\n|$)', caseSensitive: false),
  ];

  Future<bool> requestPermission() async {
    // Android only — telephony package
    return await Telephony.instance.requestPhoneAndSmsPermissions ?? false;
  }

  Future<List<SmsMessage>> fetchRecentSms({int maxCount = 50}) async {
    // Get SMS from last 24 hours only
    final since = DateTime.now().subtract(const Duration(hours: 24));
    return await Telephony.instance.getInboxSms(
      columns: [SmsColumn.ADDRESS, SmsColumn.BODY, SmsColumn.DATE],
      filter: SmsFilter.where(SmsColumn.DATE).greaterThan(since.millisecondsSinceEpoch.toString()),
      sortOrder: [OrderBy(SmsColumn.DATE, sort: Sort.DESC)],
    );
  }

  TransactionModel? parseSms(SmsMessage sms) {
    final body    = sms.body ?? '';
    final address = sms.address ?? '';

    // Detect bank
    final bank = _detectBank(address, body);
    if (bank == null) return null;

    // Extract amount
    final amount = _extractAmount(body, bank);
    if (amount == null || amount <= 0) return null;

    // Extract merchant (best effort)
    final merchant = _extractMerchant(body);

    return TransactionModel(
      id:          const Uuid().v4(),
      userId:      Supa.userId,
      amount:      amount,
      type:        TransactionType.expense,
      description: merchant ?? bank,
      date:        sms.date != null
                     ? DateTime.fromMillisecondsSinceEpoch(sms.date!)
                     : DateTime.now(),
      source:      TransactionSource.sms,
      rawSms:      body,
    );
  }

  String? _detectBank(String address, String body) {
    final combined = '${address.toLowerCase()} ${body.toLowerCase()}';
    if (combined.contains('cib'))         return 'CIB';
    if (combined.contains('banque misr') || combined.contains('بنك مصر')) return 'BanqueMisr';
    if (combined.contains('nbe') || combined.contains('البنك الأهلي')) return 'NBE';
    if (combined.contains('vodafone cash') || combined.contains('فودافون كاش')) return 'VodafoneCash';
    if (combined.contains('instapay'))    return 'Instapay';
    if (combined.contains('etisalat'))    return 'EtisalatCash';
    if (combined.contains('aman'))        return 'Aman';
    return null;
  }

  double? _extractAmount(String body, String bank) {
    final patterns = _patterns[bank] ?? [];
    for (final pattern in patterns) {
      final match = pattern.firstMatch(body);
      if (match != null) {
        final raw = match.group(1)?.replaceAll(',', '');
        return double.tryParse(raw ?? '');
      }
    }
    return null;
  }

  String? _extractMerchant(String body) {
    for (final pattern in _merchantPatterns) {
      final match = pattern.firstMatch(body);
      if (match != null) return match.group(1)?.trim();
    }
    return null;
  }
}

final smsParserProvider = Provider((ref) => SmsParserService());
```

---

### TASK-017 [x]
**Title:** Notification service — scheduling, channels, daily limit
**Priority:** HIGH
**Depends on:** TASK-001
**Files to create:** lib/services/notification_service.dart

```dart
class NotificationService {
  static final _plugin = FlutterLocalNotificationsPlugin();

  // Channel IDs
  static const String _channelBills    = 'bills';
  static const String _channelInsights = 'insights';
  static const String _channelStreak   = 'streak';
  static const String _channelBudget   = 'budget';

  // Notification IDs (stable per type)
  static const int idWeeklyDigest      = 1000;
  static const int idDailyInsight      = 1001;
  static const int idStreakReminder     = 1002;
  static const int idBudgetWarningBase = 2000; // + index
  static const int idBillBase          = 3000; // + bill id hash

  static Future<void> init() async {
    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios     = DarwinInitializationSettings(
      requestAlertPermission:  true,
      requestBadgePermission:  true,
      requestSoundPermission:  true,
    );
    await _plugin.initialize(
      const InitializationSettings(android: android, iOS: ios),
      onDidReceiveNotificationResponse: _onTap,
    );

    // Create channels (Android 8+)
    await _createChannels();
  }

  static Future<void> _createChannels() async {
    final androidPlugin = _plugin.resolvePlatformSpecificImplementation<
      AndroidFlutterLocalNotificationsPlugin>();

    await androidPlugin?.createNotificationChannel(
      const AndroidNotificationChannel(
        _channelBills, 'الفواتير والالتزامات',
        description: 'تنبيهات المدفوعات والأقساط',
        importance: Importance.high,
        playSound: true,
      ),
    );
    await androidPlugin?.createNotificationChannel(
      const AndroidNotificationChannel(
        _channelInsights, 'تحليلات مالية',
        description: 'رؤى وتقارير مالية',
        importance: Importance.low,
      ),
    );
    await androidPlugin?.createNotificationChannel(
      const AndroidNotificationChannel(
        _channelStreak, 'الإنجازات',
        description: 'سلاسل التسجيل والشارات',
        importance: Importance.defaultImportance,
      ),
    );
  }

  // Daily limit: check how many notifications sent today
  static bool _canSendToday() {
    final box          = HiveConfig.settingsBox;
    final todayKey     = 'notif_${DateTime.now().toIsoDateString()}';
    final sentToday    = box.get(todayKey, defaultValue: 0) as int;
    const maxPerDay    = 2;
    if (sentToday >= maxPerDay) return false;
    box.put(todayKey, sentToday + 1);
    return true;
  }

  static Future<void> scheduleSubscriptionReminder(SubscriptionModel sub) async {
    if (!_canSendToday()) return;
    final dueDate = sub.nextRenewalDate.subtract(Duration(days: sub.reminderDays));
    if (dueDate.isBefore(DateTime.now())) return;

    await _plugin.zonedSchedule(
      idBillBase + sub.name.hashCode,
      '🔔 اشتراك ${sub.name} ينتهي قريباً',
      'سيتجدد بعد ${sub.reminderDays} أيام بـ ${sub.cost.toCurrency()}',
      TZDateTime.from(dueDate.startOfDay, local),
      NotificationDetails(
        android: AndroidNotificationDetails(_channelBills, 'الفواتير',
          importance: Importance.high, priority: Priority.high),
        iOS: const DarwinNotificationDetails(),
      ),
      matchDateTimeComponents: DateTimeComponents.dateAndTime,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }

  static Future<void> scheduleInstallmentReminder(InstallmentModel inst) async {
    // Schedule for (dayOfMonth - reminderDays) of current month
  }

  static Future<void> showBudgetWarning(CategoryModel cat, double percentage) async {
    if (!_canSendToday()) return;
    final pct = (percentage * 100).toStringAsFixed(0);
    await _show(
      id:      idBudgetWarningBase + cat.id.hashCode,
      title:   '⚠️ تجاوزت $pct% من ميزانية ${cat.nameAr ?? cat.name}',
      body:    'راجع مصاريفك في هذا التصنيف',
      channel: _channelBudget,
    );
  }

  static Future<void> showStreakMilestone(int days) async {
    final messages = {
      7:   '🔥 أسبوع كامل من التسجيل!',
      14:  '⭐ أسبوعين متتاليين!',
      30:  '💎 شهر كامل من الانضباط المالي!',
      60:  '🏆 شهران — أنت بطل!',
      100: '👑 ١٠٠ يوم — أسطورة مالية!',
    };
    if (!messages.containsKey(days)) return;
    await _show(
      id:      idStreakReminder,
      title:   messages[days]!,
      body:    'استمر في تسجيل معاملاتك يومياً',
      channel: _channelStreak,
    );
  }

  static Future<void> _show({
    required int id, required String title, required String body, required String channel,
  }) async {
    await _plugin.show(id, title, body, NotificationDetails(
      android: AndroidNotificationDetails(channel, channel,
        importance: Importance.defaultImportance),
      iOS: const DarwinNotificationDetails(),
    ));
  }

  static void _onTap(NotificationResponse response) {
    // Navigate based on payload
  }

  static Future<void> cancelAll()         => _plugin.cancelAll();
  static Future<void> cancelById(int id)  => _plugin.cancel(id);
}
```

---

### TASK-018 [x]
**Title:** Geo service — location detection and category suggestion
**Priority:** MEDIUM
**Depends on:** TASK-009
**Files to create:** lib/services/geo_service.dart

```dart
class GeoService {
  static const double _radiusMeters = 50.0;

  Future<bool> requestPermission() async {
    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    return permission == LocationPermission.whileInUse ||
           permission == LocationPermission.always;
  }

  Future<Position?> getCurrentPosition() async {
    try {
      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: const Duration(seconds: 5),
      );
    } catch (_) {
      return null;
    }
  }

  // Check if current position matches any saved location
  Future<KnownLocationModel?> checkNearbyLocation(Position current) async {
    final box       = HiveConfig.cacheBox;
    final locations = (box.get('known_locations') as List? ?? [])
      .map((e) => KnownLocationModel.fromMap(Map<String, dynamic>.from(e)))
      .toList();

    for (final loc in locations) {
      final dist = Geolocator.distanceBetween(
        current.latitude, current.longitude,
        loc.lat, loc.lng,
      );
      if (dist <= _radiusMeters) {
        // Increment visit count
        await _incrementVisit(loc.id);
        return loc;
      }
    }
    return null;
  }

  Future<void> saveLocation({
    required String    name,
    required Position  position,
    required String    categoryId,
    String?            userId,
  }) async {
    final loc = KnownLocationModel(
      id:         const Uuid().v4(),
      userId:     userId ?? Supa.userId,
      name:       name,
      categoryId: categoryId,
      lat:        position.latitude,
      lng:        position.longitude,
      radiusMeters: _radiusMeters.toInt(),
      visitCount: 1,
    );

    final box       = HiveConfig.cacheBox;
    final locations = (box.get('known_locations') as List? ?? []);
    locations.add(loc.toMap());
    await box.put('known_locations', locations);

    // Also save to Supabase
    try {
      await Supa.client.from('known_locations').insert(loc.toMap());
    } catch (_) {} // non-critical
  }

  double distanceBetween(Position a, Position b) =>
    Geolocator.distanceBetween(a.latitude, a.longitude, b.latitude, b.longitude);

  Future<void> _incrementVisit(String locationId) async {
    final box       = HiveConfig.cacheBox;
    final locations = (box.get('known_locations') as List? ?? []);
    final updated   = locations.map((e) {
      final map = Map<String, dynamic>.from(e);
      if (map['id'] == locationId) map['visit_count'] = (map['visit_count'] ?? 1) + 1;
      return map;
    }).toList();
    await box.put('known_locations', updated);
  }
}

final geoServiceProvider = Provider((ref) => GeoService());
```

---

### TASK-019 [x]
**Title:** OCR service — receipt scanning and data extraction
**Priority:** MEDIUM
**Depends on:** TASK-001
**Files to create:** lib/services/ocr_service.dart

```dart
class OcrService {
  final _recognizer = TextRecognizer(script: TextRecognitionScript.latin);

  Future<OcrResult?> scanFromCamera() async {
    final picker = ImagePicker();
    final image  = await picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 85,
    );
    if (image == null) return null;
    return _processImage(File(image.path));
  }

  Future<OcrResult?> scanFromGallery() async {
    final picker = ImagePicker();
    final image  = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );
    if (image == null) return null;
    return _processImage(File(image.path));
  }

  Future<OcrResult?> _processImage(File imageFile) async {
    try {
      final inputImage = InputImage.fromFile(imageFile);
      final recognized = await _recognizer.processImage(inputImage);
      final text       = recognized.text;

      return OcrResult(
        rawText:  text,
        amount:   _parseAmount(text),
        date:     _parseDate(text),
        merchant: _parseMerchant(text),
      );
    } catch (e) {
      return null;
    }
  }

  double? _parseAmount(String text) {
    final patterns = [
      RegExp(r'Total[:\s]*([\d,]+\.?\d*)', caseSensitive: false),
      RegExp(r'الإجمالي[:\s]*([\d,]+\.?\d*)'),
      RegExp(r'المبلغ[:\s]*([\d,]+\.?\d*)'),
      RegExp(r'EGP\s*([\d,]+\.?\d*)', caseSensitive: false),
      RegExp(r'([\d,]+\.?\d*)\s*ج\.م'),
      RegExp(r'Grand Total[:\s]*([\d,]+\.?\d*)', caseSensitive: false),
    ];

    double? best;
    for (final p in patterns) {
      final match = p.firstMatch(text);
      if (match != null) {
        final val = double.tryParse(match.group(1)?.replaceAll(',', '') ?? '');
        if (val != null && (best == null || val > best)) best = val;
      }
    }
    return best;
  }

  DateTime? _parseDate(String text) {
    final patterns = [
      RegExp(r'(\d{1,2})[/\-](\d{1,2})[/\-](\d{2,4})'),
      RegExp(r'(\d{4})[/\-](\d{1,2})[/\-](\d{1,2})'),
    ];
    for (final p in patterns) {
      final m = p.firstMatch(text);
      if (m != null) {
        try { return DateTime.parse('${m.group(3)}-${m.group(2)}-${m.group(1)}'); }
        catch (_) {}
      }
    }
    return null;
  }

  String? _parseMerchant(String text) {
    // Take the first non-empty line that looks like a business name
    final lines = text.split('\n').map((l) => l.trim()).where((l) => l.length > 2).toList();
    return lines.firstOrNull;
  }

  void dispose() => _recognizer.close();
}

@freezed
class OcrResult with _$OcrResult {
  const factory OcrResult({
    required String rawText,
    double?  amount,
    DateTime? date,
    String?  merchant,
  }) = _OcrResult;
}

final ocrServiceProvider = Provider((ref) => OcrService());
```

---

### TASK-020 [x]
**Title:** Voice service — Arabic speech-to-text with NLP parsing
**Priority:** MEDIUM
**Depends on:** TASK-009
**Files to create:** lib/services/voice_service.dart

```dart
class VoiceService {
  final SpeechToText _speech = SpeechToText();
  bool _isInitialized = false;

  Future<bool> init() async {
    _isInitialized = await _speech.initialize(
      onError:  (e) => debugPrint('Voice error: $e'),
      onStatus: (s) => debugPrint('Voice status: $s'),
    );
    return _isInitialized;
  }

  bool get isAvailable => _isInitialized;

  Future<void> startListening({
    required void Function(String text) onResult,
    void Function()? onDone,
  }) async {
    if (!_isInitialized) await init();
    await _speech.listen(
      onResult:     (r) { if (r.finalResult) onResult(r.recognizedWords); },
      localeId:     'ar_EG',
      listenFor:    const Duration(seconds: 10),
      pauseFor:     const Duration(seconds: 2),
      onSoundLevelChange: null,
    );
  }

  Future<void> stopListening() => _speech.stop();

  VoiceParseResult parseVoiceInput(String text) {
    final normalized = _normalizeNumbers(text.trim());

    // Patterns: "صرفت 150 على أكل"
    final patterns = [
      RegExp(r'(?:صرفت|دفعت)\s+([\d.]+)\s+(?:على|في|لـ|بـ|ب)\s+(.+)$'),
      RegExp(r'(?:اشتريت)\s+(.+)\s+بـ?\s*([\d.]+)$'),
      RegExp(r'(?:صرفت|دفعت)\s+([\d.]+)\s+(.+)$'),
      RegExp(r'([\d.]+)\s+(?:على|في)\s+(.+)$'),
    ];

    for (int i = 0; i < patterns.length; i++) {
      final match = patterns[i].firstMatch(normalized);
      if (match != null) {
        if (i == 1) {
          // "اشتريت X بـ Y" — groups flipped
          return VoiceParseResult(
            amount:      double.tryParse(match.group(2) ?? '') ?? 0,
            description: match.group(1)?.trim(),
            categoryHint: _inferCategory(match.group(1) ?? ''),
          );
        }
        return VoiceParseResult(
          amount:      double.tryParse(match.group(1) ?? '') ?? 0,
          description: match.group(2)?.trim(),
          categoryHint: _inferCategory(match.group(2) ?? ''),
        );
      }
    }

    // Fallback: just try to extract any number
    final anyNumber = RegExp(r'([\d.]+)').firstMatch(normalized);
    return VoiceParseResult(
      amount: double.tryParse(anyNumber?.group(1) ?? '') ?? 0,
      description: text,
    );
  }

  String _normalizeNumbers(String text) {
    // Convert Arabic number words to digits
    final wordMap = {
      'واحد': '1', 'اتنين': '2', 'تلاتة': '3', 'أربعة': '4', 'خمسة': '5',
      'ستة': '6', 'سبعة': '7', 'تمانية': '8', 'تسعة': '9', 'عشرة': '10',
      'عشرين': '20', 'تلاتين': '30', 'أربعين': '40', 'خمسين': '50',
      'ستين': '60', 'سبعين': '70', 'تمانين': '80', 'تسعين': '90',
      'مية': '100', 'ميتين': '200', 'تلتمية': '300', 'أربعمية': '400',
      'خمسمية': '500', 'ستمية': '600', 'سبعمية': '700', 'تمانمية': '800',
      'تسعمية': '900', 'ألف': '1000', 'ألفين': '2000',
      'خمستلاف': '5000', 'عشرتلاف': '10000',
    };
    // Also handle: "مية وخمسين" → "150"
    var result = text.toWesternNumerals();
    wordMap.forEach((word, digit) {
      result = result.replaceAll(word, digit);
    });
    return result;
  }

  String? _inferCategory(String description) {
    final lower = description.toLowerCase();
    if (lower.contains('أكل') || lower.contains('طعام') || lower.contains('فول') ||
        lower.contains('كشري') || lower.contains('مطعم')) return 'أكل برا';
    if (lower.contains('أوردر') || lower.contains('ديليفري') || lower.contains('delivery')) return 'أوردر';
    if (lower.contains('سوبر') || lower.contains('كارفور') || lower.contains('بقالة')) return 'سوبرماركت';
    if (lower.contains('أوبر') || lower.contains('انديرف') || lower.contains('تاكسي')) return 'مواصلات';
    if (lower.contains('بنزين') || lower.contains('وقود')) return 'بنزين';
    if (lower.contains('دكتور') || lower.contains('دواء') || lower.contains('صيدلية')) return 'صحة';
    return null;
  }
}

@freezed
class VoiceParseResult with _$VoiceParseResult {
  const factory VoiceParseResult({
    required double amount,
    String? description,
    String? categoryHint,
  }) = _VoiceParseResult;
}

final voiceServiceProvider = Provider((ref) => VoiceService());
```

---

### TASK-021 [x]
**Title:** Gold price & exchange rate services with daily caching
**Priority:** MEDIUM
**Depends on:** TASK-007
**Files to create:**
- lib/services/gold_price_service.dart
- lib/services/exchange_rate_service.dart

```dart
// gold_price_service.dart
class GoldPriceService {
  static const String _cacheKey      = 'gold_price_egp';
  static const String _updatedKey    = 'gold_price_updated';
  static const String _baseUrl       = 'https://www.goldapi.io/api/XAU/EGP';

  // Returns gold price per gram in EGP
  Future<double> fetchGoldPriceEGP() async {
    // Check cache first — refresh max once per day
    final cached  = _getCachedPrice();
    if (cached != null) return cached;

    try {
      final response = await http.get(
        Uri.parse(_baseUrl),
        headers: {'x-access-token': AppConfig.goldApiKey},
      ).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data      = jsonDecode(response.body);
        // API returns price per troy ounce — convert to gram
        final perOunce  = (data['price'] as num).toDouble();
        final perGram   = perOunce / 31.1035; // 1 troy ounce = 31.1035 grams

        // Cache result
        await _cache(perGram);
        return perGram;
      }
    } catch (_) {}

    return cached ?? 0.0; // fallback to cached or 0
  }

  double? _getCachedPrice() {
    final box         = HiveConfig.cacheBox;
    final updated     = box.get(_updatedKey) as DateTime?;
    if (updated == null) return null;
    if (DateTime.now().difference(updated).inHours < 24) {
      return box.get(_cacheKey) as double?;
    }
    return null;
  }

  Future<void> _cache(double price) async {
    final box = HiveConfig.cacheBox;
    await box.put(_cacheKey, price);
    await box.put(_updatedKey, DateTime.now());
  }

  double? getCachedPrice()       => HiveConfig.cacheBox.get(_cacheKey) as double?;
  DateTime? lastUpdateTime()     => HiveConfig.cacheBox.get(_updatedKey) as DateTime?;

  // Calculate total gold value
  double calculateGoldValue(double grams, double pricePerGram) => grams * pricePerGram;
}
```

---

### TASK-022 [x]
**Title:** Export service — PDF reports and CSV files
**Priority:** MEDIUM
**Depends on:** TASK-009
**Files to create:** lib/services/export_service.dart

```dart
class ExportService {
  Future<File> exportToPdf({
    required List<TransactionModel> transactions,
    required DateTime from,
    required DateTime to,
    required ProfileModel profile,
  }) async {
    final pdf = pw.Document();

    // Calculate summary
    final income   = transactions.where((t) => t.isIncome).fold(0.0, (s, t) => s + t.amount);
    final expenses = transactions.where((t) => t.isExpense).fold(0.0, (s, t) => s + t.amount);
    final savings  = income - expenses;

    // Group by category
    final byCategory = <String, double>{};
    for (final t in transactions.where((t) => t.isExpense)) {
      final cat = t.category?.nameAr ?? t.category?.name ?? 'أخرى';
      byCategory[cat] = (byCategory[cat] ?? 0) + t.amount;
    }

    pdf.addPage(
      pw.MultiPage(
        pageFormat:  PdfPageFormat.a4,
        textDirection: pw.TextDirection.rtl,
        build: (ctx) => [
          // Header
          _buildHeader(from, to, profile.fullName),

          pw.SizedBox(height: 20),

          // Summary table
          _buildSummaryTable(income, expenses, savings),

          pw.SizedBox(height: 20),

          // Category breakdown
          _buildCategoryTable(byCategory),

          pw.SizedBox(height: 20),

          // Transaction list
          _buildTransactionTable(transactions),
        ],
        footer: (ctx) => pw.Text(
          'تم الإنشاء بواسطة FlowSpend — ${DateTime.now().toArabicDateFull()}',
          style: pw.TextStyle(fontSize: 8, color: PdfColors.grey),
        ),
      ),
    );

    // Save to temp directory
    final dir  = await getTemporaryDirectory();
    final file = File('${dir.path}/flowspend_report_${from.toIsoDateString()}.pdf');
    await file.writeAsBytes(await pdf.save());
    return file;
  }

  Future<File> exportToCsv({
    required List<TransactionModel> transactions,
    required DateTime from,
    required DateTime to,
  }) async {
    final buffer = StringBuffer();
    // Header row (Arabic)
    buffer.writeln('التاريخ,النوع,الوصف,التصنيف,المحفظة,المبلغ,مشروع,ملاحظة');

    for (final t in transactions) {
      buffer.writeln([
        t.date.toIsoDateString(),
        t.type.toArabicLabel(),
        '"${t.description ?? ''}"',
        '"${t.category?.nameAr ?? ''}"',
        '"${t.wallet?.nameAr ?? ''}"',
        t.amount.toStringAsFixed(2),
        '"${t.projectTag ?? ''}"',
        '"${t.note ?? ''}"',
      ].join(','));
    }

    final dir  = await getTemporaryDirectory();
    final file = File('${dir.path}/flowspend_${from.toIsoDateString()}.csv');
    await file.writeAsString(buffer.toString());
    return file;
  }

  Future<void> shareFile(File file) async {
    await Share.shareXFiles([XFile(file.path)]);
  }
}
```

---

### TASK-023 [x]
**Title:** AI service — Gemini integration with Arabic prompts
**Priority:** MEDIUM
**Depends on:** TASK-009
**Files to create:** lib/services/ai_service.dart

```dart
class AiService {
  late final GenerativeModel _model;
  bool _initialized = false;

  Future<void> init() async {
    if (!AppConfig.hasGeminiKey) return;
    _model = GenerativeModel(
      model:  'gemini-1.5-flash',
      apiKey: AppConfig.geminiApiKey,
      generationConfig: GenerationConfig(
        maxOutputTokens: 500,
        temperature:     0.7,
      ),
    );
    _initialized = true;
  }

  Future<List<String>> getMonthlyInsights(MonthlySummaryData summary) async {
    if (!_initialized) return _defaultInsights();

    final prompt = '''
أنت مستشار مالي شخصي للمستخدم. بناءً على البيانات التالية لشهر ${summary.month}:

- الدخل الإجمالي: ${summary.income.toCurrency()}
- المصاريف الإجمالية: ${summary.expenses.toCurrency()}
- التوفير: ${summary.savings.toCurrency()}
- أعلى تصنيف مصاريف: ${summary.topCategory} (${summary.topCategoryAmount.toCurrency()})
- الشهر السابق كان: ${summary.vsLastMonth > 0 ? 'أعلى' : 'أقل'} بنسبة ${summary.vsLastMonth.abs().toStringAsFixed(1)}%

اكتب 3 ملاحظات مالية قصيرة وعملية باللغة العربية المصرية. كل ملاحظة في سطر منفصل.
كن صريحاً ومباشراً. لا تستخدم رموز نجمة أو تنسيق خاص.
    ''';

    try {
      final response = await _model.generateContent([Content.text(prompt)]);
      final text     = response.text ?? '';
      return text.split('\n').where((l) => l.trim().isNotEmpty).take(3).toList();
    } catch (_) {
      return _defaultInsights();
    }
  }

  Future<AffordabilityResult> canAffordAnalysis({
    required String itemName,
    required double itemPrice,
    required double netWorth,
    required double monthlyIncome,
    required double monthlyExpenses,
  }) async {
    final monthlySavings = monthlyIncome - monthlyExpenses;
    final weeksNeeded    = monthlySavings > 0
      ? (itemPrice / (monthlySavings / 4)).ceil()
      : null;

    if (!_initialized) {
      return AffordabilityResult(
        canAfford:   netWorth >= itemPrice,
        score:       ((netWorth / itemPrice.clamp(1, double.infinity)) * 100).clamp(0, 100).toInt(),
        advice:      netWorth >= itemPrice ? 'تقدر تشتريه' : 'اوفر لمدة ${weeksNeeded ?? '?'} أسابيع',
        weeksNeeded: weeksNeeded,
      );
    }

    final prompt = '''
المستخدم يريد شراء: $itemName بسعر ${itemPrice.toCurrency()}
صافي ثروته الحالية: ${netWorth.toCurrency()}
دخله الشهري: ${monthlyIncome.toCurrency()}
مصاريفه الشهرية: ${monthlyExpenses.toCurrency()}
توفيره الشهري: ${monthlySavings.toCurrency()}

هل يستطيع تحمل هذا الشراء؟ أجب بالعربية المصرية في جملة أو جملتين. كن صريحاً وعملياً.
    ''';

    try {
      final response = await _model.generateContent([Content.text(prompt)]);
      return AffordabilityResult(
        canAfford:   netWorth >= itemPrice,
        score:       ((netWorth / itemPrice.clamp(1, double.infinity)) * 100).clamp(0, 100).toInt(),
        advice:      response.text ?? '',
        weeksNeeded: weeksNeeded,
      );
    } catch (_) {
      return AffordabilityResult(
        canAfford:   netWorth >= itemPrice,
        score:       50,
        advice:      'تحقق من وضعك المالي',
        weeksNeeded: weeksNeeded,
      );
    }
  }

  Future<String> judgeReceipt(List<TransactionModel> recentTransactions) async {
    if (!_initialized || recentTransactions.isEmpty) return _defaultJudgement();

    final summary = recentTransactions.take(10).map((t) =>
      '- ${t.description ?? 'مصروف'}: ${t.amount.toCurrency()}'
    ).join('\n');

    final prompt = '''
أنت محاسب ساخر بقدر من الفكاهة. شاهد فواتير هذا المستخدم:
$summary

اكتب تعليقاً قصيراً (جملة أو جملتين) بالعربية المصرية. كن صريحاً وخفيف الدم. 
ممكن تمدح أو تنتقد حسب المصاريف. لا تكن قاسياً.
    ''';

    try {
      final response = await _model.generateContent([Content.text(prompt)]);
      return response.text ?? _defaultJudgement();
    } catch (_) {
      return _defaultJudgement();
    }
  }

  List<String> _defaultInsights() => [
    'راجع مصاريفك الثابتة وشوف إيه اللي ممكن تقلله',
    'حاول توفر 20% من دخلك الشهري على الأقل',
    'الاشتراكات اللي مش بتستخدمها — الغيها دلوقتي',
  ];

  String _defaultJudgement() => 'مصاريفك عادية — استمر في التسجيل!';
}

@freezed
class AffordabilityResult with _$AffordabilityResult {
  const factory AffordabilityResult({
    required bool   canAfford,
    required int    score,
    required String advice,
    int?            weeksNeeded,
  }) = _AffordabilityResult;
}

final aiServiceProvider = Provider((ref) => AiService());
```

---

### TASK-024 [x]
**Title:** Background service — WorkManager tasks for all automation
**Priority:** HIGH
**Depends on:** TASK-016, TASK-017, TASK-021
**Files to create:** lib/services/background_service.dart

```dart
// Top-level function required by WorkManager
@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((taskName, inputData) async {
    // Initialize dependencies for background context
    await AppConfig.load();
    await SupabaseConfig.init();
    await HiveConfig.init();

    switch (taskName) {
      case BackgroundService.taskSmsSync:
        return _runSmsSync();
      case BackgroundService.taskRecurringCheck:
        return _runRecurringCheck();
      case BackgroundService.taskSubscriptionReminder:
        return _runSubscriptionReminder();
      case BackgroundService.taskInstallmentReminder:
        return _runInstallmentReminder();
      case BackgroundService.taskSyncQueue:
        return _runSyncQueue();
      case BackgroundService.taskGoldRate:
        return _runGoldRateUpdate();
      default:
        return Future.value(true);
    }
  });
}

class BackgroundService {
  static const String taskSmsSync              = 'sms_sync';
  static const String taskRecurringCheck       = 'recurring_check';
  static const String taskSubscriptionReminder = 'subscription_reminder';
  static const String taskInstallmentReminder  = 'installment_reminder';
  static const String taskSyncQueue            = 'sync_queue';
  static const String taskGoldRate             = 'gold_rate_update';

  static Future<void> registerAllTasks() async {
    await Workmanager().initialize(callbackDispatcher, isInDebugMode: kDebugMode);

    // SMS sync — every 30 minutes
    await Workmanager().registerPeriodicTask(
      taskSmsSync, taskSmsSync,
      frequency:         const Duration(minutes: 30),
      constraints:       Constraints(networkType: NetworkType.not_required),
      existingWorkPolicy: ExistingWorkPolicy.keep,
    );

    // Recurring transactions check — daily at 8am
    await Workmanager().registerPeriodicTask(
      taskRecurringCheck, taskRecurringCheck,
      frequency:          const Duration(hours: 24),
      initialDelay:       _delayUntilHour(8),
      existingWorkPolicy: ExistingWorkPolicy.keep,
    );

    // Subscription reminders — daily at 9am
    await Workmanager().registerPeriodicTask(
      taskSubscriptionReminder, taskSubscriptionReminder,
      frequency:          const Duration(hours: 24),
      initialDelay:       _delayUntilHour(9),
      existingWorkPolicy: ExistingWorkPolicy.keep,
    );

    // Installment reminders — daily at 9am
    await Workmanager().registerPeriodicTask(
      taskInstallmentReminder, taskInstallmentReminder,
      frequency:          const Duration(hours: 24),
      initialDelay:       _delayUntilHour(9),
      existingWorkPolicy: ExistingWorkPolicy.keep,
    );

    // Sync queue — every 15 minutes (when online)
    await Workmanager().registerPeriodicTask(
      taskSyncQueue, taskSyncQueue,
      frequency:          const Duration(minutes: 15),
      constraints:        Constraints(networkType: NetworkType.connected),
      existingWorkPolicy: ExistingWorkPolicy.keep,
    );

    // Gold rate — daily at 10am
    await Workmanager().registerPeriodicTask(
      taskGoldRate, taskGoldRate,
      frequency:          const Duration(hours: 24),
      initialDelay:       _delayUntilHour(10),
      constraints:        Constraints(networkType: NetworkType.connected),
      existingWorkPolicy: ExistingWorkPolicy.keep,
    );
  }

  static Duration _delayUntilHour(int hour) {
    final now    = DateTime.now();
    var   target = DateTime(now.year, now.month, now.day, hour);
    if (target.isBefore(now)) target = target.add(const Duration(days: 1));
    return target.difference(now);
  }
}

// Background task implementations (idempotent)
Future<bool> _runSmsSync() async {
  if (!Supa.isAuth) return true;
  final parser  = SmsParserService();
  final hasPerms = await parser.requestPermission();
  if (!hasPerms) return true;

  final messages = await parser.fetchRecentSms();
  for (final sms in messages) {
    final tx = parser.parseSms(sms);
    if (tx != null) {
      // Save as pending — user confirms in-app
      final box = HiveConfig.cacheBox;
      final pending = List.from(box.get('pending_sms_tx', defaultValue: []));
      pending.add(tx.toMap());
      await box.put('pending_sms_tx', pending);
    }
  }
  return true;
}

Future<bool> _runRecurringCheck() async {
  if (!Supa.isAuth) return true;
  final today = DateTime.now();

  final recurring = await Supa.client
    .from('recurring_transactions')
    .select()
    .eq('user_id', Supa.userId)
    .eq('is_active', true)
    .lte('next_date', today.toIsoDateString());

  for (final r in recurring) {
    final model = RecurringTransactionModel.fromMap(r);
    if (model.autoAdd) {
      // Auto-create transaction
      await Supa.client.from('transactions').insert({
        'id':          const Uuid().v4(),
        'user_id':     Supa.userId,
        'wallet_id':   model.walletId,
        'category_id': model.categoryId,
        'amount':      model.amount,
        'type':        model.type.toJson(),
        'description': model.description,
        'date':        today.toIsoDateString(),
        'source':      'recurring',
        'recurring_id': model.id,
      });
    }
    // Update next_date
    final nextDate = _calculateNextDate(model);
    await Supa.client.from('recurring_transactions')
      .update({'next_date': nextDate.toIsoDateString(), 'last_run_date': today.toIsoDateString()})
      .eq('id', model.id);
  }
  return true;
}

DateTime _calculateNextDate(RecurringTransactionModel model) {
  final last = model.nextDate;
  return switch (model.frequency) {
    FrequencyType.daily   => last.add(const Duration(days: 1)),
    FrequencyType.weekly  => last.add(const Duration(days: 7)),
    FrequencyType.monthly => DateTime(last.year, last.month + 1, model.dayOfMonth ?? last.day),
    FrequencyType.yearly  => DateTime(last.year + 1, last.month, last.day),
  };
}
```

---

## ════════════════════════════════════════
## PHASE 4 — SHARED WIDGETS
## ════════════════════════════════════════

---

### TASK-025 [x]
**Title:** Base card widgets — AppCard, GlassCard, SectionHeader
**Priority:** HIGH
**Depends on:** TASK-002, TASK-003
**Files to create:**
- lib/shared/widgets/app_card.dart
- lib/shared/widgets/glass_card.dart
- lib/shared/widgets/section_header.dart

```dart
// app_card.dart
class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final Color? color;
  final Color? borderColor;
  final double? borderRadius;
  final double elevation;
  final bool hasShadow;
  final double? width;
  final double? height;

  const AppCard({
    super.key,
    required this.child,
    this.padding,
    this.onTap,
    this.color,
    this.borderColor,
    this.borderRadius,
    this.elevation = 0,
    this.hasShadow = true,
    this.width,
    this.height,
  });

  @override
  Widget build(BuildContext context) {
    final card = Container(
      width:  width,
      height: height,
      decoration: BoxDecoration(
        color:        color ?? AppColors.surface,
        borderRadius: BorderRadius.circular(borderRadius ?? AppRadius.xl),
        border:       Border.all(color: borderColor ?? AppColors.divider),
        boxShadow:    hasShadow ? AppShadows.card : null,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(borderRadius ?? AppRadius.xl),
        child: Padding(
          padding: padding ?? const EdgeInsets.all(AppSpacing.md),
          child:   child,
        ),
      ),
    );

    if (onTap == null) return card;

    return Material(
      color:        Colors.transparent,
      borderRadius: BorderRadius.circular(borderRadius ?? AppRadius.xl),
      child:        InkWell(
        onTap:        onTap,
        borderRadius: BorderRadius.circular(borderRadius ?? AppRadius.xl),
        splashColor:  AppColors.primary.withOpacity(0.1),
        child:        card,
      ),
    );
  }
}

// glass_card.dart — glassmorphism effect
class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onTap;
  final Color? glowColor;
  final double blurSigma;

  const GlassCard({...});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppRadius.xl),
        gradient:     LinearGradient(
          begin:  Alignment.topLeft,
          end:    Alignment.bottomRight,
          colors: [
            (glowColor ?? AppColors.primary).withOpacity(0.12),
            (glowColor ?? AppColors.primary).withOpacity(0.04),
          ],
        ),
        border: Border.all(
          color: (glowColor ?? AppColors.primary).withOpacity(0.25),
          width: 1.0,
        ),
        boxShadow: [
          BoxShadow(
            color:       (glowColor ?? AppColors.primary).withOpacity(0.15),
            blurRadius:  20,
            spreadRadius: -5,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(AppRadius.xl),
        child:        BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blurSigma, sigmaY: blurSigma),
          child:  Padding(
            padding: padding ?? const EdgeInsets.all(AppSpacing.md),
            child:   child,
          ),
        ),
      ),
    );
  }
}
```

---

### TASK-026 [x]
**Title:** Button widgets — gradient, icon, bottom sheet wrapper
**Priority:** HIGH
**Depends on:** TASK-002
**Files to create:**
- lib/shared/widgets/gradient_button.dart
- lib/shared/widgets/icon_button_circle.dart
- lib/shared/widgets/app_bottom_sheet.dart
- lib/shared/widgets/confirm_dialog.dart
- lib/shared/widgets/snackbar_helper.dart

```dart
// gradient_button.dart
class GradientButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final bool isLoading;
  final IconData? icon;
  final double height;
  final List<Color>? gradientColors;

  const GradientButton({
    super.key,
    required this.label,
    this.onTap,
    this.isLoading   = false,
    this.icon,
    this.height      = 52,
    this.gradientColors,
  });

  @override
  Widget build(BuildContext context) {
    final colors = gradientColors ?? [AppColors.primary, AppColors.primaryDark];

    return GestureDetector(
      onTap: isLoading ? null : onTap,
      child: AnimatedContainer(
        duration: AppDurations.fast,
        height:   height,
        decoration: BoxDecoration(
          gradient:     LinearGradient(colors: onTap == null ? [AppColors.textMuted, AppColors.textMuted] : colors),
          borderRadius: BorderRadius.circular(AppRadius.lg),
          boxShadow:    onTap != null ? [BoxShadow(
            color:      colors.first.withOpacity(0.35),
            blurRadius: 20,
            offset:     const Offset(0, 8),
          )] : null,
        ),
        child: Center(
          child: isLoading
            ? const SizedBox(
                width:  22, height: 22,
                child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
              )
            : Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (icon != null) ...[
                    Icon(icon, color: Colors.white, size: 20),
                    const SizedBox(width: AppSpacing.sm),
                  ],
                  Text(label, style: AppTextStyles.button),
                ],
              ),
        ),
      ),
    );
  }
}

// snackbar_helper.dart
class SnackbarHelper {
  static void showSuccess(BuildContext context, String message) {
    _show(context, message, AppColors.success, Icons.check_circle_outline);
  }
  static void showError(BuildContext context, String message) {
    _show(context, message, AppColors.danger, Icons.error_outline);
  }
  static void showWarning(BuildContext context, String message) {
    _show(context, message, AppColors.accent, Icons.warning_amber_outlined);
  }
  static void showInfo(BuildContext context, String message) {
    _show(context, message, AppColors.primary, Icons.info_outline);
  }

  static void _show(BuildContext ctx, String msg, Color color, IconData icon) {
    ScaffoldMessenger.of(ctx).showSnackBar(SnackBar(
      content:   Row(children: [
        Icon(icon, color: Colors.white, size: 18),
        const SizedBox(width: AppSpacing.sm),
        Expanded(child: Text(msg, style: AppTextStyles.body)),
      ]),
      backgroundColor: color,
      behavior:        SnackBarBehavior.floating,
      shape:           RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppRadius.md)),
      margin:          const EdgeInsets.all(AppSpacing.md),
    ));
  }
}
```

---

### TASK-027 [x]
**Title:** Amount, category icon, tag chip — core display widgets
**Priority:** HIGH
**Depends on:** TASK-002, TASK-004
**Files:**
- lib/shared/widgets/amount_display.dart
- lib/shared/widgets/category_icon.dart
- lib/shared/widgets/tag_chip.dart

```dart
// amount_display.dart
class AmountDisplay extends StatelessWidget {
  final double amount;
  final TransactionType type;
  final double fontSize;
  final bool showSign;
  final bool showCurrency;
  final bool privacyMode;

  @override
  Widget build(BuildContext context) {
    final sign     = type.isExpense ? '- ' : type.isIncome ? '+ ' : '';
    final display  = privacyMode ? '••••' : amount.toCurrency();
    final text     = showSign ? '$sign$display' : display;

    return Text(text, style: AppTextStyles.amountPositive.copyWith(
      fontSize:  fontSize,
      color:     type.color,
    ));
  }
}

// category_icon.dart
class CategoryIcon extends StatelessWidget {
  final String icon;  // emoji or icon name
  final Color  color;
  final double size;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width:      size,
      height:     size,
      decoration: BoxDecoration(
        color:        color.withOpacity(0.15),
        borderRadius: BorderRadius.circular(radius),
        border:       Border.all(color: color.withOpacity(0.3)),
      ),
      child: Center(
        child: Text(icon, style: TextStyle(fontSize: size * 0.45)),
      ),
    );
  }
}
```

---

### TASK-028 [x]
**Title:** Loading shimmer, empty state, error widget
**Priority:** HIGH
**Depends on:** TASK-002, TASK-003
**Files:**
- lib/shared/widgets/loading_shimmer.dart
- lib/shared/widgets/empty_state.dart
- lib/shared/widgets/app_error_widget.dart

**loading_shimmer.dart — multiple variants:**
```dart
// ShimmerCard, ShimmerList, ShimmerTransactionItem, ShimmerChart
// All use shimmer package with AppColors.surface/surfaceElevated
// ShimmerTransactionItem: matches exact layout of transaction_list_item
// ShimmerChart: matches analytics chart dimensions
```

**empty_state.dart:**
```dart
class EmptyState extends StatelessWidget {
  final String? imagePath;
  final String  title;
  final String? subtitle;
  final String? actionLabel;
  final VoidCallback? onAction;
  final IconData? icon;       // fallback if no image

  // Layout: icon/image → title → subtitle → action button
  // Icon: 80px, colored with primary.withOpacity(0.3) bg circle
  // Title: h2 centered
  // Subtitle: body centered, textSecondary
  // Action: GradientButton if provided
}
```

---

### TASK-029 [x]
**Title:** Progress bars — AppProgressBar with smart color transitions
**Priority:** HIGH
**Depends on:** TASK-002
**Files:**
- lib/shared/widgets/progress_bar.dart
- lib/shared/widgets/circular_progress.dart

```dart
class AppProgressBar extends StatelessWidget {
  final double value;    // 0.0 to 1.0+
  final double height;
  final bool   showLabel;
  final double warningAt;    // default 0.80
  final bool   animated;

  Color get _fillColor {
    if (value >= 1.0) return AppColors.danger;
    if (value >= warningAt) return AppColors.accent;
    if (value >= 0.6) return AppColors.warning;
    return AppColors.secondary;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Stack(
          children: [
            // Track
            Container(
              height:     height,
              decoration: BoxDecoration(
                color:        AppColors.divider,
                borderRadius: BorderRadius.circular(AppRadius.full),
              ),
            ),
            // Fill — animated
            FractionallySizedBox(
              widthFactor: value.clamp(0.0, 1.0),
              child: AnimatedContainer(
                duration: AppDurations.slow,
                height:   height,
                decoration: BoxDecoration(
                  gradient:     value < 1.0
                    ? LinearGradient(colors: [_fillColor, _fillColor.withBlue(200)])
                    : LinearGradient(colors: [AppColors.danger, AppColors.danger.withRed(200)]),
                  borderRadius: BorderRadius.circular(AppRadius.full),
                ),
              ),
            ),
          ],
        ),
        if (showLabel && value > 1.0)
          Padding(
            padding: const EdgeInsets.only(top: 4),
            child:   Text('تجاوزت الحد!', style: AppTextStyles.caption.copyWith(color: AppColors.danger)),
          ),
      ],
    );
  }
}
```

---

### TASK-030 [x]
**Title:** Numpad, month picker, privacy blur
**Priority:** HIGH
**Depends on:** TASK-002
**Files:**
- lib/shared/widgets/numpad.dart
- lib/shared/widgets/month_picker.dart
- lib/shared/widgets/privacy_blur.dart

```dart
// numpad.dart
// Layout: 4 rows × 3 columns
// Row 1: 1  2  3
// Row 2: 4  5  6
// Row 3: 7  8  9
// Row 4: .  0  ⌫
// Last tap confirms: ✓ button triggers onDone
// Each key: 60px height, surface color bg, tap animation
// Haptic feedback on every tap

// month_picker.dart
// "< يناير ٢٠٢٥ >"
// Tap left arrow: go to previous month
// Tap right arrow: go to next month
// Tap month label: full-screen month/year picker dialog
// Cannot go beyond current month (future months disabled)
// Animation: slide left/right on month change

// privacy_blur.dart
// Uses ImageFilter.blur(sigmaX: 12, sigmaY: 12)
// isBlurred: applies blur + dark overlay
// Tap to reveal: sets _revealed = true, auto-hides after 5 seconds
// Smooth AnimatedSwitcher between blurred/clear states
```

---

### TASK-031 [x]
**Title:** App scaffold with bottom navigation
**Priority:** CRITICAL
**Depends on:** TASK-002, TASK-008
**Files:** lib/shared/widgets/app_scaffold.dart

```dart
class AppScaffold extends StatelessWidget {
  final Widget body;
  final int    currentIndex;
  final void Function(int) onTabChanged;
  final Widget? floatingActionButton;
  final PreferredSizeWidget? appBar;
  final bool resizeToAvoidBottomInset;

  static const _tabs = [
    _TabItem(icon: Icons.home_rounded,            label: 'الرئيسية'),
    _TabItem(icon: Icons.receipt_long_rounded,    label: 'المعاملات'),
    _TabItem(icon: Icons.bar_chart_rounded,       label: 'التحليلات'),
    _TabItem(icon: Icons.tune_rounded,            label: 'الإدارة'),
    _TabItem(icon: Icons.settings_rounded,        label: 'الإعدادات'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar:          appBar,
      body:            body,
      floatingActionButton:         floatingActionButton,
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color:  AppColors.background,
          border: Border(top: BorderSide(color: AppColors.divider, width: 1)),
        ),
        child: SafeArea(
          child: SizedBox(
            height: 60,
            child:  Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: _tabs.asMap().entries.map((entry) {
                final i       = entry.key;
                final tab     = entry.value;
                final isActive = i == currentIndex;

                return GestureDetector(
                  onTap: () => onTabChanged(i),
                  child: AnimatedContainer(
                    duration: AppDurations.fast,
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                    child:   Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          tab.icon,
                          color: isActive ? AppColors.primary : AppColors.textMuted,
                          size: 24,
                        ),
                        const SizedBox(height: 2),
                        Text(
                          tab.label,
                          style: AppTextStyles.caption.copyWith(
                            color: isActive ? AppColors.primary : AppColors.textMuted,
                            fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
                          ),
                        ),
                        // Active indicator
                        AnimatedContainer(
                          duration: AppDurations.fast,
                          height:   2,
                          width:    isActive ? 20 : 0,
                          decoration: BoxDecoration(
                            color:        AppColors.primary,
                            borderRadius: BorderRadius.circular(AppRadius.full),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
        ),
      ),
    );
  }
}
```

---

### TASK-032 [x]
**Title:** Expandable FAB with animated sub-actions
**Priority:** HIGH
**Depends on:** TASK-002
**Files:** lib/shared/widgets/app_fab.dart

```dart
class AppFab extends StatefulWidget { ... }
class _AppFabState extends State<AppFab> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isOpen = false;

  // Animations:
  // - Main FAB rotates 45° (+ → ×) when open
  // - Sub-buttons fan out with stagger: 0ms, 50ms, 100ms delay
  // - Each sub-button fades in + translates up
  // - Backdrop: semi-transparent overlay behind sub-buttons
  // - Tap outside → close

  // Sub-buttons (3):
  // 💸 مصروف  → AppColors.danger  → opens AddTransaction(type: expense)
  // 💰 دخل    → AppColors.success → opens AddTransaction(type: income)
  // 📷 مسح    → AppColors.primary → opens OCR camera

  // Main FAB:
  // Gradient: #6C63FF → #2DD4BF diagonal
  // Size: 58×58
  // Radius: 18
  // Glow: purple glow shadow
  // Rotate animation: 0° ↔ 45°
}
```

---

### TASK-033 [x]
**Title:** Animations — fade slide, count up, confetti, lottie
**Priority:** MEDIUM
**Depends on:** TASK-001
**Files:** lib/shared/animations/

```dart
// fade_slide_transition.dart
class FadeSlideTransition extends StatelessWidget {
  final Widget child;
  final Duration delay;
  final Offset beginOffset;    // default Offset(0, 0.3)
  final Duration duration;

  // Uses flutter_animate:
  // child.animate(delay: delay).fadeIn(duration: duration).slideY(begin: 0.3)
}

// count_up_animation.dart
class CountUpAnimation extends StatefulWidget {
  final double end;
  final Duration duration;
  final TextStyle? style;
  final String prefix;    // e.g. ""
  final String suffix;    // e.g. " ج.م"

  // Uses Tween<double> + AnimationController
  // Formats number with toCurrency() at each frame
  // Starts automatically on first build
}

// confetti_overlay.dart
class ConfettiOverlay extends StatefulWidget {
  final bool isPlaying;

  // Uses confetti package
  // ConfettiController with duration: 3 seconds
  // Colors: AppColors palette (primary, secondary, accent, success)
  // blastDirectionality: BlastDirectionality.explosive
  // Full-screen positioned at top center
}

// lottie_player.dart
class LottiePlayer extends StatelessWidget {
  final String  assetPath;
  final double? width;
  final double? height;
  final bool    repeat;
  final bool    autoPlay;
  final void Function()? onComplete;

  // Wraps Lottie.asset() with proper sizing and callbacks
  // Shows SizedBox of same dimensions while loading
}
```

---

## ════════════════════════════════════════
## PHASE 5 — FEATURES
## ════════════════════════════════════════

---

### TASK-034 [ ]
**Title:** Auth — Supabase + Google OAuth configuration
**Priority:** CRITICAL
**Depends on:** TASK-007, TASK-011
**Files:**
- lib/core/config/supabase_config.dart (update)
- lib/features/auth/data/auth_remote_ds.dart
- android/app/src/main/AndroidManifest.xml (deep link)
- ios/Runner/Info.plist (deep link)

**Full Supabase Auth setup:**
```dart
// supabase_config.dart
class SupabaseConfig {
  static Future<void> init() async {
    await Supabase.initialize(
      url:       AppConfig.supabaseUrl,
      anonKey:   AppConfig.supabaseAnonKey,
      authOptions: FlutterAuthClientOptions(
        authFlowType:     AuthFlowType.pkce,
        autoRefreshToken: true,
      ),
      realtimeClientOptions: const RealtimeClientOptions(eventsPerSecond: 2),
      storageOptions: const StorageClientOptions(retryAttempts: 3),
    );
  }
}

// auth_remote_ds.dart
class AuthRemoteDs {
  final GoTrueClient _auth = Supa.auth;

  Future<AuthResponse> signInWithGoogle() async {
    return await _auth.signInWithOAuth(
      OAuthProvider.google,
      redirectTo:       'io.flowspend://login-callback',
      authScreenLaunchMode: LaunchMode.externalApplication,
    );
  }

  Future<void> signOut()                  => _auth.signOut();
  User?    getCurrentUser()               => _auth.currentUser;
  Session? getSession()                   => _auth.currentSession;
  Stream<AuthState> get onAuthStateChange => _auth.onAuthStateChange;

  Future<Session?> refreshSession() async {
    try {
      final response = await _auth.refreshSession();
      return response.session;
    } catch (_) {
      return null;
    }
  }
}
```

**Android deep link (AndroidManifest.xml):**
```xml
<intent-filter>
  <action android:name="android.intent.action.VIEW" />
  <category android:name="android.intent.category.DEFAULT" />
  <category android:name="android.intent.category.BROWSABLE" />
  <data android:scheme="io.flowspend" android:host="login-callback" />
</intent-filter>
```

**iOS (Info.plist):**
```xml
<key>CFBundleURLTypes</key>
<array>
  <dict>
    <key>CFBundleURLSchemes</key>
    <array><string>io.flowspend</string></array>
  </dict>
</array>
```

---

### TASK-034B [ ]
**Title:** Auth — repository, state management, AuthNotifier
**Priority:** CRITICAL
**Depends on:** TASK-034
**Files:**
- lib/features/auth/data/auth_repository.dart
- lib/features/auth/providers/auth_provider.dart
- lib/features/auth/providers/auth_state.dart

```dart
// auth_state.dart — sealed class
sealed class AuthState {
  const AuthState();
}
class AuthInitial         extends AuthState { const AuthInitial(); }
class AuthLoading         extends AuthState { const AuthLoading(); }
class AuthAuthenticated   extends AuthState {
  final User    user;
  final ProfileModel? profile;
  const AuthAuthenticated(this.user, {this.profile});
}
class AuthUnauthenticated extends AuthState { const AuthUnauthenticated(); }
class AuthError           extends AuthState {
  final String message;
  const AuthError(this.message);
}

// auth_provider.dart
class AuthNotifier extends AsyncNotifier<AuthState> {
  @override
  Future<AuthState> build() async {
    // Listen to Supabase auth stream
    Supa.auth.onAuthStateChange.listen((event) {
      _handleAuthEvent(event);
    });

    // Check current session
    final session = Supa.auth.currentSession;
    if (session == null) return const AuthUnauthenticated();

    // Load profile
    return await _loadProfile(session.user);
  }

  Future<void> signInWithGoogle() async {
    state = const AsyncData(AuthLoading());
    try {
      await ref.read(authRemoteDsProvider).signInWithGoogle();
      // Auth state change stream will handle the rest
    } catch (e) {
      state = AsyncData(AuthError(ErrorHandler.handle(e).toArabicMessage()));
    }
  }

  Future<void> signOut() async {
    state = const AsyncData(AuthLoading());
    await ref.read(authRemoteDsProvider).signOut();
    await _clearAllLocalData();
    state = const AsyncData(AuthUnauthenticated());
  }

  Future<void> _handleAuthEvent(AuthState event) async {
    if (event is AuthSignedInEvent) {
      state = AsyncData(await _loadProfile(event.user));
    } else if (event is AuthSignedOutEvent) {
      state = const AsyncData(AuthUnauthenticated());
    }
  }

  Future<AuthState> _loadProfile(User user) async {
    try {
      final data = await Supa.client
        .from('profiles').select().eq('id', user.id).maybeSingle();
      final profile = data != null ? ProfileModel.fromMap(data) : null;

      if (profile == null || !profile.onboardingDone) {
        // New user or incomplete onboarding
        return AuthAuthenticated(user, profile: profile);
      }
      return AuthAuthenticated(user, profile: profile);
    } catch (_) {
      return AuthAuthenticated(user);
    }
  }

  Future<void> _clearAllLocalData() async {
    await HiveConfig.txBox.clear();
    await HiveConfig.walletBox.clear();
    await HiveConfig.categoryBox.clear();
    await HiveConfig.syncBox.clear();
    await HiveConfig.settingsBox.clear();
    await HiveConfig.cacheBox.clear();
  }
}
```

---

### TASK-034C [ ]
**Title:** Auth — session persistence and auto-login
**Priority:** HIGH
**Depends on:** TASK-034B

```dart
// In main.dart — check session before showing UI
Future<Widget> _determineStartScreen() async {
  final session = Supa.auth.currentSession;

  if (session == null) return const LoginScreen();

  // Check if token expired
  if (session.isExpired) {
    final refreshed = await SupabaseConfig.refreshSession();
    if (refreshed == null) return const LoginScreen();
  }

  // Check onboarding
  final onboardingDone = HiveConfig.settingsBox.get('onboardingDone', defaultValue: false);
  if (!onboardingDone) return const OnboardingScreen();

  return const HomeScreen();
}
```

---

### TASK-034D [ ]
**Title:** Auth — biometric lock with auto-lock timer
**Priority:** HIGH
**Depends on:** TASK-034B

```dart
class BiometricService {
  static const _enabledKey   = 'biometric_enabled';
  static const _lastActiveKey = 'last_active_time';

  Future<bool> isAvailable() async {
    final auth       = LocalAuthentication();
    final canCheck   = await auth.canCheckBiometrics;
    final isSupported = await auth.isDeviceSupported();
    return canCheck && isSupported;
  }

  bool get isEnabled => HiveConfig.settingsBox.get(_enabledKey, defaultValue: false);

  Future<void> setEnabled(bool enabled) =>
    HiveConfig.settingsBox.put(_enabledKey, enabled);

  Future<bool> authenticate() async {
    final auth = LocalAuthentication();
    try {
      return await auth.authenticate(
        localizedReason: 'اضغط للتحقق من هويتك',
        options: const AuthenticationOptions(
          biometricOnly: false,    // allow PIN as fallback
          stickyAuth:    true,
        ),
      );
    } catch (_) {
      return false;
    }
  }

  void recordActivity()        => HiveConfig.settingsBox.put(_lastActiveKey, DateTime.now().millisecondsSinceEpoch);
  bool shouldLock(Duration lockDelay) {
    final lastActive = HiveConfig.settingsBox.get(_lastActiveKey, defaultValue: 0) as int;
    if (lastActive == 0) return false;
    return DateTime.now().millisecondsSinceEpoch - lastActive > lockDelay.inMilliseconds;
  }
}

// BiometricLockScreen:
// Full-screen dark overlay
// App logo centered + lock icon
// "اضغط للتحقق من هويتك" text
// Fingerprint/FaceID icon button — tapping calls BiometricService.authenticate()
// On success: pop screen
// On 3 failures: call authNotifier.signOut()
```

---

### TASK-034E [ ]
**Title:** Auth — Login screen UI
**Priority:** HIGH
**Depends on:** TASK-034B, TASK-025, TASK-026

```dart
// login_screen.dart
class LoginScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);

    // Listen for auth changes to navigate
    ref.listen(authProvider, (_, next) {
      next.whenData((state) {
        if (state is AuthAuthenticated) {
          if (state.profile?.onboardingDone != true) {
            context.go(AppRoutes.onboarding);
          } else {
            context.go(AppRoutes.home);
          }
        }
      });
    });

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            children: [
              const Spacer(flex: 2),

              // Logo section
              FadeSlideTransition(
                delay: Duration.zero,
                child: Column(
                  children: [
                    Text('💸', style: TextStyle(fontSize: 72)),
                    const SizedBox(height: AppSpacing.md),
                    Text('FlowSpend', style: AppTextStyles.display),
                    const SizedBox(height: AppSpacing.sm),
                    Text('سيطر على مصاريفك بذكاء', style: AppTextStyles.body),
                  ],
                ),
              ),

              const Spacer(flex: 3),

              // Sign-in button
              FadeSlideTransition(
                delay: const Duration(milliseconds: 300),
                child: GoogleSignInButton(
                  isLoading: authState.isLoading,
                  onTap: () => ref.read(authProvider.notifier).signInWithGoogle(),
                ),
              ),

              const SizedBox(height: AppSpacing.lg),

              // Privacy note
              FadeSlideTransition(
                delay: const Duration(milliseconds: 500),
                child: Text(
                  'بياناتك محمية ومشفرة 🔒',
                  style: AppTextStyles.caption.copyWith(color: AppColors.textMuted),
                  textAlign: TextAlign.center,
                ),
              ),

              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}

// google_sign_in_button.dart
class GoogleSignInButton extends StatelessWidget {
  final VoidCallback? onTap;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isLoading ? null : onTap,
      child: Container(
        height:     52,
        decoration: BoxDecoration(
          color:        Colors.white,
          borderRadius: BorderRadius.circular(AppRadius.lg),
          boxShadow:    AppShadows.card,
        ),
        child: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Google logo SVG or Image.asset
                Image.asset('assets/images/google_logo.png', width: 24, height: 24),
                const SizedBox(width: AppSpacing.sm),
                Text('متابعة بـ Google',
                  style: AppTextStyles.button.copyWith(color: Colors.black87)),
              ],
            ),
      ),
    );
  }
}
```

---

### TASK-034F [ ]
**Title:** Auth — Sign out, account deletion, session cleanup
**Priority:** MEDIUM
**Depends on:** TASK-034B

```dart
// In settings screen — sign out tile
// Confirm dialog: "هل تريد تسجيل الخروج؟"
// On confirm:
//   1. authNotifier.signOut()
//   2. context.go(AppRoutes.login) — clear all previous routes
//   3. ref.invalidateAll() — clear all Riverpod state

// Delete account:
// Two-step: warning dialog → type "حذف" to confirm
// Calls Edge Function: delete-account (server-side)
// Edge Function: deletes profile (cascades all data via FK), then auth.admin.deleteUser()
// Front-end: clear Hive, go to login
```

---

### TASK-035 [ ]
**Title:** Onboarding — 3-step setup flow
**Priority:** HIGH
**Depends on:** TASK-034B, TASK-025, TASK-026
**Files:** lib/features/onboarding/

```dart
// onboarding_screen.dart
// PageView (physics: NeverScrollableScrollPhysics — controlled by buttons)
// Dot indicator: 3 dots, active = primary color, size 10 / 6
// Progress: linear gradient bar at top (0/3 → 1/3 → 2/3 → 3/3)
// Skip button: top right (only on slides 1 and 2)

// Slide 1: Welcome
// - Lottie animation or large emoji illustration
// - "مرحباً بك في FlowSpend" — h1
// - "تطبيقك المالي الشخصي الذكي" — body
// - "ابدأ →" gradient button

// Slide 2: Auto-import
// - Phone illustration showing SMS auto-detection
// - "التطبيق يشتغل لوحده" — h1
// - "بيقرأ رسايل البنك ويضيف مصاريفك تلقائياً" — body
// - Bullet points: ✓ CIB  ✓ بنك مصر  ✓ فودافون كاش  ✓ Instapay
// - "استمر →" gradient button

// Slide 3: Setup form
// - "إعداد سريع" — h1
// - salary_input_step: "مرتبك الشهري؟" + large number input + "ج.م"
// - salary_day_picker: "بتاخد مرتبك إمتى؟" + horizontal scroll 1-31
// - goal_picker: "أول هدف توفير؟" chips: سفر / موبايل جديد / طوارئ / تاني
// - "ابدأ رحلتك →" gradient button

// onboarding_provider.dart
class OnboardingNotifier extends Notifier<OnboardingState> {
  void setSalary(double salary)     => state = state.copyWith(salary: salary);
  void setSalaryDay(int day)        => state = state.copyWith(salaryDate: day);
  void setFirstGoal(String goal)    => state = state.copyWith(firstGoal: goal);
  void nextStep()                   => state = state.copyWith(currentStep: state.currentStep + 1);

  Future<void> complete() async {
    // Save to Supabase profile
    await Supa.client.from('profiles').update({
      'salary':          state.salary,
      'salary_date':     state.salaryDate,
      'onboarding_done': true,
    }).eq('id', Supa.userId);

    // Create first savings goal if selected
    if (state.firstGoal != null) {
      await Supa.client.from('savings_goals').insert({
        'id':      const Uuid().v4(),
        'user_id': Supa.userId,
        'name':    state.firstGoal,
        'target_amount': 0,
      });
    }

    // Mark locally
    await HiveConfig.settingsBox.put('onboardingDone', true);
  }
}
```

---

### TASK-036 [ ]
**Title:** Home screen — complete dashboard
**Priority:** HIGH
**Depends on:** TASK-014, TASK-025-033
**Files:** lib/features/home/

```dart
// home_screen.dart — CustomScrollView with slivers
// SliverAppBar: greeting + eye icon + notification bell (non-collapsing)
// SliverPadding wrapping SliverList with all widgets:

// home_provider.dart — loads all dashboard data
class HomeNotifier extends AsyncNotifier<HomeState> {
  @override
  Future<HomeState> build() async {
    final results = await Future.wait([
      ref.read(analyticsRepoProvider).getNetWorth(),
      ref.read(analyticsRepoProvider).getMonthlySummary(DateTime.now().toMonthKey()),
      ref.read(analyticsRepoProvider).getCategoryBudgetHealth(),
      ref.read(transactionRepoProvider).getAll(dateFrom: DateTime.now().startOfWeek),
      ref.read(subscriptionRepoProvider).getUpcoming(days: 7),
      ref.read(installmentRepoProvider).getUpcomingPayments(days: 7),
    ]);

    return HomeState(
      netWorth:       results[0] as Either<Failure, NetWorthModel>,
      monthlySummary: results[1] as Either<Failure, MonthlySummaryData>,
      budgetHealth:   results[2] as Either<Failure, double>,
      recentTx:       (results[3] as Either).getOrElse((_) => []),
      upcomingBills:  [...(results[4] as List), ...(results[5] as List)],
    );
  }
}

// Widgets in order:
// 1. net_worth_card.dart — glassmorphism, privacy mode, count-up animation
//    Sub-pills: Cash total | Assets | Debt
// 2. quick_actions_row.dart — 4 circular buttons
// 3. alert_banner.dart (conditional) — if bill due in < 3 days
// 4. geo_suggestion_banner.dart (conditional) — if near known location
// 5. Section "ملخص الشهر" with 2 metric cards (income + expenses)
// 6. spending_trend_chart.dart — 7-day fl_chart LineChart
// 7. budget_health_card.dart — overall bar
// 8. Section "الالتزامات القادمة" — horizontal scroll
// 9. Section "آخر المعاملات" — last 5 + عرض الكل button
// 10. SizedBox(height: 80) — space for FAB
```

---

### TASK-037 [ ]
**Title:** Transactions screen — paginated, filterable, searchable
**Priority:** HIGH
**Depends on:** TASK-014, TASK-025-033
**Files:** lib/features/transactions/

```dart
// transactions_provider.dart
class TransactionsNotifier extends AsyncNotifier<TransactionsState> {
  int _page = 0;
  static const _pageSize = 20;

  @override
  Future<TransactionsState> build() => _fetch();

  Future<TransactionsState> _fetch() async {
    final filter = ref.watch(transactionFilterProvider);
    final result = await ref.read(transactionRepoProvider).getAll(
      dateFrom:    filter.dateFrom,
      dateTo:      filter.dateTo,
      categoryId:  filter.categoryId,
      type:        filter.type,
      projectTag:  filter.projectTag,
      searchQuery: filter.searchQuery,
      page:        _page,
      pageSize:    _pageSize,
    );
    return result.fold(
      (f) => TransactionsState.error(f.toArabicMessage()),
      (txs) => TransactionsState.data(grouped: _groupByDate(txs), hasMore: txs.length == _pageSize),
    );
  }

  Future<void> loadMore() async {
    _page++;
    final more = await _fetch();
    state = AsyncData(state.value!.appendPage(more));
  }

  Future<void> refresh() async {
    _page = 0;
    state = const AsyncLoading();
    state = AsyncData(await _fetch());
  }

  Future<void> softDelete(String id) async {
    await ref.read(transactionRepoProvider).softDelete(id);
    refresh();
  }

  Map<String, List<TransactionModel>> _groupByDate(List<TransactionModel> txs) =>
    txs.groupBy((t) => t.date.toIsoDateString());
}

// transaction_list_item.dart — complete implementation
// Left side: CategoryIcon (40×40)
// Center: description bold + chips row (category + project + reimbursable badge)
// Right: signed amount (color by type) + time caption
// Swipe left: red "حذف" zone with delete icon + confirmation
// Swipe right (if reimbursable): teal "تسوية" zone
// Long press: quick actions bottom sheet (edit / delete / share)
// Slide gesture: uses Dismissible widget with confirmDismiss
```

---

### TASK-038 [ ]
**Title:** Add transaction — complete form with all options
**Priority:** CRITICAL
**Depends on:** TASK-014, TASK-018, TASK-019, TASK-020
**Files:** lib/features/add_transaction/

```dart
// add_transaction_provider.dart
class AddTransactionNotifier extends AutoDisposeNotifier<AddTransactionState> {
  @override
  AddTransactionState build() => AddTransactionState.initial();

  void setType(TransactionType type)   => state = state.copyWith(type: type);
  void setAmount(double amount)         => state = state.copyWith(amount: amount);
  void setDescription(String desc)      => state = state.copyWith(description: desc);
  void setCategory(String id)           => state = state.copyWith(categoryId: id);
  void setWallet(String id)             => state = state.copyWith(walletId: id);
  void setDate(DateTime date)           => state = state.copyWith(date: date);
  void setProjectTag(String? tag)       => state = state.copyWith(projectTag: tag);
  void setReimbursable(bool v, String? person) =>
    state = state.copyWith(isReimbursable: v, reimbursedBy: person);
  void setMood(MoodType mood)           => state = state.copyWith(mood: mood);
  void setRecurring(RecurringConfig? r) => state = state.copyWith(recurring: r);
  void setReceiptFile(File? file)       => state = state.copyWith(receiptFile: file);

  Future<void> loadGeoSuggestion() async {
    final pos = await ref.read(geoServiceProvider).getCurrentPosition();
    if (pos == null) return;
    final nearby = await ref.read(geoServiceProvider).checkNearbyLocation(pos);
    if (nearby != null) {
      state = state.copyWith(
        categoryId:    nearby.categoryId,
        locationLat:   pos.latitude,
        locationLng:   pos.longitude,
        locationName:  nearby.name,
        geoSuggestion: nearby.name,
      );
    }
  }

  Future<Either<Failure, TransactionModel>> submit() async {
    // Validation
    if (state.amount <= 0) return Left(ValidationFailure('أدخل مبلغاً صحيحاً'));
    if (state.categoryId == null) return Left(ValidationFailure('اختر تصنيفاً'));
    if (state.walletId == null) return Left(ValidationFailure('اختر محفظة'));

    // Upload receipt if present
    String? receiptUrl;
    if (state.receiptFile != null) {
      receiptUrl = await _uploadReceipt(state.receiptFile!);
    }

    // Build model
    final tx = TransactionModel(
      id:            const Uuid().v4(),
      userId:        Supa.userId,
      walletId:      state.walletId,
      categoryId:    state.categoryId,
      amount:        state.amount,
      type:          state.type,
      description:   state.description,
      date:          state.date,
      projectTag:    state.projectTag,
      isReimbursable: state.isReimbursable,
      reimbursedBy:  state.reimbursedBy,
      receiptUrl:    receiptUrl,
      locationLat:   state.locationLat,
      locationLng:   state.locationLng,
      locationName:  state.locationName,
      mood:          state.mood,
      source:        TransactionSource.manual,
    );

    final result = await ref.read(transactionRepoProvider).insert(tx);

    // Create recurring if configured
    if (result.isRight() && state.recurring != null) {
      await _createRecurring(tx, state.recurring!);
    }

    // Ask to save location if new
    if (result.isRight() && state.locationLat != null && state.geoSuggestion == null) {
      // Trigger: "هل تريد حفظ هذا المكان؟" dialog in UI
      state = state.copyWith(shouldAskSaveLocation: true);
    }

    return result;
  }
}

// add_transaction_sheet.dart
// DraggableScrollableSheet — min 0.6, max 1.0
// Drag handle at top
// Fixed top section (type toggle + amount input)
// Scrollable bottom section (description + options)

// amount_input.dart
// Center: amount text (Cairo Bold 48sp, color by type)
// Taps AppNumpad (keyboard-style)
// When 0: shows "0 ج.م" in muted color
// Cursor effect: blinking _ at end of number
```

---

### TASK-039 [ ]
**Title:** Analytics screen — charts and insights
**Priority:** HIGH
**Depends on:** TASK-014, TASK-025-033
**Files:** lib/features/analytics/

```dart
// spending_line_chart.dart — complete fl_chart implementation
LineChartData _buildLineChart(List<DailySpending> current, List<DailySpending> previous) {
  return LineChartData(
    lineTouchData: LineTouchData(
      touchTooltipData: LineTouchTooltipData(
        tooltipBgColor: AppColors.surfaceElevated,
        getTooltipItems: (spots) => spots.map((s) => LineTooltipItem(
          s.y.toCurrency(), AppTextStyles.caption,
        )).toList(),
      ),
    ),
    gridData:      FlGridData(show: false),
    titlesData:    FlTitlesData(
      leftTitles:   AxisTitles(sideTitles: SideTitles(showTitles: false)),
      topTitles:    AxisTitles(sideTitles: SideTitles(showTitles: false)),
      rightTitles:  AxisTitles(sideTitles: SideTitles(showTitles: false)),
      bottomTitles: AxisTitles(sideTitles: SideTitles(
        showTitles: true,
        getTitlesWidget: (value, meta) =>
          Text(value.toInt().toString().toArabicNumerals(), style: AppTextStyles.caption),
      )),
    ),
    borderData:    FlBorderData(show: false),
    lineBarsData: [
      // Current month — teal, filled gradient
      LineChartBarData(
        spots:          current.map((d) => FlSpot(d.day, d.amount)).toList(),
        isCurved:       true,
        color:          AppColors.secondary,
        belowBarData:   BarAreaData(
          show: true,
          gradient: LinearGradient(
            begin: Alignment.topCenter, end: Alignment.bottomCenter,
            colors: [AppColors.secondary.withOpacity(0.3), Colors.transparent],
          ),
        ),
        dotData:         FlDotData(show: false),
        barWidth:        2.5,
      ),
      // Previous month — ghost/muted
      LineChartBarData(
        spots:   previous.map((d) => FlSpot(d.day, d.amount)).toList(),
        isCurved: true,
        color:   AppColors.textMuted.withOpacity(0.4),
        dotData:  FlDotData(show: false),
        barWidth: 1.5,
        dashArray: [4, 4],
      ),
    ],
  );
}

// category_donut_chart.dart
// PieChart with hole (donut)
// Center text: total expenses this month
// Touch: show category name + amount in center when touched
// Legend below: 2-column grid with color dot + name + amount + %

// spending_heatmap.dart
// Calendar grid: 7 columns (days) × weeks in month
// Each cell: 32×32 rounded square
// Color based on daily spending intensity (0=surface, low=teal, mid=amber, high=danger)
// Tooltip on tap: "يوم X: Y ج.م"
```

---

### TASK-040 [ ]
**Title:** Budgets & Goals screen — complete implementation
**Priority:** HIGH
**Depends on:** TASK-014, TASK-025-033

```dart
// budget_category_card.dart
// Inline budget editing:
// Normal state: name + icon + "صرفت X من Y" + progress bar
// Edit tap → budget input appears inline (animated)
// Save → calls categoryRepository.updateBudget(id, newAmount)

// savings_jar_card.dart
// Background: Stack with:
//   - Blurred/tinted image OR gradient if no image
//   - Dark overlay (50% opacity)
//   - Content on top
// CircularProgress: custom painter drawing arc
//   - Track: gray arc (240 degrees)
//   - Fill: primary → secondary gradient arc
//   - Center: emoji "🏺" or custom icon
// Progress animation: starts at 0 when card first appears

// goal_milestone_overlay.dart
// Triggered when goal crosses 25%, 50%, 75%, 100%
// Full-screen overlay:
//   - ConfettiOverlay playing
//   - LottiePlayer (jar_fill.json or success_check.json)
//   - "وصلت لـ X%!" text animated
//   - "رائع! استمر" button to dismiss
// Checked via key 'goal_${goalId}_milestone_${pct}' in Hive — only shows once per milestone
```

---

### TASK-041 [ ]
**Title:** Manage screen — subscriptions tab
**Priority:** MEDIUM
**Depends on:** TASK-014, TASK-025-033

```dart
// subscription_card.dart
// Glow color changes based on days remaining:
//   > 30 days: no glow
//   7-30 days: amber glow  
//   < 7 days: red glow + pulse animation
// Swipe left reveals: Pause | Cancel buttons
// Tap "Last used": shows last_used_date picker
// Monthly cost shown for yearly subscriptions: "cost ÷ 12 ج.م/شهر"
// Logo: try loading from URL, fallback to first letter avatar with brand color

// add_subscription_sheet.dart:
// Popular services with auto-fill (name + logo):
// Netflix, Spotify, YouTube Premium, AWS, DigitalOcean, GitHub, Figma, ChatGPT Plus
// Billing cycle toggle: Monthly | Yearly (with "يعادل X/شهر" for yearly)
// Auto-calculate reminder: "سنبهك قبل X أيام" with slider 1-14
```

---

### TASK-042 [ ]
**Title:** Manage screen — installments tab
**Priority:** MEDIUM
**Depends on:** TASK-014, TASK-025-033

```dart
// installment_card.dart
// Progress: "دفعت X من Y قسط" + AppProgressBar
// Due indicator: if dayOfMonth is this month and not yet passed → highlight red
// Provider badge colors:
//   Valu: green-ish
//   Aman: blue-ish
//   Bank: primary purple
// "سجل دفع قسط" button:
//   → creates expense transaction linked to installment_id
//   → triggers DB trigger to update paid_amount + paid_installments
//   → refreshes card immediately

// add_installment_sheet.dart
// Total price input → auto-calculate: installments = ceil(total / monthly)
// Preview: "ستدفع X قسط × Y ج.م = Z ج.م إجمالاً"
// Provider picker: horizontal chips with icons
// Day of month: 1-28 slider (avoid 29-31 edge cases)
// Wallet picker for auto-deduction
```

---

### TASK-043 [ ]
**Title:** Manage — reimbursements tab
**Priority:** MEDIUM

```dart
// reimbursement_row.dart
// Left: person avatar (initial letter circle, amber bg)
// Center: person name + description + date
// Right: amber amount
// "تم التسوية" button → settle_confirmation_dialog
// settle_confirmation_dialog:
//   Shows: "استلمت X ج.م من [name]?"
//   On confirm:
//     1. Update transaction: reimbursed_at = now()
//     2. Create new income transaction with source=manual, description="استرداد من [name]"
//     3. Refresh reimbursements list
//     4. Show success snackbar + coin_fly animation
```

---

### TASK-044 [ ]
**Title:** Manage — assets tab with live gold price
**Priority:** MEDIUM
**Depends on:** TASK-021

```dart
// assets_provider.dart
// On init: fetch gold price from GoldPriceService
// Total depreciation = sum of monthlyDepreciation for all hardware assets
// Net asset value = sum of all currentMarketValue (updated for gold with live price)

// gold_asset_card.dart
// Live price indicator: green dot if updated today, gray if stale
// "سعر اليوم" auto-updates when goldPriceProvider refreshes
// Manual "تحديث السعر" button — calls GoldPriceService.fetchGoldPriceEGP()
// Grams × current price = total EGP value (animated count-up when price updates)

// depreciation_timeline_sheet.dart
// X-axis: months (0 to lifespanMonths)
// Y-axis: value (purchasePrice to 0)
// Red vertical line at current month
// Area below line filled with red gradient
// Label at current point: "القيمة الحالية: X ج.م"
```

---

### TASK-045 [ ]
**Title:** Shopping list — interactive items with purchase flow
**Priority:** MEDIUM

```dart
// shopping_item_tile.dart
// Checkbox: AnimatedContainer with scale + fade when checked
// On check: purchase_confirm_sheet appears
// Completed state: strikethrough text + actual price in green
// Priority: colored left border (red=high, amber=medium, gray=low)
// Drag handle: reorder items by priority

// purchase_confirm_sheet.dart
// Quick entry: amount input + numpad + wallet picker
// Pre-filled with estimatedPrice if set
// "أضف وعلم" button:
//   1. Create expense transaction
//   2. Mark shopping item as purchased with actual_price
//   3. Show success with coin animation
//   4. Auto-close sheet after 1.5 seconds
```

---

### TASK-046 [ ]
**Title:** Impulse buy — 30-day waiting list
**Priority:** MEDIUM

```dart
// countdown_timer_widget.dart
// Custom painter: circular arc progress
// Days elapsed / 30 = progress (0.0 to 1.0)
// Color transition:
//   0-7 days elapsed: primary purple
//   7-20 days: amber  
//   20-30 days: success green (almost done!)
// Center: remaining days number (large, bold)
// Animation: smooth update every 5 minutes

// impulse_item_card.dart
// When expired (daysRemaining <= 0):
//   Card border: animated glow pulse (primary color)
//   Shows: "هل لسه عايزها؟" with 2 buttons
//   "آه، اشتريها" → opens AddTransaction with item name + estimated price pre-filled
//   "لا، قاومت!" → resistance_celebration → decision saved as 'resisted'
// resistance_celebration.dart:
//   Micro animation overlay on card
//   💪 emoji flies up
//   ConfettiOverlay for 1.5 seconds
//   Card moves to "مقاومت" archive tab
```

---

### TASK-047 [ ]
**Title:** AI Insights screen — complete Gemini integration
**Priority:** MEDIUM
**Depends on:** TASK-023

```dart
// can_afford_card.dart
// Input: item name (text) + amount (numpad)
// "حلل وضعي" → calls AiService.canAffordAnalysis()
// Loading: pulsing brain animation (LottiePlayer ai_thinking.json)
// Result:
//   Meter: arc from 0-100, color by score (red→amber→green)
//   Verdict text: large Arabic text
//   Details: weeks needed, advice
//   Reset button to try another item

// finance_score_card.dart
// Score arc: custom painter, draws from 0 to score
// Animation: draws on first view using AnimatedBuilder
// Score color: <40=danger, 40-70=accent, 70-100=success
// 4 sub-metrics:
//   📊 التزام بالميزانية   /30
//   💰 معدل الادخار       /30
//   🔥 سلسلة التسجيل     /20
//   🎯 تقدم الأهداف      /20
// Each sub-metric: icon + label + mini progress bar + points

// receipt_judge_card.dart
// "ارفع فاتورتك" shows image picker
// Last transactions option: "حلل آخر 10 معاملات"
// AI response styled as chat bubble:
//   Purple gradient left border
//   AI avatar icon (🤖 or brain emoji)
//   Arabic text in italic
//   Timestamp
// Examples of responses:
//   "5 قهاوي في يوم واحد؟ ده مش نشاط — ده إدمان كافيين 😅"
//   "مصاريف الأكل برا اتخفضت النهارده! عمل كويس 💪"
```

---

### TASK-048 [ ]
**Title:** Settings screen — grouped sections with navigation
**Priority:** HIGH
**Depends on:** TASK-025-033

```dart
// settings_screen.dart
// Top profile card (not a tile):
//   - Avatar circle (initials or image): 64px
//   - Full name + email small
//   - Finance Score badge: pill with 🏆 + score/100
// Sections (each is SettingsSection widget):

// section 1: "حسابي"
//   - Avatar + name → profile_screen
//   - Salary settings → inline edit
// section 2: "المحافظ والتصنيفات"
//   - Wallets → wallets_screen
//   - Categories → categories_screen
//   - Projects → project_tags_screen
// section 3: "الإشعارات"
//   - All notifications → notifications_settings_screen
//   - Scheduled reminders toggle
// section 4: "الأمان والخصوصية"
//   - Security → security_screen
// section 5: "البيانات"
//   - Export → export_screen
//   - Sync now button
//   - Pending sync count badge
// section 6: "العام"
//   - Currency preference
//   - Include depreciation in expenses toggle
//   - App version (non-tappable)
// section 7: "الحساب"
//   - Sign out (red text)
//   - Delete account (red, destructive warning)
```

---

### TASK-049 [ ]
**Title:** Settings — Security screen
**Priority:** MEDIUM
**Depends on:** TASK-034D

```dart
// security_screen.dart sections:

// "المصادقة" section:
//   - Biometric toggle:
//     On enable: trigger BiometricService.authenticate() to confirm it works
//     If fails: show error, don't enable
//   - Auto-lock delay: radio buttons (فوراً / بعد دقيقة / بعد دقيقتين / بعد 5 دقائق)

// "الخصوصية" section:
//   - Privacy mode (blur amounts): global toggle
//     Stored in Hive settings, watched by PrivacyBlur widgets everywhere
//   - Fake screen toggle:
//     Warning shown first: "سيظهر رصيد مختلف عن الحقيقي"
//     Fake multiplier: random 0.5-0.7 (generated once, stored in Hive)
//     Quick toggle shortcut: eye icon on home screen appBar

// "الجلسة" section:
//   - Active devices (Supabase sessions list)
//   - "تسجيل الخروج من كل الأجهزة" button
//     Calls: Supa.auth.signOut(scope: SignOutScope.global)
```

---

### TASK-050 [ ]
**Title:** Settings — Export screen
**Priority:** LOW
**Depends on:** TASK-022

```dart
// export_screen.dart
// Date range: from/to date pickers
// Presets: هذا الشهر / الشهر الماضي / آخر 3 أشهر / هذا العام / كل الوقت
// Format toggle: PDF | CSV (can select both)
// Filter options: type (all/expense/income), categories (multi-select)
// Preview card: shows estimated count of transactions

// "تصدير" button:
//   Loading state: progress indicator + "جاري الإنشاء..."
//   On complete: show file size + "تم ✓" + share sheet auto-opens
//   Error: retry button
```

---

### TASK-051 [ ]
**Title:** Settings — Wallets screen
**Priority:** MEDIUM
**Depends on:** TASK-014, TASK-025

```dart
// wallets_screen.dart
// Reorderable list: ReorderableListView.builder
//   On reorder: update sortOrder for each wallet
// Each wallet tile:
//   Type icon (cash/bank/phone icon) + name + type badge + balance
//   Toggle visibility: eye/eye-off icon
//   Tap: opens edit sheet
// "نقل بين المحافظ" card (if 2+ wallets):
//   From wallet picker → amount → To wallet picker → Transfer button
//   Creates 2 transactions: expense from source, income to target
//   Or: single transfer type transaction with toWalletId
// Add wallet FAB:
//   Name + Arabic name optional
//   Type: visual cards (Cash icon / Bank icon / Phone icon)
//   Initial balance: number input
//   Icon: emoji picker grid
//   Color: palette of 12 colors
```

---

### TASK-052 [ ]
**Title:** Settings — Categories screen
**Priority:** MEDIUM
**Depends on:** TASK-014, TASK-025

```dart
// categories_screen.dart
// Two tabs: مصاريف | دخل
// List: ColoredCategoryIcon + name + budget chip + lock icon if system
// System categories (is_system=true):
//   Lock icon, can't delete, CAN edit budget and color
// Tap to edit:
//   Inline expand or bottom sheet
//   Budget input with keyboard
//   Color picker: 12 swatches
//   Emoji picker for icon
// Add custom:
//   name (Arabic required) + name (English optional)
//   Emoji picker (searchable)
//   Color picker
//   type (expense/income) — pre-selected based on current tab
//   Monthly budget (optional)
// Delete (non-system):
//   Confirm dialog: "هل تريد حذف هذا التصنيف؟"
//   If transactions exist: "سيتم تحويل معاملاتك لتصنيف 'أخرى'"
```

---

## ════════════════════════════════════════
## PHASE 6 — WIRING & NATIVE
## ════════════════════════════════════════

---

### TASK-053 [ ]
**Title:** main.dart & app.dart — complete initialization
**Priority:** CRITICAL
**Depends on:** ALL previous tasks

```dart
// main.dart
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Parallel initialization where possible
  await Future.wait([
    AppConfig.load(),
    HiveConfig.init(),
    NotificationService.init(),
  ]);

  await SupabaseConfig.init();     // depends on AppConfig

  // System UI
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor:            Colors.transparent,
    statusBarIconBrightness:   Brightness.light,
    systemNavigationBarColor:  Colors.transparent,
  ));

  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Background tasks (fire and forget)
  unawaited(BackgroundService.registerAllTasks());

  runApp(const ProviderScope(child: FlowSpendApp()));
}

// app.dart
class FlowSpendApp extends ConsumerWidget {
  const FlowSpendApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Watch auth state for router refresh
    final authState = ref.watch(authProvider);

    return MaterialApp.router(
      title:            AppStrings.appName,
      theme:            AppTheme.dark,
      darkTheme:        AppTheme.dark,
      themeMode:        ThemeMode.dark,
      routerConfig:     ref.watch(routerProvider),
      locale:           const Locale('ar', 'EG'),
      supportedLocales: const [Locale('ar', 'EG'), Locale('en', 'US')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        );
      },
      debugShowCheckedModeBanner: false,
    );
  }
}
```

---

### TASK-054 [ ]
**Title:** Riverpod providers — complete dependency injection
**Priority:** CRITICAL
**Depends on:** TASK-014

```dart
// lib/data/providers.dart — single file with all repo providers
// All providers follow same pattern:
final xRepositoryProvider = Provider<XRepository>((ref) =>
  XRepositoryImpl(
    ref.watch(xRemoteDsProvider),
    ref.watch(xLocalDsProvider),
    ref.watch(syncQueueDsProvider),
  ));

// Also create:
// analyticsRepositoryProvider — aggregates multiple datasources
// aiRepositoryProvider — wraps AiService
// syncServiceProvider — starts listening on creation via init()

// Global app state providers:
final privacyModeProvider = StateProvider<bool>((ref) =>
  HiveConfig.settingsBox.get('privacyMode', defaultValue: false));

final fakeScreenProvider = StateProvider<bool>((ref) =>
  HiveConfig.settingsBox.get('fakeScreen', defaultValue: false));

final selectedTabProvider = StateProvider<int>((ref) => 0);

// Computed providers
final pendingSyncCountProvider = Provider<int>((ref) =>
  ref.watch(syncQueueDsProvider).pendingCount);
```

---

### TASK-055 [ ]
**Title:** Android manifest — all permissions and configurations
**Priority:** HIGH
**Depends on:** TASK-001

**AndroidManifest.xml — complete:**
```xml
<manifest>
  <!-- Permissions -->
  <uses-permission android:name="android.permission.INTERNET" />
  <uses-permission android:name="android.permission.RECEIVE_BOOT_COMPLETED" />
  <uses-permission android:name="android.permission.RECEIVE_SMS" />
  <uses-permission android:name="android.permission.READ_SMS" />
  <uses-permission android:name="android.permission.VIBRATE" />
  <uses-permission android:name="android.permission.CAMERA" />
  <uses-permission android:name="android.permission.RECORD_AUDIO" />
  <uses-permission android:name="android.permission.ACCESS_FINE_LOCATION" />
  <uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION" />
  <uses-permission android:name="android.permission.ACCESS_BACKGROUND_LOCATION" />
  <uses-permission android:name="android.permission.FOREGROUND_SERVICE" />
  <uses-permission android:name="android.permission.REQUEST_INSTALL_PACKAGES" />
  <uses-permission android:name="android.permission.USE_BIOMETRIC" />
  <uses-permission android:name="android.permission.USE_FINGERPRINT" />

  <application>
    <!-- WorkManager initialization -->
    <provider
      android:name="androidx.startup.InitializationProvider"
      android:authorities="${applicationId}.androidx-startup"
      android:exported="false"
      tools:node="merge">
      <meta-data
        android:name="androidx.work.WorkManagerInitializer"
        android:value="androidx.startup" />
    </provider>

    <!-- FileProvider for sharing exported files -->
    <provider
      android:name="androidx.core.content.FileProvider"
      android:authorities="${applicationId}.fileprovider"
      android:exported="false"
      android:grantUriPermissions="true">
      <meta-data
        android:name="android.support.FILE_PROVIDER_PATHS"
        android:resource="@xml/file_paths" />
    </provider>

    <!-- OAuth deep link -->
    <activity android:name=".MainActivity" android:exported="true">
      <intent-filter android:autoVerify="true">
        <action android:name="android.intent.action.VIEW" />
        <category android:name="android.intent.category.DEFAULT" />
        <category android:name="android.intent.category.BROWSABLE" />
        <data android:scheme="io.flowspend" android:host="login-callback" />
      </intent-filter>
    </activity>
  </application>
</manifest>
```

**Also create:** android/app/src/main/res/xml/file_paths.xml

---

### TASK-056 [ ]
**Title:** iOS Info.plist — permissions and URL schemes
**Priority:** HIGH
**Depends on:** TASK-001

**Info.plist — complete additions:**
```xml
<!-- Camera -->
<key>NSCameraUsageDescription</key>
<string>لمسح الفواتير وإضافة صور الإيصالات</string>

<!-- Microphone -->
<key>NSMicrophoneUsageDescription</key>
<string>لتسجيل المصاريف بالصوت بالعربية</string>

<!-- Speech Recognition -->
<key>NSSpeechRecognitionUsageDescription</key>
<string>لتحويل كلامك العربي لنص وإضافة المصاريف تلقائياً</string>

<!-- Location -->
<key>NSLocationWhenInUseUsageDescription</key>
<string>لاقتراح تصنيف المصروف بناءً على موقعك الحالي</string>
<key>NSLocationAlwaysAndWhenInUseUsageDescription</key>
<string>لاقتراح تصنيف المصروف عند الاقتراب من أماكنك المعتادة</string>

<!-- Face ID -->
<key>NSFaceIDUsageDescription</key>
<string>لحماية بياناتك المالية بالبصمة</string>

<!-- Photo Library -->
<key>NSPhotoLibraryUsageDescription</key>
<string>لاختيار صور للإيصالات وأهداف التوفير</string>

<!-- URL Schemes (OAuth) -->
<key>CFBundleURLTypes</key>
<array>
  <dict>
    <key>CFBundleURLSchemes</key>
    <array><string>io.flowspend</string></array>
    <key>CFBundleURLName</key>
    <string>io.flowspend</string>
  </dict>
</array>

<!-- Background fetch -->
<key>UIBackgroundModes</key>
<array>
  <string>fetch</string>
  <string>remote-notification</string>
</array>
```

---

## ════════════════════════════════════════
## PHASE 7 — POLISH & ADVANCED FEATURES
## ════════════════════════════════════════

---

### TASK-057 [ ]
**Title:** Home screen widget — Android AppWidget + iOS WidgetKit
**Priority:** LOW
**Depends on:** TASK-036

```dart
// widget_service.dart
class WidgetService {
  static const _widgetId = 'flowspend_home_widget';

  static Future<void> update({
    required double todayExpenses,
    required double walletBalance,
  }) async {
    await HomeWidget.saveWidgetData('today_expenses', todayExpenses.toCurrency());
    await HomeWidget.saveWidgetData('wallet_balance', walletBalance.toCurrency());
    await HomeWidget.updateWidget(
      androidName: 'FlowSpendWidget',
      iOSName: 'FlowSpendWidget',
    );
  }
}

// Call after every transaction insert:
// WidgetService.update(todayExpenses: ..., walletBalance: ...)

// Android: create res/layout/flowspend_widget.xml
// iOS: create WidgetKit extension in Xcode (separate target)
// Widget layout:
//   Dark background (#0F0E1A)
//   "اليوم" label
//   Today's expenses in red
//   Two buttons: 🔴 مصروف | 🟢 دخل
//   Tapping opens app at add transaction with type pre-selected
```

---

### TASK-058 [ ]
**Title:** Gamification — streak system and badges
**Priority:** MEDIUM
**Depends on:** TASK-014

```dart
// streak_service.dart
class StreakService {
  static const List<int> milestones = [7, 14, 30, 60, 100, 365];

  // Called after every successful transaction insert
  Future<StreakResult> checkAndUpdate() async {
    final profile = await ref.read(profileRepoProvider).get();
    final today   = DateTime.now();

    final lastDate = profile.lastStreakDate;
    int newStreak  = profile.streakDays;

    if (lastDate == null || today.difference(lastDate).inDays > 1) {
      newStreak = 1; // reset
    } else if (!lastDate.isToday) {
      newStreak = profile.streakDays + 1; // increment
    }

    // Update profile
    await Supa.client.from('profiles').update({
      'streak_days':      newStreak,
      'last_streak_date': today.toIsoDateString(),
    }).eq('id', Supa.userId);

    // Check milestone
    final milestone = milestones.where((m) => m == newStreak).firstOrNull;
    return StreakResult(days: newStreak, milestone: milestone);
  }
}

// badge_service.dart
class BadgeService {
  static const badges = [
    Badge(id: 'first_tx',     emoji: '🥇', label: 'أول خطوة',        condition: 'first transaction'),
    Badge(id: 'streak_7',     emoji: '🔥', label: 'أسبوع متتالي',    condition: 'streak >= 7'),
    Badge(id: 'streak_30',    emoji: '💎', label: 'شهر مثابر',       condition: 'streak >= 30'),
    Badge(id: 'first_goal',   emoji: '🎯', label: 'أول هدف مكتمل',  condition: 'goal completed'),
    Badge(id: 'first_resist', emoji: '💪', label: 'مقاومة الإغراء',  condition: 'impulse resisted'),
    Badge(id: 'score_80',     emoji: '🏆', label: 'نقاط ممتازة',     condition: 'score >= 80'),
    Badge(id: 'save_1000',    emoji: '💰', label: 'وفرت ألف جنيه',   condition: 'saved >= 1000'),
    Badge(id: 'streak_100',   emoji: '👑', label: 'مئة يوم',          condition: 'streak >= 100'),
  ];

  Future<List<Badge>> checkNewBadges() async {
    // Check each badge condition against current user state
    // Only return badges NOT already awarded (stored in Hive)
    // Save newly awarded badges to Hive
    // Return list to trigger UI celebration
  }
}

// Badge unlock overlay (shown in home screen)
// Full-screen momentary overlay:
//   Black background with opacity 0.85
//   Badge emoji large (100px)
//   "شارة جديدة!" label
//   Badge name
//   Confetti in background
//   Auto-dismiss after 3 seconds or tap
```

---

### TASK-059 [ ]
**Title:** Monthly recap — Spotify Wrapped style
**Priority:** LOW
**Depends on:** TASK-023

```dart
// monthly_recap_screen.dart
// Full-screen dark background
// Animated slides (auto-advance + manual swipe):

// Slide 1: Month greeting
//   "فبراير في كلمة واحدة..." animated → then AI headline
//   Large text centered, white

// Slide 2: Income vs Expenses
//   Two large numbers animating up
//   Green (income) vs Red (expenses)
//   "وفرت X ج.م هذا الشهر" bottom

// Slide 3: Top category
//   Category icon large (emoji, 80px)
//   "أكتر حاجة صرفت عليها:"
//   Category name + amount
//   % of total spending

// Slide 4: Streak & score
//   Fire emoji 🔥 + streak days
//   Finance score arc (same widget as AI insights)

// Slide 5: Vs last month
//   Up/down arrow with %
//   "أحسن من الشهر اللي فات بـ X%" or opposite
//   Simple bar comparison

// Slide 6: Share card
//   Snapshot of key stats
//   FlowSpend watermark
//   Share button → share_plus
//   Creates image via RepaintBoundary + toImage()

// monthly_recap_service.dart
// Scheduled notification: 1st of every month at 9am
// Data collection: all stats for previous month
// Generate recap data locally + call Gemini for headline
// Store recap in ai_insights table with type='monthly_recap'
```

---

### TASK-060 [ ]
**Title:** Tests — unit + widget + integration smoke tests
**Priority:** MEDIUM
**Depends on:** ALL

```dart
// test/unit/models/transaction_model_test.dart
// Test: fromJson → toJson roundtrip with all fields
// Test: fromJson with null optional fields
// Test: computed properties (isExpense, signedAmount, etc.)

// test/unit/services/sms_parser_test.dart
// Test each bank pattern with real sample SMS:
const cibSms = 'Your CIB account has been debited EGP 1,250.00 at CARREFOUR on 20/01/2025';
const vodafoneSms = 'تم تحويل 500 جنيه من رصيدك لـ 01012345678 بتاريخ 20/01/2025';
// Assert: amount parsed correctly, bank detected, merchant extracted

// test/unit/services/voice_service_test.dart
// Test Arabic phrase parsing:
// "صرفت مية وخمسين على أكل" → {amount: 150, description: 'أكل'}
// "دفعت ألفين مواصلات" → {amount: 2000, description: 'مواصلات'}

// test/unit/utils/currency_formatter_test.dart
// 1250.5 → "١٢٥٠.٥٠ ج.م" (Arabic numerals)
// 1250.5 → "1,250.50 ج.م" (Western numerals)

// test/unit/utils/depreciation_test.dart
// MacBook 12000 EGP / 48 months = 250/month
// Gold: 0 depreciation

// test/unit/utils/finance_score_test.dart
// All budgets respected + 30-day streak + 80% goal = expect high score
// All budgets exceeded + 0 streak + 0 goals = expect low score

// test/unit/extensions/date_extensions_test.dart
// isToday, isYesterday, isThisMonth, toArabicDate

// test/widget/shared/app_card_test.dart
// Renders with correct background color
// onTap callback fires
// Border radius correct

// test/integration/auth_flow_test.dart (mock Supabase)
// Sign in → profile created → onboarding check → navigate
```

---

## ════════════════════════════════════════
## QUICK REFERENCE
## ════════════════════════════════════════

```
Total: 66 tasks (60 original + 6 auth sub-tasks)

Phase 1 — Setup:        001-008   (8 tasks)
Phase 2 — Data Layer:   009-014   (6 tasks)
Phase 3 — Services:     015-024   (10 tasks)
Phase 4 — Shared UI:    025-033   (9 tasks)
Phase 5 — Features:     034-052   (25 tasks including auth)
Phase 6 — Wiring:       053-056   (4 tasks)
Phase 7 — Polish:       057-060   (4 tasks)

Critical path (must do in order):
001 → 002 → 003 → 007 → 008 → 009 → 011 → 014 → 053 → 054 → 034 → 036

Can run in parallel after 014:
  Services: 015-024 (no UI dependency)
  Shared UI: 025-033 (no data dependency)
  Features: start after 053+054 done

Fastest MVP path (skip polish):
001-011 → 014 → 015-017 → 025-033 → 053-056 → 034-038 → DONE
```