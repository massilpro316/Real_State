import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chamsou/Core/supabase_config.dart';
import 'package:chamsou/Shared/providers/auth_provider.dart';

class FavoritesNotifier extends AsyncNotifier<Set<String>> {
  @override
  Future<Set<String>> build() async {
    final user = ref.watch(currentUserProvider);
    if (user == null) return {};
    final data = await SupabaseConfig.client
        .from('favorites')
        .select('property_id')
        .eq('user_id', user.id);
    return {for (final row in data) row['property_id'] as String};
  }

  Future<void> toggle(String propertyId) async {
    final current = state.value ?? {};
    if (current.contains(propertyId)) {
      await _remove(propertyId);
    } else {
      await _add(propertyId);
    }
    ref.invalidateSelf();
  }

  Future<void> _add(String propertyId) async {
    final userId = SupabaseConfig.client.auth.currentUser!.id;
    await SupabaseConfig.client.from('favorites').upsert(
      {'user_id': userId, 'property_id': propertyId},
      onConflict: 'user_id,property_id',
      ignoreDuplicates: true,
    );
  }

  Future<void> _remove(String propertyId) async {
    final userId = SupabaseConfig.client.auth.currentUser!.id;
    await SupabaseConfig.client
        .from('favorites')
        .delete()
        .eq('user_id', userId)
        .eq('property_id', propertyId);
  }
}

final favoritesProvider =
    AsyncNotifierProvider<FavoritesNotifier, Set<String>>(
  FavoritesNotifier.new,
);
