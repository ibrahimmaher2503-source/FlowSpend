import 'package:supabase_flutter/supabase_flutter.dart';

import '../../models/savings_goal_model.dart';

class SavingsGoalRemoteDs {
  final SupabaseClient _client;

  SavingsGoalRemoteDs(this._client);

  Future<List<SavingsGoalModel>> getAll(String userId) async {
    final data = await _client
        .from('savings_goals')
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false);
    return data.map((e) => SavingsGoalModel.fromJson(e)).toList();
  }

  Future<SavingsGoalModel> getById(String id) async {
    final data = await _client
        .from('savings_goals')
        .select()
        .eq('id', id)
        .single();
    return SavingsGoalModel.fromJson(data);
  }

  Future<SavingsGoalModel> insert(SavingsGoalModel model) async {
    final data = await _client
        .from('savings_goals')
        .insert(model.toJson()..remove('id'))
        .select()
        .single();
    return SavingsGoalModel.fromJson(data);
  }

  Future<SavingsGoalModel> update(SavingsGoalModel model) async {
    final data = await _client
        .from('savings_goals')
        .update(model.toJson())
        .eq('id', model.id)
        .select()
        .single();
    return SavingsGoalModel.fromJson(data);
  }

  Future<void> delete(String id) async {
    await _client.from('savings_goals').delete().eq('id', id);
  }

  /// Contribute to a savings goal.
  /// Note: In production, contributions should ideally go through a transaction
  /// with savings_goal_id set, letting DB triggers update current_amount.
  /// This method exists as a direct fallback for manual adjustments.
  Future<SavingsGoalModel> contribute(String id, double amount) async {
    final current = await getById(id);
    final updated = current.copyWith(
      currentAmount: current.currentAmount + amount,
    );
    return update(updated);
  }
}
