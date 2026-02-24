import 'package:supabase_flutter/supabase_flutter.dart';

import '../../models/net_worth_model.dart';

/// Wraps the read-only Supabase views used for analytics.
/// All queries are view-based — no sync queue needed.
class AnalyticsRemoteDs {
  final SupabaseClient _client;

  AnalyticsRemoteDs(this._client);

  /// v_monthly_summary → income / expenses / savings for a given month (YYYY-MM)
  Future<Map<String, dynamic>> getMonthlySummary(
    String userId,
    String month, // e.g. "2025-01"
  ) async {
    final data = await _client
        .from('v_monthly_summary')
        .select()
        .eq('user_id', userId)
        .eq('month', month)
        .maybeSingle();
    return data ?? {};
  }

  /// v_category_spending_current_month → spent vs budget per category
  Future<List<Map<String, dynamic>>> getCategoryBreakdown(
    String userId,
  ) async {
    final data = await _client
        .from('v_category_spending_current_month')
        .select()
        .eq('user_id', userId);
    return List<Map<String, dynamic>>.from(data);
  }

  /// v_project_summary → cost per project_tag
  Future<List<Map<String, dynamic>>> getProjectSummary(
    String userId,
  ) async {
    final data =
        await _client.from('v_project_summary').select().eq('user_id', userId);
    return List<Map<String, dynamic>>.from(data);
  }

  /// v_net_worth → cash + assets - debt
  Future<NetWorthModel> getNetWorth(String userId) async {
    final data = await _client
        .from('v_net_worth')
        .select()
        .eq('user_id', userId)
        .single();
    return NetWorthModel.fromJson(data);
  }

  /// Aggregates daily spending for a given month from the transactions table.
  Future<List<Map<String, dynamic>>> getDailySpending(
    String userId,
    String month, // e.g. "2025-01"
  ) async {
    final year = int.parse(month.split('-')[0]);
    final mon = int.parse(month.split('-')[1]);
    final firstDay = DateTime(year, mon, 1);
    final lastDay = DateTime(year, mon + 1, 0);

    final data = await _client
        .from('transactions')
        .select('date, amount, type')
        .eq('user_id', userId)
        .eq('is_deleted', false)
        .eq('type', 'expense')
        .gte('date', firstDay.toIso8601String())
        .lte('date', lastDay.toIso8601String())
        .order('date');

    // Group by day
    final Map<String, double> byDay = {};
    for (final row in data) {
      final day = (row['date'] as String).substring(0, 10);
      byDay[day] = (byDay[day] ?? 0.0) + (row['amount'] as num).toDouble();
    }

    return byDay.entries.map((e) => {'date': e.key, 'total': e.value}).toList();
  }

  /// v_subscription_costs → monthly / yearly totals + unused count
  Future<List<Map<String, dynamic>>> getSubscriptionCosts(
    String userId,
  ) async {
    final data = await _client
        .from('v_subscription_costs')
        .select()
        .eq('user_id', userId);
    return List<Map<String, dynamic>>.from(data);
  }
}
