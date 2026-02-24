import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

import '../core/config/hive_config.dart';
import '../data/models/installment_model.dart';
import '../data/models/subscription_model.dart';

class NotificationService {
  static final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  // Channel IDs
  static const String _channelBills = 'bills';
  static const String _channelInsights = 'insights';
  static const String _channelStreak = 'streak';
  static const String _channelBudget = 'budget';

  // Notification IDs (stable per type)
  static const int idWeeklyDigest = 1000;
  static const int idDailyInsight = 1001;
  static const int idStreakReminder = 1002;
  static const int idBudgetWarningBase = 2000;
  static const int idBillBase = 3000;

  static Future<void> init() async {
    tz.initializeTimeZones();
    tz.setLocalLocation(tz.getLocation('Africa/Cairo'));

    const android = AndroidInitializationSettings('@mipmap/ic_launcher');
    const ios = DarwinInitializationSettings(
      requestAlertPermission: true,
      requestBadgePermission: true,
      requestSoundPermission: true,
    );
    await _plugin.initialize(
      settings: const InitializationSettings(android: android, iOS: ios),
      onDidReceiveNotificationResponse: _onTap,
    );

    await _createChannels();
  }

  static Future<void> _createChannels() async {
    final androidPlugin = _plugin.resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin>();

    await androidPlugin?.createNotificationChannel(
      const AndroidNotificationChannel(
        _channelBills,
        'الفواتير والالتزامات',
        description: 'تنبيهات المدفوعات والأقساط',
        importance: Importance.high,
        playSound: true,
      ),
    );
    await androidPlugin?.createNotificationChannel(
      const AndroidNotificationChannel(
        _channelInsights,
        'تحليلات مالية',
        description: 'رؤى وتقارير مالية',
        importance: Importance.low,
      ),
    );
    await androidPlugin?.createNotificationChannel(
      const AndroidNotificationChannel(
        _channelStreak,
        'الإنجازات',
        description: 'سلاسل التسجيل والشارات',
        importance: Importance.defaultImportance,
      ),
    );
    await androidPlugin?.createNotificationChannel(
      const AndroidNotificationChannel(
        _channelBudget,
        'تحذيرات الميزانية',
        description: 'تنبيه عند تجاوز الميزانية',
        importance: Importance.high,
      ),
    );
  }

  // Daily limit guard — max 2 non-critical notifications per day
  static bool _canSendToday() {
    final box = Hive.box(HiveConfig.settingsBox);
    final today = DateTime.now();
    final todayKey = 'notif_${today.year}_${today.month}_${today.day}';
    final sentToday = (box.get(todayKey) as int?) ?? 0;
    const maxPerDay = 2;
    if (sentToday >= maxPerDay) return false;
    box.put(todayKey, sentToday + 1);
    return true;
  }

  static Future<void> scheduleSubscriptionReminder(
    SubscriptionModel sub,
  ) async {
    if (!_canSendToday()) return;
    final reminderDays = sub.reminderDays;
    final dueDate = sub.nextRenewalDate.subtract(Duration(days: reminderDays));
    if (dueDate.isBefore(DateTime.now())) return;

    final scheduledDate = tz.TZDateTime(
      tz.local,
      dueDate.year,
      dueDate.month,
      dueDate.day,
      9,
    );

    await _plugin.zonedSchedule(
      id: idBillBase + sub.name.hashCode.abs() % 1000,
      title: '🔔 اشتراك ${sub.name} ينتهي قريباً',
      body:
          'سيتجدد بعد $reminderDays أيام بـ ${sub.cost.toStringAsFixed(2)} ج.م',
      scheduledDate: scheduledDate,
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          _channelBills,
          'الفواتير',
          importance: Importance.high,
          priority: Priority.high,
        ),
        iOS: DarwinNotificationDetails(),
      ),
      matchDateTimeComponents: DateTimeComponents.dateAndTime,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }

  static Future<void> scheduleInstallmentReminder(
    InstallmentModel inst,
  ) async {
    if (!_canSendToday()) return;
    final now = DateTime.now();
    final dueDay = inst.dayOfMonth;
    var dueDate = DateTime(now.year, now.month, dueDay);
    if (dueDate.isBefore(now)) {
      dueDate = DateTime(now.year, now.month + 1, dueDay);
    }
    final reminderDate = dueDate.subtract(Duration(days: inst.reminderDays));
    if (reminderDate.isBefore(now)) return;

    final scheduledDate = tz.TZDateTime(
      tz.local,
      reminderDate.year,
      reminderDate.month,
      reminderDate.day,
      9,
    );

    await _plugin.zonedSchedule(
      id: idBillBase + 1000 + inst.id.hashCode.abs() % 1000,
      title: '💳 قسط ${inst.name} قادم',
      body:
          'موعد القسط يوم $dueDay من الشهر — ${inst.monthlyInstallment.toStringAsFixed(2)} ج.م',
      scheduledDate: scheduledDate,
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          _channelBills,
          'الفواتير',
          importance: Importance.high,
        ),
        iOS: DarwinNotificationDetails(),
      ),
      matchDateTimeComponents: DateTimeComponents.dateAndTime,
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }

  static Future<void> showBudgetWarning(
    String categoryName,
    String categoryId,
    double percentage,
  ) async {
    if (!_canSendToday()) return;
    final pct = (percentage * 100).toStringAsFixed(0);
    await _show(
      id: idBudgetWarningBase + categoryId.hashCode.abs() % 1000,
      title: '⚠️ تجاوزت $pct% من ميزانية $categoryName',
      body: 'راجع مصاريفك في هذا التصنيف',
      channel: _channelBudget,
    );
  }

  static Future<void> showStreakMilestone(int days) async {
    final messages = <int, String>{
      7: '🔥 أسبوع كامل من التسجيل!',
      14: '⭐ أسبوعين متتاليين!',
      30: '💎 شهر كامل من الانضباط المالي!',
      60: '🏆 شهران — أنت بطل!',
      100: '👑 ١٠٠ يوم — أسطورة مالية!',
    };
    if (!messages.containsKey(days)) return;
    await _show(
      id: idStreakReminder,
      title: messages[days]!,
      body: 'استمر في تسجيل معاملاتك يومياً',
      channel: _channelStreak,
    );
  }

  static Future<void> showWeeklyDigest(String summary) async {
    await _show(
      id: idWeeklyDigest,
      title: '📊 ملخص أسبوعك المالي',
      body: summary,
      channel: _channelInsights,
    );
  }

  static Future<void> showDailyInsight(String insight) async {
    if (!_canSendToday()) return;
    await _show(
      id: idDailyInsight,
      title: '💡 نصيحة مالية اليوم',
      body: insight,
      channel: _channelInsights,
    );
  }

  static Future<void> _show({
    required int id,
    required String title,
    required String body,
    required String channel,
  }) async {
    await _plugin.show(
      id: id,
      title: title,
      body: body,
      notificationDetails: NotificationDetails(
        android: AndroidNotificationDetails(
          channel,
          channel,
          importance: Importance.defaultImportance,
        ),
        iOS: const DarwinNotificationDetails(),
      ),
    );
  }

  static void _onTap(NotificationResponse response) {
    // Navigate based on payload — handled by GoRouter
  }

  static Future<void> cancelAll() => _plugin.cancelAll();
  static Future<void> cancelById(int id) => _plugin.cancel(id: id);
  static Future<void> cancelBill(String id) =>
      cancelById(idBillBase + id.hashCode.abs() % 1000);
}

final notificationServiceProvider = Provider((_) => NotificationService());
