import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chamsou/Core/supabase_config.dart';
import 'package:chamsou/Features/properties/model/owner_model.dart';
import 'package:chamsou/Shared/providers/auth_provider.dart';

class OwnersNotifier extends AsyncNotifier<List<Owner>> {
  @override
  Future<List<Owner>> build() async {
    final user = ref.watch(currentUserProvider);
    if (user == null) return [];
    final data = await SupabaseConfig.client
        .from('owners')
        .select()
        .eq('agency_id', user.id)
        .order('full_name');
    return (data as List).map((e) => Owner.fromJson(e)).toList();
  }

  Future<Owner> addOwner({
    required String fullName,
    required String phone,
    String? email,
  }) async {
    final user = SupabaseConfig.client.auth.currentUser!;
    final data = await SupabaseConfig.client
        .from('owners')
        .insert({
          'agency_id': user.id,
          'full_name': fullName,
          'phone': phone,
          'email': email,
        })
        .select()
        .single();
    ref.invalidateSelf();
    return Owner.fromJson(data);
  }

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
    await SupabaseConfig.client
        .from('owners')
        .update(updates)
        .eq('id', ownerId);
    ref.invalidateSelf();
  }
}

final ownersProvider =
    AsyncNotifierProvider<OwnersNotifier, List<Owner>>(OwnersNotifier.new);
