import 'package:supabase_flutter/supabase_flutter.dart';

import '../../models/subscription_model.dart';

class SubscriptionRemoteDs {
  final SupabaseClient _client;

  SubscriptionRemoteDs(this._client);

  Future<List<SubscriptionModel>> getAll(String userId) async {
    final data = await _client
        .from('subscriptions')
        .select()
        .eq('user_id', userId)
        .order('next_renewal_date');
    return data.map((e) => SubscriptionModel.fromJson(e)).toList();
  }

  Future<SubscriptionModel> getById(String id) async {
    final data = await _client
        .from('subscriptions')
        .select()
        .eq('id', id)
        .single();
    return SubscriptionModel.fromJson(data);
  }

  Future<SubscriptionModel> insert(SubscriptionModel model) async {
    final data = await _client
        .from('subscriptions')
        .insert(model.toJson()..remove('id'))
        .select()
        .single();
    return SubscriptionModel.fromJson(data);
  }

  Future<SubscriptionModel> update(SubscriptionModel model) async {
    final data = await _client
        .from('subscriptions')
        .update(model.toJson())
        .eq('id', model.id)
        .select()
        .single();
    return SubscriptionModel.fromJson(data);
  }

  Future<void> delete(String id) async {
    await _client.from('subscriptions').delete().eq('id', id);
  }

  Future<List<SubscriptionModel>> getUpcoming(
    String userId,
    int days,
  ) async {
    final cutoff = DateTime.now().add(Duration(days: days));
    final data = await _client
        .from('subscriptions')
        .select()
        .eq('user_id', userId)
        .eq('is_active', true)
        .lte('next_renewal_date', cutoff.toIso8601String())
        .order('next_renewal_date');
    return data.map((e) => SubscriptionModel.fromJson(e)).toList();
  }
}
