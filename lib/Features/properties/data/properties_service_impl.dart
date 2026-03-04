import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:chamsou/Core/supabase_config.dart';
import 'package:chamsou/Features/properties/model/owner_model.dart';
import 'package:chamsou/Features/properties/data/properties_service.dart';

class PropertiesServiceImpl implements PropertiesService {
  SupabaseClient get _supabase => SupabaseConfig.client;

  @override
  Future<List<Owner>> fetchOwnersForAgency(String agencyId) async {
    final data = await _supabase
        .from('owners')
        .select()
        .eq('agency_id', agencyId)
        .order('full_name');
    return (data as List).map((e) => Owner.fromJson(e)).toList();
  }

  @override
  Future<Owner> createOwner({
    required String agencyId,
    required String fullName,
    required String phone,
    String? email,
  }) async {
    final data = await _supabase
        .from('owners')
        .insert({
          'agency_id': agencyId,
          'full_name': fullName,
          'phone': phone,
          'email': email,
        })
        .select()
        .single();
    return Owner.fromJson(data);
  }

  @override
  Future<void> updateOwner(
    String ownerId, {
    String? fullName,
    String? phone,
    String? email,
  }) async {
    final updates = <String, dynamic>{};
    if (fullName != null) updates['full_name'] = fullName;
    if (phone != null) updates['phone'] = phone;
    if (email != null) updates['email'] = email;
    if (updates.isEmpty) return;

    await _supabase.from('owners').update(updates).eq('id', ownerId);
  }
}
