import 'package:supabase_flutter/supabase_flutter.dart';

import '../../models/category_model.dart';

class CategoryRemoteDs {
  final SupabaseClient _client;

  CategoryRemoteDs(this._client);

  Future<List<CategoryModel>> getAll(String userId) async {
    final data = await _client
        .from('categories')
        .select()
        .eq('user_id', userId)
        .order('sort_order');
    return data.map((e) => CategoryModel.fromJson(e)).toList();
  }

  Future<CategoryModel> getById(String id) async {
    final data = await _client
        .from('categories')
        .select()
        .eq('id', id)
        .single();
    return CategoryModel.fromJson(data);
  }

  Future<CategoryModel> insert(CategoryModel model) async {
    final data = await _client
        .from('categories')
        .insert(model.toJson()..remove('id'))
        .select()
        .single();
    return CategoryModel.fromJson(data);
  }

  Future<CategoryModel> update(CategoryModel model) async {
    final data = await _client
        .from('categories')
        .update(model.toJson())
        .eq('id', model.id)
        .select()
        .single();
    return CategoryModel.fromJson(data);
  }

  Future<void> delete(String id) async {
    await _client.from('categories').delete().eq('id', id);
  }
}
