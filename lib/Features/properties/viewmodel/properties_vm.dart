import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chamsou/Core/supabase_config.dart';
import 'package:chamsou/Features/profile/model/user_model.dart';
import 'package:chamsou/Features/properties/model/property_model.dart';
import 'package:chamsou/Shared/providers/auth_provider.dart';

class PropertiesNotifier extends AsyncNotifier<List<Property>> {
  @override
  Future<List<Property>> build() async {
    final user = ref.watch(currentUserProvider);
    if (user == null) return [];
    final role = await ref.watch(userRoleProvider.future);

    if (role == UserRole.agency) {
      // Agency sees their own properties with owner info
      final data = await SupabaseConfig.client
          .from('properties')
          .select('*, owners(*)')
          .eq('agency_id', user.id)
          .order('created_at', ascending: false);
      return (data as List).map((e) => Property.fromJson(e)).toList();
    } else {
      // Client sees only active properties (no owner info)
      final data = await SupabaseConfig.client
          .from('properties')
          .select()
          .eq('is_active', true)
          .order('created_at', ascending: false);
      return (data as List).map((e) => Property.fromJson(e)).toList();
    }
  }

  Future<void> createProperty(Map<String, dynamic> data) async {
    await SupabaseConfig.client.from('properties').insert(data);
    ref.invalidateSelf();
  }

  Future<void> updateProperty(String id, Map<String, dynamic> updates) async {
    await SupabaseConfig.client
        .from('properties')
        .update(updates)
        .eq('id', id);
    ref.invalidateSelf();
  }

  Future<void> toggleActive(String id, bool isActive) async {
    await SupabaseConfig.client
        .from('properties')
        .update({'is_active': isActive})
        .eq('id', id);
    ref.invalidateSelf();
  }

  Future<List<String>> uploadImages(
      String propertyId, List<Map<String, dynamic>> files) async {
    final urls = <String>[];
    for (final file in files) {
      final bytes = file['bytes'] as List<int>;
      final ext = file['extension'] as String;
      final path = '$propertyId/${DateTime.now().millisecondsSinceEpoch}.$ext';
      await SupabaseConfig.client.storage
          .from('property-images')
          .uploadBinary(path, bytes as dynamic);
      urls.add(SupabaseConfig.client.storage
          .from('property-images')
          .getPublicUrl(path));
    }
    return urls;
  }
}

final propertiesProvider =
    AsyncNotifierProvider<PropertiesNotifier, List<Property>>(
  PropertiesNotifier.new,
);
