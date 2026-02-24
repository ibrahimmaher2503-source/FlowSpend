import 'dart:convert';

import 'dart:developer' as developer;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:workmanager/workmanager.dart';

import '../core/config/app_config.dart';
import '../core/config/hive_config.dart';
import '../core/enums/frequency_type.dart';
import '../data/models/recurring_transaction_model.dart';

// ─── Top-level callback required by WorkManager ──────────────────────────────
@pragma('vm:entry-point')
void callbackDispatcher() {
  Workmanager().executeTask((taskName, inputData) async {
    try {
      // Re-initialise everything for background isolate context
      await AppConfig.init();
      await Supabase.initialize(
        url: AppConfig.supabaseUrl,
        anonKey: AppConfig.supabaseAnonKey,
      );
      await HiveConfig.init();

      return switch (taskName) {
        BackgroundService.taskSmsSync => await _runSmsSync(),
        BackgroundService.taskRecurringCheck => await _runRecurringCheck(),
        BackgroundService.taskSubscriptionReminder =>
          await _runSubscriptionReminder(),
        BackgroundService.taskInstallmentReminder =>
          await _runInstallmentReminder(),
        BackgroundService.taskSyncQueue => await _runSyncQueue(),
        BackgroundService.taskGoldRate => await _runGoldRateUpdate(),
        _ => true,
      };
    } catch (e) {
      developer.log('Background task $taskName failed: $e', error: e);
      return false;
    }
  });
}

// ─── Background task implementations (idempotent) ────────────────────────────

Future<bool> _runSmsSync() async {
  final box = Hive.box(HiveConfig.settingsBox);
  final pending =
      List.from(box.get('pending_sms_tx', defaultValue: []) as List);
  await box.put('pending_sms_tx', pending);
  return true;
}

Future<bool> _runRecurringCheck() async {
  final client = Supabase.instance.client;
  final userId = client.auth.currentUser?.id;
  if (userId == null) return true;

  final today = DateTime.now();
  final todayIso =
      '${today.year}-${today.month.toString().padLeft(2, '0')}-${today.day.toString().padLeft(2, '0')}';

  final recurring = await client
      .from('recurring_transactions')
      .select()
      .eq('user_id', userId)
      .eq('is_active', true)
      .lte('next_date', todayIso);

  for (final r in recurring) {
    final model =
        RecurringTransactionModel.fromMap(Map<String, dynamic>.from(r as Map));
    if (model.autoAdd) {
      await client.from('transactions').insert({
        'id': _uuid(),
        'user_id': userId,
        'wallet_id': model.walletId,
        'category_id': model.categoryId,
        'amount': model.amount,
        'type': model.type.name,
        'description': model.description,
        'date': todayIso,
        'source': 'recurring',
        'recurring_id': model.id,
      });
    }
    final nextDate = _calculateNextDate(model);
    final nextIso =
        '${nextDate.year}-${nextDate.month.toString().padLeft(2, '0')}-${nextDate.day.toString().padLeft(2, '0')}';
    await client.from('recurring_transactions').update(
        {'next_date': nextIso, 'last_run_date': todayIso},).eq('id', model.id);
  }
  return true;
}

Future<bool> _runSubscriptionReminder() async {
  final client = Supabase.instance.client;
  final userId = client.auth.currentUser?.id;
  if (userId == null) return true;

  final today = DateTime.now();
  final threeDaysLater = today.add(const Duration(days: 3));
  final cutoff =
      '${threeDaysLater.year}-${threeDaysLater.month.toString().padLeft(2, '0')}-${threeDaysLater.day.toString().padLeft(2, '0')}';

  final subscriptions = await client
      .from('subscriptions')
      .select()
      .eq('user_id', userId)
      .eq('is_active', true)
      .lte('next_renewal_date', cutoff);

  // Store in Hive for the foreground to show notifications
  final box = Hive.box(HiveConfig.settingsBox);
  await box.put('pending_subscription_reminders', subscriptions);
  return true;
}

Future<bool> _runInstallmentReminder() async {
  final client = Supabase.instance.client;
  final userId = client.auth.currentUser?.id;
  if (userId == null) return true;

  final today = DateTime.now();
  final dueThreshold = today.day + 3;

  final installments = await client
      .from('installments')
      .select()
      .eq('user_id', userId)
      .eq('is_active', true)
      .lte('day_of_month', dueThreshold);

  final box = Hive.box(HiveConfig.settingsBox);
  await box.put('pending_installment_reminders', installments);
  return true;
}

