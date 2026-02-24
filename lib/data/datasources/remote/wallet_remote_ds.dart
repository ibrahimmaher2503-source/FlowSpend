import 'package:supabase_flutter/supabase_flutter.dart';

import '../../models/wallet_model.dart';

class WalletRemoteDs {
  final SupabaseClient _client;

  WalletRemoteDs(this._client);

  Future<List<WalletModel>> getAll(String userId) async {
    final data = await _client
        .from('wallets')
        .select()
        .eq('user_id', userId)
        .order('sort_order');
    return data.map((e) => WalletModel.fromJson(e)).toList();
  }

  Future<WalletModel> getById(String id) async {
    final data = await _client
        .from('wallets')
        .select()
        .eq('id', id)
        .single();
    return WalletModel.fromJson(data);
  }

  Future<WalletModel> insert(WalletModel model) async {
    final data = await _client
        .from('wallets')
        .insert(model.toJson()..remove('id'))
        .select()
        .single();
    return WalletModel.fromJson(data);
  }

  Future<WalletModel> update(WalletModel model) async {
    final data = await _client
        .from('wallets')
        .update(model.toJson())
        .eq('id', model.id)
        .select()
        .single();
    return WalletModel.fromJson(data);
  }

  Future<void> delete(String id) async {
    await _client.from('wallets').delete().eq('id', id);
  }
}
