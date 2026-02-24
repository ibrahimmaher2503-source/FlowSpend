import 'package:supabase_flutter/supabase_flutter.dart';

import '../../models/recurring_transaction_model.dart';

class RecurringRemoteDs {
  final SupabaseClient _client;

  RecurringRemoteDs(this._client);

  Future<List<RecurringTransactionModel>> getAll(String userId) async {
    final data = await _client
        .from('recurring_transactions')
        .select()
        .eq('user_id', userId)
        .order('next_date');
    return data
        .map((e) => RecurringTransactionModel.fromJson(e))
        .toList();
  }

  Future<RecurringTransactionModel> getById(String id) async {
    final data = await _client
        .from('recurring_transactions')
        .select()
        .eq('id', id)
        .single();
    return RecurringTransactionModel.fromJson(data);
  }

  Future<RecurringTransactionModel> insert(
    RecurringTransactionModel model,
  ) async {
    final data = await _client
        .from('recurring_transactions')
        .insert(model.toJson()..remove('id'))
        .select()
        .single();
    return RecurringTransactionModel.fromJson(data);
  }

  Future<RecurringTransactionModel> update(
    RecurringTransactionModel model,
  ) async {
    final data = await _client
        .from('recurring_transactions')
        .update(model.toJson())
        .eq('id', model.id)
        .select()
        .single();
    return RecurringTransactionModel.fromJson(data);
  }

  Future<void> delete(String id) async {
    await _client.from('recurring_transactions').delete().eq('id', id);
  }
}
