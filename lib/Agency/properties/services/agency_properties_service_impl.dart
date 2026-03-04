import 'package:chamsou/Core/supabase_config.dart';
import 'package:chamsou/Features/properties/model/property_model.dart';
import 'package:chamsou/Features/properties/model/owner_model.dart';
import 'agency_properties_service.dart';

class AgencyPropertiesServiceImpl implements AgencyPropertiesService {
  @override
  Future<List<Property>> fetchProperties(String agencyId) async {
    final data = await SupabaseConfig.client
        .from('properties')
        .select('*, owners(*)')
        .eq('agency_id', agencyId)
        .order('created_at', ascending: false);
    return (data as List).map((e) => Property.fromJson(e)).toList();
  }

  @override
  Future<void> createProperty(Map<String, dynamic> data) async {
    await SupabaseConfig.client.from('properties').insert(data);
  }

  @override
  Future<void> updateProperty(String id, Map<String, dynamic> updates) async {
    await SupabaseConfig.client
        .from('properties')
        .update(updates)
        .eq('id', id);
  }

  @override
  Future<void> toggleActive(String id, bool isActive) async {
    await SupabaseConfig.client
        .from('properties')
        .update({'is_active': isActive})
        .eq('id', id);
  }

  @override
  Future<void> deleteProperty(String id) async {
    await SupabaseConfig.client.from('properties').delete().eq('id', id);
  }

  @override
  Future<List<Owner>> fetchOwners(String agencyId) async {
    final data = await SupabaseConfig.client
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
    final data = await SupabaseConfig.client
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
}
