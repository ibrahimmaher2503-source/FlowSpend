import 'package:supabase_flutter/supabase_flutter.dart';

import '../../models/profile_model.dart';

class ProfileRemoteDs {
  final SupabaseClient _client;

  ProfileRemoteDs(this._client);

  Future<ProfileModel> get(String userId) async {
    final data = await _client
        .from('profiles')
        .select()
        .eq('id', userId)
        .single();
    return ProfileModel.fromJson(data);
  }

  Future<ProfileModel> update(ProfileModel model) async {
    final data = await _client
        .from('profiles')
        .update(model.toJson())
        .eq('id', model.id)
        .select()
        .single();
    return ProfileModel.fromJson(data);
  }

  Future<void> updateFinanceScore(String userId, int score) async {
    await _client
        .from('profiles')
        .update({'finance_score': score})
        .eq('id', userId);
  }
}
