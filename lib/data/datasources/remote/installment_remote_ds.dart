import 'package:supabase_flutter/supabase_flutter.dart';

import '../../models/installment_model.dart';

class InstallmentRemoteDs {
  final SupabaseClient _client;

  InstallmentRemoteDs(this._client);

  Future<List<InstallmentModel>> getAll(String userId) async {
    final data = await _client
        .from('installments')
        .select()
        .eq('user_id', userId)
        .order('end_date');
    return data.map((e) => InstallmentModel.fromJson(e)).toList();
  }

  Future<InstallmentModel> getById(String id) async {
    final data = await _client
        .from('installments')
        .select()
        .eq('id', id)
        .single();
    return InstallmentModel.fromJson(data);
  }

  Future<InstallmentModel> insert(InstallmentModel model) async {
    final data = await _client
        .from('installments')
        .insert(model.toJson()..remove('id'))
        .select()
        .single();
    return InstallmentModel.fromJson(data);
  }

  Future<InstallmentModel> update(InstallmentModel model) async {
    final data = await _client
        .from('installments')
        .update(model.toJson())
        .eq('id', model.id)
        .select()
        .single();
    return InstallmentModel.fromJson(data);
  }

  Future<void> delete(String id) async {
    await _client.from('installments').delete().eq('id', id);
  }

  Future<List<InstallmentModel>> getActive(String userId) async {
    final data = await _client
        .from('installments')
        .select()
        .eq('user_id', userId)
        .eq('is_completed', false)
        .order('end_date');
    return data.map((e) => InstallmentModel.fromJson(e)).toList();
  }
}