Future<bool> _runSyncQueue() async {
  final client = Supabase.instance.client;
  if (client.auth.currentUser == null) return true;

  final box = await Hive.openBox(HiveConfig.syncQueueBox);
  final items = box.values
      .where((item) {
        final map = item as Map?;
        return ((map?['retryCount'] as int?) ?? 0) < 3;
      })
      .cast<Map>()
      .toList();

  for (final rawItem in items) {
    final id = rawItem['id'] as String;
    final table = rawItem['table'] as String;
    final operation = rawItem['operation'] as String;
    final payload =
        jsonDecode(rawItem['payload'] as String) as Map<String, dynamic>;
    try {
      switch (operation) {
        case 'insert':
          await client.from(table).insert(payload);
        case 'update':
          await client
              .from(table)
              .update(payload)
              .eq('id', payload['id'] as String);
        case 'delete':
          await client.from(table).update({
            'is_deleted': true,
            'deleted_at': DateTime.now().toIso8601String(),
          }).eq('id', payload['id'] as String);
        default:
          break;
      }
      await box.delete(id);
    } catch (e) {
      final retryCount = ((rawItem['retryCount'] as int?) ?? 0) + 1;
      await box.put(id, {...rawItem, 'retryCount': retryCount});
    }
  }
  return true;
}

Future<bool> _runGoldRateUpdate() async {
  // Signal the foreground to refresh gold price on next open.
  final box = Hive.box(HiveConfig.settingsBox);
  await box.put('bg_gold_refresh_requested', DateTime.now().toIso8601String());
  return true;
}

DateTime _calculateNextDate(RecurringTransactionModel model) {
  final last = model.nextDate;
  return switch (model.frequency) {
    FrequencyType.daily => last.add(const Duration(days: 1)),
    FrequencyType.weekly => last.add(const Duration(days: 7)),
    FrequencyType.monthly =>
      DateTime(last.year, last.month + 1, model.dayOfMonth ?? last.day),
    FrequencyType.yearly => DateTime(last.year + 1, last.month, last.day),
    // ignore: dead_code
    _ => last.add(const Duration(days: 1)),
  };
}

String _uuid() {
  // Lightweight UUID v4 without the package for background isolate
  final now = DateTime.now().millisecondsSinceEpoch;
  return '${now.toRadixString(16)}-xxxx-4xxx-yxxx'
      .replaceAllMapped(RegExp(r'[xy]'), (match) {
    final r = (now + match.start) % 16;
    final v = match.group(0) == 'x' ? r : (r & 0x3) | 0x8;
    return v.toRadixString(16);
  });
}

// ─── BackgroundService class ──────────────────────────────────────────────────

class BackgroundService {
  static const String taskSmsSync = 'sms_sync';
  static const String taskRecurringCheck = 'recurring_check';
  static const String taskSubscriptionReminder = 'subscription_reminder';
  static const String taskInstallmentReminder = 'installment_reminder';
  static const String taskSyncQueue = 'sync_queue';
  static const String taskGoldRate = 'gold_rate_update';

  static Future<void> registerAllTasks() async {
    await Workmanager().initialize(callbackDispatcher);

    // SMS sync — every 30 minutes (Android only)
    await Workmanager().registerPeriodicTask(
      taskSmsSync,
      taskSmsSync,
      frequency: const Duration(minutes: 30),
      constraints: Constraints(networkType: NetworkType.notRequired),
      existingWorkPolicy: ExistingPeriodicWorkPolicy.keep,
    );

    // Recurring transactions check — daily at 8am
    await Workmanager().registerPeriodicTask(
      taskRecurringCheck,
      taskRecurringCheck,
      frequency: const Duration(hours: 24),
      initialDelay: _delayUntilHour(8),
      existingWorkPolicy: ExistingPeriodicWorkPolicy.keep,
    );

    // Subscription reminders — daily at 9am
    await Workmanager().registerPeriodicTask(
      taskSubscriptionReminder,
      taskSubscriptionReminder,
      frequency: const Duration(hours: 24),
      initialDelay: _delayUntilHour(9),
      existingWorkPolicy: ExistingPeriodicWorkPolicy.keep,
    );

    // Installment reminders — daily at 9am
    await Workmanager().registerPeriodicTask(
      taskInstallmentReminder,
      taskInstallmentReminder,
      frequency: const Duration(hours: 24),
      initialDelay: _delayUntilHour(9),
      existingWorkPolicy: ExistingPeriodicWorkPolicy.keep,
    );

    // Sync queue drain — every 15 minutes (online only)
    await Workmanager().registerPeriodicTask(
      taskSyncQueue,
      taskSyncQueue,
      frequency: const Duration(minutes: 15),
      constraints: Constraints(networkType: NetworkType.connected),
      existingWorkPolicy: ExistingPeriodicWorkPolicy.keep,
    );

    // Gold rate update — daily at 10am
    await Workmanager().registerPeriodicTask(
      taskGoldRate,
      taskGoldRate,
      frequency: const Duration(hours: 24),
      initialDelay: _delayUntilHour(10),
      constraints: Constraints(networkType: NetworkType.connected),
      existingWorkPolicy: ExistingPeriodicWorkPolicy.keep,
    );
  }

  static Future<void> cancelAll() => Workmanager().cancelAll();

  static Duration _delayUntilHour(int hour) {
    final now = DateTime.now();
    var target = DateTime(now.year, now.month, now.day, hour);
    if (target.isBefore(now)) target = target.add(const Duration(days: 1));
    return target.difference(now);
  }
}

final backgroundServiceProvider = Provider((_) => BackgroundService());
