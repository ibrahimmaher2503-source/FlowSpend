class AppStrings {
  // Common actions
  static const confirm = 'تأكيد';
  static const cancel = 'إلغاء';
  static const retry = 'إعادة المحاولة';
  static const undo = 'تراجع';

  // Errors
  static const somethingWentWrong = 'حدث خطأ';

  // Transactions
  static const expense = 'مصروف';
  static const income = 'دخل';
  static const transfer = 'تحويل';
  static const scanReceipt = 'مسح فاتورة';

  // Budgets
  static const exceededLimit = 'تجاوزت الحد';

  // Auth - Branding
  static const tagline = 'سيطر على مصاريفك بذكاء';
  static const dataProtected = 'بياناتك محمية ومشفرة';

  // Auth - Login
  static const login = 'تسجيل الدخول';
  static const email = 'البريد الإلكتروني';
  static const password = 'كلمة المرور';
  static const forgotPassword = 'نسيت كلمة المرور؟';
  static const noAccount = 'مفيش حساب؟';
  static const createAccount = 'سجل دلوقتي';
  static const or = 'أو';

  // Auth - Register
  static const register = 'إنشاء حساب';
  static const confirmPassword = 'تأكيد كلمة المرور';
  static const alreadyHaveAccount = 'عندك حساب؟';
  static const loginHere = 'سجل دخولك';

  // Auth - Password Reset
  static const resetPassword = 'استعادة كلمة المرور';
  static const sendResetLink = 'إرسال رابط الاستعادة';
  static const resetLinkSent = 'تم إرسال رابط الاستعادة';
  static const checkSpam = 'تقدر تدور في مجلد السبام';
  static const newPassword = 'كلمة المرور الجديدة';
  static const savePassword = 'حفظ كلمة المرور';
  static const passwordUpdated = 'تم تغيير كلمة المرور';

  // Auth - Validation
  static const fieldRequired = 'الحقل ده مطلوب';
  static const invalidEmail = 'البريد الإلكتروني مش صحيح';
  static const passwordTooShort = 'كلمة المرور لازم تكون 8 حروف على الأقل';
  static const passwordsDoNotMatch = 'كلمات المرور مش متطابقة';
  static const emailOrPasswordIncorrect = 'البريد أو كلمة المرور غلط';
  static const emailAlreadyRegistered = 'البريد ده مسجل قبل كده';
  static const tooManyAttempts = 'محاولات كتير، جرب بعد شوية';
  static const noInternetConnection = 'مفيش إنترنت';

  // Navigation - Bottom Navigation
  static const homeTab = 'الرئيسية';
  static const transactionsTab = 'المعاملات';
  static const analyticsTab = 'التحليلات';

  // Analytics - Header & Tabs
  static const analyticsCenter = 'مركز التحليلات';
  static const personalTab = 'شخصي';
  static const projectsTab = 'مشاريع';
  static const assetsTab = 'أصول';

  // Analytics - Metric Cards
  static const incomeLabel = 'الدخل';
  static const expensesLabel = 'المصروفات';
  static const savingsLabel = 'المدخرات';

  // Analytics - Charts
  static const monthlyComparison = 'مقارنة الأداء الشهري';
  static const comparedToPrevious = 'مقارنة بالشهر السابق';
  static const spendingBreakdown = 'تفاصيل الإنفاق';
  static const total = 'المجموع';
  static const other = 'أخرى';

  // Analytics - Assets
  static const netWorth = 'صافي الثروة';
  static const cashLabel = 'نقدي';
  static const assetsLabel = 'أصول';
  static const debtLabel = 'ديون';

  // Analytics - Empty States
  static const noAnalyticsData = 'مفيش بيانات كفاية';
  static const noProjects = 'مفيش مشاريع';
  static const noAssets = 'مفيش أصول';

  // Analytics - Month Picker
  static const selectMonth = 'اختر الشهر';

  // Settings - Main
  static const settings = 'الإعدادات';
  static const manageWallets = 'إدارة المحافظ';
  static const manageCategories = 'إدارة الفئات';
  static const securityPrivacy = 'الأمان والخصوصية';
  static const dataExport = 'تصدير البيانات';

  // Wallets Management
  static const wallets = 'المحافظ';
  static const manageWalletsDesc = 'إدارة المحافظ والتحويلات';
  static const addWallet = 'إضافة محفظة';
  static const editWallet = 'تعديل المحفظة';
  static const walletName = 'اسم المحفظة';
  static const walletNameRequired = 'اسم المحفظة مطلوب';
  static const walletType = 'نوع المحفظة';
  static const initialBalance = 'الرصيد الابتدائي';
  static const icon = 'الأيقونة';
  static const selectIcon = 'اختر أيقونة';
  static const changeIcon = 'تغيير الأيقونة';
  static const color = 'اللون';
  static const selectColor = 'اختر لون';
  static const changeColor = 'تغيير اللون';
  static const cash = 'نقدي';
  static const bank = 'بنك';
  static const mobileWallet = 'محفظة موبايل';
  static const transferFunds = 'تحويل أموال';
  static const fromWallet = 'من محفظة';
  static const sourceWallet = 'من محفظة';
  static const sourceWalletRequired = 'يجب اختيار المحفظة المصدر';
  static const toWallet = 'إلى محفظة';
  static const destinationWallet = 'إلى محفظة';
  static const destinationWalletRequired = 'يجب اختيار المحفظة الوجهة';
  static const transferAmount = 'المبلغ';
  static const amountRequired = 'المبلغ مطلوب';
  static const amountMustBePositive = 'المبلغ يجب أن يكون أكبر من صفر';
  static const hideWallet = 'إخفاء المحفظة';
  static const showWallet = 'إظهار المحفظة';
  static const cannotDeleteLastWallet = 'لا يمكن حذف آخر محفظة';
  static const insufficientBalance = 'الرصيد غير كافٍ';
  static const sameWalletTransfer = 'لا يمكن التحويل لنفس المحفظة';
  static const cannotTransferToSameWallet = 'لا يمكن التحويل لنفس المحفظة';
  static const transferSuccess = 'تم التحويل بنجاح';
  static const noWalletsYet = 'لا توجد محافظ بعد';
  static const reorder = 'إعادة ترتيب';

  // Categories Management
  static const categories = 'الفئات';
  static const expenseCategories = 'فئات المصروفات';
  static const incomeCategories = 'فئات الدخل';
  static const addCategory = 'إضافة فئة';
  static const editCategory = 'تعديل الفئة';
  static const categoryName = 'اسم الفئة';
  static const monthlyBudget = 'الميزانية الشهرية';
  static const unlimited = 'غير محدود';
  static const systemCategory = 'فئة النظام';
  static const customCategory = 'فئة مخصصة';
  static const cannotDeleteSystemCategory = 'لا يمكن حذف فئات النظام';
  static const budgetCannotBeNegative = 'الميزانية لا يمكن أن تكون سالبة';

  // Security & Privacy
  static const security = 'الأمان';
  static const privacy = 'الخصوصية';
  static const biometricAuth = 'المصادقة البيومترية';
  static const enableBiometric = 'تفعيل المصادقة البيومترية';
  static const biometricVerificationFailed = 'فشلت المصادقة البيومترية. حاول مرة أخرى';
  static const biometricNotSupported = 'الجهاز لا يدعم المصادقة البيومترية';
  static const autoLock = 'القفل التلقائي';
  static const privacyMode = 'وضع الخصوصية';
  static const fakeScreen = 'الشاشة الوهمية';
  static const fakeScreenWarning = 'سيظهر رصيد مختلف عن الحقيقي';
  static const activeSessions = 'الجلسات النشطة';
  static const signOutAllDevices = 'تسجيل الخروج من كل الأجهزة';
  static const currentDevice = 'هذا الجهاز';
  static const lastActive = 'آخر نشاط';
  static const signOutSuccess = 'تم تسجيل الخروج بنجاح';

  // Data Export
  static const exportData = 'تصدير البيانات';
  static const selectDateRange = 'اختر الفترة الزمنية';
  static const thisMonth = 'هذا الشهر';
  static const lastMonth = 'الشهر الماضي';
  static const last3Months = 'آخر 3 أشهر';
  static const thisYear = 'هذا العام';
  static const allTime = 'كل الوقت';
  static const customRange = 'فترة مخصصة';
  static const selectFormat = 'اختر الصيغة';
  static const pdfFormat = 'PDF';
  static const csvFormat = 'CSV (Excel)';
  static const filterByType = 'تصفية حسب النوع';
  static const allTransactions = 'كل المعاملات';
  static const expensesOnly = 'المصروفات فقط';
  static const incomeOnly = 'الدخل فقط';
  static const selectCategories = 'اختر الفئات';
  static const estimatedCount = 'العدد المتوقع';
  static const estimatedSize = 'الحجم المتوقع';
  static const exportButton = 'تصدير';
  static const exporting = 'جاري الإنشاء...';
  static const exportSuccess = 'تم التصدير بنجاح';
  static const exportFailed = 'فشل التصدير، حاول مرة أخرى';
  static const noDataAvailable = 'لا توجد بيانات متاحة';
  static const transactions = 'معاملة';

  // Common
  static const save = 'حفظ';
  static const delete = 'حذف';
  static const edit = 'تعديل';
  static const close = 'إغلاق';
  static const done = 'تم';
  static const amount = 'المبلغ';
  static const name = 'الاسم';
  static const type = 'النوع';
  static const date = 'التاريخ';
  static const note = 'ملاحظة';
  static const loading = 'جاري التحميل...';
  static const success = 'نجح';
  static const error = 'خطأ';
  static const errorOccurred = 'حدث خطأ';
  static const needTwoWallets = 'تحتاج إلى محفظتين على الأقل';
  static const transferSuccessful = 'تم تحويل الأموال بنجاح';
  static const exampleWalletName = 'مثال: محفظة نقدي';
  static const optionalNote = 'ملاحظة اختيارية...';

  // Impulse Buy Control
  static const impulseBuyTitle = 'قائمة الانتظار';
  static const waitingListTab = 'قائمة الانتظار';
  static const boughtTab = 'اشتريت';
  static const resistedTab = 'مقاومت';
  static const decisionPrompt = 'هل لسه عايزها؟';
  static const buyButton = 'آه، اشتريها';
  static const resistButton = 'لا، قاومت!';
  static const addImpulseItem = 'إضافة عنصر';
  static const itemName = 'اسم العنصر';
  static const estimatedPrice = 'السعر المتوقع';
  static const itemUrl = 'رابط المنتج';
  static const imageUrl = 'رابط الصورة';
  static const priceNotSpecified = 'السعر غير محدد';
  static const totalSavings = 'إجمالي المدخرات';

  // Impulse Buy - Empty States & Messages
  static const noItemsYet = 'لا توجد عناصر';
  static const addItemAndWait = 'أضف عنصراً تريد شراءه وانتظر 30 يوماً لتقرر';
  static const noBoughtItemsYet = 'لم تشتري أي عناصر بعد';
  static const boughtItemsAppearHere = 'العناصر التي قررت شراءها ستظهر هنا';
  static const noResistedItemsYet = 'لم تقاوم أي عناصر بعد';
  static const resistedItemsAppearHere = 'العناصر التي قاومت شراءها ستظهر هنا';
  static const errorLoadingItems = 'حدث خطأ أثناء تحميل العناصر';
  static const saved = 'وفرت';

  // Impulse Buy - Actions & Errors
  static const openLink = 'فتح الرابط';
  static const cannotOpenLink = 'لا يمكن فتح الرابط';
  static const errorOpeningLink = 'حدث خطأ أثناء فتح الرابط';
  static const day = 'يوم';
  static const saving = 'جارِ الحفظ...';

  // Impulse Buy - Validation Messages
  static const itemNameRequired = 'اسم العنصر مطلوب';
  static const priceMustBeNumber = 'السعر يجب أن يكون رقماً';
  static const priceMustBePositive = 'السعر يجب أن يكون أكبر من أو يساوي 0';
  static const invalidUrl = 'رابط غير صحيح';

  // Impulse Buy - Form Hints & Messages
  static const optional = 'اختياري';
  static const exampleSmartwatch = 'مثال: ساعة ذكية';
  static const examplePrice = 'مثال: 2500';
  static const addItemSuccess = 'تمت الإضافة بنجاح';
  static const resistSuccess = '💪 أحسنت! قاومت الشراء';

  // Impulse Buy - Date Formatting
  static const today = 'اليوم';
  static const yesterday = 'أمس';
  static const ago = 'منذ';
  static const daysAgo = 'يوم';

  // AI Insights - Screen Title
  static const aiInsightsTitle = 'رؤى مالية ذكية';

  // AI Insights - Financial Health Score
  static const financialHealthScore = 'مؤشر الصحة المالية';
  static const scoreDetails = 'التفاصيل';
  static const lastUpdated = 'آخر تحديث';
  static const now = 'الآن';
  static const minutesAgo = 'منذ {count} دقيقة';
  static const hoursAgo = 'منذ {count} ساعة';
  static const daysAgoCount = 'منذ {count} يوم';
  static const ratingPoor = 'ضعيف';
  static const ratingFair = 'متوسط';
  static const ratingGood = 'جيد';
  static const ratingExcellent = 'ممتاز';
  static const budgetAdherence = 'الالتزام بالميزانية';
  static const savingsRate = 'معدل التوفير';
  static const dailyStreak = 'الاستمرارية اليومية';
  static const goalProgress = 'تقدم الأهداف';
  static const insufficientData = 'نحتاج بيانات أكثر - سجل معاملاتك لمدة أسبوع';
  static const calculationExplanation = 'كيف نحسب النقاط';

  // AI Insights - Can I Afford It
  static const canIAffordTitle = 'هل أقدر أشتري ده؟';
  static const productName = 'اسم المنتج';
  static const productNameHint = 'مثال: آيفون ١٥ برو ماكس';
  static const productPrice = 'السعر';
  static const productPriceHint = 'أدخل السعر بالجنيه';
  static const analyzeButton = 'حلل وضعي المالي';
  static const analyzing = 'جاري التحليل...';
  static const verdictCanAfford = 'قدر تشتريه دلوقتي';
  static const verdictCannot = 'مش قادر دلوقتي';
  static const verdictRisky = 'ممكن بس خطر';
  static const weeksToSave = '{count} أسبوع للتوفير';
  static const analyzeAnother = 'تحليل عنصر تاني';
  static const analysisError = 'حدث مشكلة في التحليل - جرب تاني';
  static const approximateResult = '⚠️ نتيجة تقريبية';
  static const aiGenerated = '✨ تحليل من الذكاء الاصطناعي';

  // AI Insights - Receipt Judge
  static const receiptJudgeTitle = 'قاضي الفواتير';
  static const uploadNewReceipt = 'ارفع فاتورة جديدة';
  static const analyzingReceipt = 'جاري تحليل الفاتورة...';
  static const cannotReadReceipt = 'مش قادر أقرا الفاتورة - جرب صورة أوضح';
  static const receiptNotClear = 'الفاتورة مش واضحة - النتيجة تقريبية';
  static const ratingJustified = 'مبرر';
  static const ratingQuestionable = 'مشكوك فيه';
  static const ratingWasteful = 'إسراف';
  static const viewHistory = 'عرض السابقة';
  static const shareCommentary = 'مشاركة';
  static const deleteReceipt = 'حذف';

  // AI Insights - Monthly Insights
  static const monthlyInsightsTitle = 'رؤى شهرية ذكية';
  static const savingsOpportunity = 'فرصة توفير';
  static const positivePattern = 'نمط إنفاق إيجابي';
  static const refreshInsights = 'تحديث الرؤى';
  static const generatingInsights = 'جاري توليد الرؤى...';
  static const noInsightsData = 'مفيش بيانات كفاية للتحليل';
  static const needMoreDays = 'هنبدأ نديك رؤى شهرية بعد ٣٠ يوم من استخدامك للتطبيق';
  static const recordTransactions = 'سجل مصاريفك لمدة أسبوع وهنعرض رؤى مفيدة';
  static const fromCache = '(من الكاش)';
  static const fromMonth = 'من {month}';
  static const monthlyImpact = '{amount} ج.م/شهر';
  static const percentImprovement = '{percent}% تحسن';

  // AI Insights - Error Messages
  static const aiNoInternet = 'مفيش إنترنت - النتيجة تقريبية من بياناتك المحلية';
  static const aiRateLimitReached = 'وصلت للحد اليومي من التحليلات - جرب بكره 🔄';
  static const aiServiceSlow = 'الخدمة بطيئة - هنعرض نتيجة تقريبية';
  static const aiGenericError = 'حدث خطأ - النتيجة من حساباتنا المحلية';
  static const needInternet = 'تحتاج اتصال بالإنترنت لاستخدام هذه الميزة';
  static const tryAgainLater = 'جرب بعد شوية';

  // AI Insights - Additional UI strings
  static const improvement = 'تحسن';
  static const savings = 'توفير';
  static const selectImageSource = 'اختار مصدر الصورة';
  static const takePhoto = 'التقط صورة';
  static const useCamera = 'استخدم الكاميرا لتصوير الفاتورة';
  static const chooseFromGallery = 'اختر من المعرض';
  static const selectFromDevice = 'اختر صورة فاتورة من الجهاز';
  static const anotherReceipt = 'فاتورة تانية';
  static const previousReceipts = 'الفواتير السابقة';
  static const readingReceipt = 'جاري قراءة الفاتورة...';
  static const egp = 'ج.م';
  static const noNetworkOfflineResult = 'نتيجة تقريبية (بدون إنترنت)';
  static const offlineResultsFromCache = 'نتائج من الكاش (بدون إنترنت)';
  static const loadingInsights = 'جاري تحميل الرؤى...';
  static const insightsError = 'حدث خطأ في تحميل الرؤى';
  static const refreshPage = 'جرب تحديث الصفحة';
  static const shareJudgment = 'حُكم على فاتورتي 😂';
  static const flowspendTagline = '📱 FlowSpend - رؤى مالية ذكية';
  static const shareError = 'حدث مشكلة في المشاركة - جرب تاني';
  static const cameraError = 'حدث مشكلة في فتح الكاميرا/المعرض - جرب تاني';
  static const uploadReceiptPrompt = 'صور الفاتورة واعرف رأي الذكاء الاصطناعي فيها';
  static const uploadReceiptDescription = 'هيحللها ويقولك لو كانت مصاريف معقولة ولا إسراف 😂';
  static const noEnoughDataForInsights = 'مفيش بيانات كفاية للتحليل';
  static const recordExpensesPrompt = 'سجل مصاريفك لمدة أسبوع وهنعرض رؤى مفيدة عن عاداتك المالية';

  // Month names in Arabic
  static const monthJanuary = 'يناير';
  static const monthFebruary = 'فبراير';
  static const monthMarch = 'مارس';
  static const monthApril = 'أبريل';
  static const monthMay = 'مايو';
  static const monthJune = 'يونيو';
  static const monthJuly = 'يوليو';
  static const monthAugust = 'أغسطس';
  static const monthSeptember = 'سبتمبر';
  static const monthOctober = 'أكتوبر';
  static const monthNovember = 'نوفمبر';
  static const monthDecember = 'ديسمبر';

  // Helper to get month name by index (1-12)
  static String getMonthName(int month) {
    const months = [
      monthJanuary,
      monthFebruary,
      monthMarch,
      monthApril,
      monthMay,
      monthJune,
      monthJuly,
      monthAugust,
      monthSeptember,
      monthOctober,
      monthNovember,
      monthDecember,
    ];
    if (month < 1 || month > 12) return '';
    return months[month - 1];
  }

  // Private constructor
  AppStrings._();
}
