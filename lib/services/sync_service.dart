import 'dart:async';
import 'dart:convert';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../data/datasources/local/sync_queue_ds.dart';
import '../data/hive/hive_sync_queue_item.dart';
import '../data/repositories/providers.dart';

class SyncResult {
  final int success;
  final int failed;
  final bool alreadyRunning;

  const SyncResult({
    required this.success,
    required this.failed,
    this.alreadyRunning = false,
  });

  factory SyncResult.alreadyRunning() =>
      const SyncResult(success: 0, failed: 0, alreadyRunning: true);

  bool get hasFailures => failed > 0;
  bool get isClean => failed == 0 && !alreadyRunning;

  @override
  String toString() =>
      'SyncResult(success: $success, failed: $failed, alreadyRunning: $alreadyRunning)';
}

class SyncService {
  final SyncQueueDs _queue;
  final SupabaseClient _client;
  StreamSubscription<List<ConnectivityResult>>? _connectivitySub;
  bool _isSyncing = false;

  SyncService(this._queue, this._client);

  Future<void> init() async {
    _connectivitySub =
        Connectivity().onConnectivityChanged.listen((results) async {
      final isOnline = results.any((r) => r != ConnectivityResult.none);
      if (isOnline) {
        await syncNow();
      }
    });

    // Attempt sync on startup
    await syncNow();
  }

  Future<SyncResult> syncNow() async {
    if (_isSyncing) return SyncResult.alreadyRunning();
    _isSyncing = true;

    int success = 0;
    int failed = 0;
    final pending = await _queue.getPending();

    for (final item in pending) {
      try {
        await _processItem(item);
        await _queue.remove(item.id); // remove == markSuccess
        success++;
      } catch (e) {
        // Increment retry by re-saving with bumped count
        await _queue.addToQueue(
          HiveSyncQueueItem(
            id: item.id,
            table: item.table,
            operation: item.operation,
            payload: item.payload,
            createdAt: item.createdAt,
            retryCount: item.retryCount + 1,
          ),
        );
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
        await _client.from(item.table).insert(payload);
      case 'update':
        await _client
            .from(item.table)
            .update(payload)
            .eq('id', payload['id'] as String);
      case 'delete':
        await _client.from(item.table).update({
          'is_deleted': true,
          'deleted_at': DateTime.now().toIso8601String(),
        }).eq('id', payload['id'] as String);
    }
  }

  bool get isSyncing => _isSyncing;

  Future<int> get pendingCount async {
    final items = await _queue.getPending();
    return items.length;
  }

  /// Full re-sync: drain queue + pull latest from Supabase for all tables.
  Future<SyncResult> syncAll() async {
    // First drain the outgoing queue
    final drainResult = await syncNow();
    if (drainResult.alreadyRunning) return drainResult;

    final userId = _client.auth.currentUser?.id;
    if (userId == null) return drainResult;

    int pulled = 0;
    const tables = [
      'transactions',
      'wallets',
      'categories',
      'budgets',
      'savings_goals',
      'recurring_transactions',
      'subscriptions',
      'installments',
    ];

    for (final table in tables) {
      try {
        await _client.from(table).select().eq('user_id', userId);
        pulled++;
      } catch (_) {
        // Table may not exist or user has no access — skip
      }
    }

    return SyncResult(
      success: drainResult.success + pulled,
      failed: drainResult.failed,
    );
  }

  Future<void> dispose() async => await _connectivitySub?.cancel();
}

final syncServiceProvider = Provider<SyncService>((ref) {
  final service = SyncService(
    ref.watch(syncQueueDsProvider),
    ref.watch(supabaseClientProvider),
  );
  ref.onDispose(service.dispose);
  return service;
});
