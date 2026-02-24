import 'package:supabase_flutter/supabase_flutter.dart';

import '../../models/shopping_item_model.dart';

class ShoppingListRemoteDs {
  final SupabaseClient _client;

  ShoppingListRemoteDs(this._client);

  Future<List<ShoppingItemModel>> getAll(String userId) async {
    final data = await _client
        .from('shopping_list')
        .select()
        .eq('user_id', userId)
        .order('priority', ascending: false)
        .order('created_at', ascending: false);
    return data.map((e) => ShoppingItemModel.fromJson(e)).toList();
  }

  Future<ShoppingItemModel> getById(String id) async {
    final data = await _client
        .from('shopping_list')
        .select()
        .eq('id', id)
        .single();
    return ShoppingItemModel.fromJson(data);
  }

  Future<ShoppingItemModel> insert(ShoppingItemModel model) async {
    final data = await _client
        .from('shopping_list')
        .insert(model.toJson()..remove('id'))
        .select()
        .single();
    return ShoppingItemModel.fromJson(data);
  }

  Future<ShoppingItemModel> update(ShoppingItemModel model) async {
    final data = await _client
        .from('shopping_list')
        .update(model.toJson())
        .eq('id', model.id)
        .select()
        .single();
    return ShoppingItemModel.fromJson(data);
  }

  Future<void> delete(String id) async {
    await _client.from('shopping_list').delete().eq('id', id);
  }

  Future<ShoppingItemModel> markPurchased(
    String id,
    double actualPrice,
  ) async {
    final data = await _client
        .from('shopping_list')
        .update({
          'is_purchased': true,
          'actual_price': actualPrice,
          'purchased_at': DateTime.now().toIso8601String(),
        })
        .eq('id', id)
        .select()
        .single();
    return ShoppingItemModel.fromJson(data);
  }
}
