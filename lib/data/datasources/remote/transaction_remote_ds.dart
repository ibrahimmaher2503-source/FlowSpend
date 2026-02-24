import 'package:supabase_flutter/supabase_flutter.dart';

import '../../models/transaction_model.dart';

class TransactionRemoteDs {
  final SupabaseClient _client;

  TransactionRemoteDs(this._client);

  Future<List<TransactionModel>> getAll(
    String userId, {
    DateTime? dateFrom,
    DateTime? dateTo,
    String? categoryId,
    String? type,
    String? projectTag,
  }) async {
    var query = _client
        .from('transactions')
        .select('*, categories(*), wallets(*)')
        .eq('user_id', userId)
        .eq('is_deleted', false);

    if (dateFrom != null) {
      query = query.gte('date', dateFrom.toIso8601String());
    }
    if (dateTo != null) {
      query = query.lte('date', dateTo.toIso8601String());
    }
    if (categoryId != null) query = query.eq('category_id', categoryId);
    if (type != null) query = query.eq('type', type);
    if (projectTag != null) query = query.eq('project_tag', projectTag);

    final data = await query.order('date', ascending: false);
    return data.map((e) => TransactionModel.fromJson(e)).toList();
  }

  Future<TransactionModel> getById(String id) async {
    final data = await _client
        .from('transactions')
        .select()
        .eq('id', id)
        .single();
    return TransactionModel.fromJson(data);
  }

  Future<TransactionModel> insert(TransactionModel model) async {
    final data = await _client
        .from('transactions')
        .insert(model.toJson()..remove('id'))
        .select()
        .single();
    return TransactionModel.fromJson(data);
  }

  Future<TransactionModel> update(TransactionModel model) async {
    final data = await _client
        .from('transactions')
        .update(model.toJson())
        .eq('id', model.id)
        .select()
        .single();
    return TransactionModel.fromJson(data);
  }

  Future<void> softDelete(String id) async {
    await _client.from('transactions').update({
      'is_deleted': true,
      'deleted_at': DateTime.now().toIso8601String(),
    }).eq('id', id);
  }

  Future<Map<String, dynamic>> getMonthlySummary(
    String userId,
    DateTime month,
  ) async {
    final data = await _client
        .from('v_monthly_summary')
        .select()
        .eq('user_id', userId)
        .eq(
          'month',
          '${month.year}-${month.month.toString().padLeft(2, '0')}',
        )
        .single();
    return data;
  }

  Future<List<Map<String, dynamic>>> getCategorySpending(
    String userId,
    DateTime month,
  ) async {
    final data = await _client
        .from('v_category_spending_current_month')
        .select()
        .eq('user_id', userId);
    return data;
  }
}
