import 'package:supabase_flutter/supabase_flutter.dart';

import '../../models/asset_model.dart';

class AssetRemoteDs {
  final SupabaseClient _client;

  AssetRemoteDs(this._client);

  Future<List<AssetModel>> getAll(String userId) async {
    final data = await _client
        .from('assets')
        .select()
        .eq('user_id', userId)
        .order('created_at', ascending: false);
    return data.map((e) => AssetModel.fromJson(e)).toList();
  }

  Future<AssetModel> getById(String id) async {
    final data =
        await _client.from('assets').select().eq('id', id).single();
    return AssetModel.fromJson(data);
  }

  Future<AssetModel> insert(AssetModel model) async {
    final data = await _client
        .from('assets')
        .insert(model.toJson()..remove('id'))
        .select()
        .single();
    return AssetModel.fromJson(data);
  }

  Future<AssetModel> update(AssetModel model) async {
    final data = await _client
        .from('assets')
        .update(model.toJson())
        .eq('id', model.id)
        .select()
        .single();
    return AssetModel.fromJson(data);
  }

  Future<void> delete(String id) async {
    await _client.from('assets').delete().eq('id', id);
  }

  Future<AssetModel> updateMarketValue(String id, double value) async {
    final data = await _client
        .from('assets')
        .update({
          'current_market_value': value,
          'last_value_update': DateTime.now().toIso8601String(),
        })
        .eq('id', id)
        .select()
        .single();
    return AssetModel.fromJson(data);
  }
}
