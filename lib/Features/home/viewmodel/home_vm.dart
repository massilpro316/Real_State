import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chamsou/Core/supabase_config.dart';
import 'package:chamsou/Features/properties/model/property_model.dart';

class HomeNotifier extends AsyncNotifier<List<Property>> {
  @override
  Future<List<Property>> build() async {
    final data = await SupabaseConfig.client
        .from('properties')
        .select()
        .eq('is_active', true)
        .order('created_at', ascending: false);
    return (data as List).map((e) => Property.fromJson(e)).toList();
  }

  Future<void> refresh() async {
    ref.invalidateSelf();
  }
}

final homePropertiesProvider =
    AsyncNotifierProvider<HomeNotifier, List<Property>>(HomeNotifier.new);
