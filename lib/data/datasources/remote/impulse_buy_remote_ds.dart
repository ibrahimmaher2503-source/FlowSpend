import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../core/enums/impulse_decision.dart';
import '../../models/impulse_buy_model.dart';

class ImpulseBuyRemoteDs {
  final SupabaseClient _client;

  ImpulseBuyRemoteDs(this._client);

  Future<List<ImpulseBuyModel>> getAll(String userId) async {
    final data = await _client
        .from('impulse_buys')
        .select()
        .eq('user_id', userId)
        .order('added_at', ascending: false);
    return data.map((e) => ImpulseBuyModel.fromJson(e)).toList();
  }

  Future<ImpulseBuyModel> getById(String id) async {
    final data = await _client
        .from('impulse_buys')
        .select()
        .eq('id', id)
        .single();
    return ImpulseBuyModel.fromJson(data);
  }

  Future<ImpulseBuyModel> insert(ImpulseBuyModel model) async {
    final data = await _client
        .from('impulse_buys')
        .insert(model.toJson()..remove('id'))
        .select()
        .single();
    return ImpulseBuyModel.fromJson(data);
  }

  Future<ImpulseBuyModel> update(ImpulseBuyModel model) async {
    final data = await _client
        .from('impulse_buys')
        .update(model.toJson())
        .eq('id', model.id)
        .select()
        .single();
    return ImpulseBuyModel.fromJson(data);
  }

  Future<void> delete(String id) async {
    await _client.from('impulse_buys').delete().eq('id', id);
  }

  Future<ImpulseBuyModel> decide(
    String id,
    ImpulseDecision decision,
  ) async {
    final data = await _client
        .from('impulse_buys')
        .update({
          'decision': decision.toJson(),
          'decided_at': DateTime.now().toIso8601String(),
        })
        .eq('id', id)
        .select()
        .single();
    return ImpulseBuyModel.fromJson(data);
  }
}
