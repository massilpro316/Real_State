import 'dart:typed_data';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:chamsou/Core/supabase_config.dart';
import 'package:chamsou/Features/profile/model/user_model.dart';
import 'package:chamsou/Shared/providers/auth_provider.dart';

class ProfileNotifier extends AsyncNotifier<UserProfile?> {
  @override
  Future<UserProfile?> build() async {
    final user = ref.watch(currentUserProvider);
    if (user == null) return null;
    final data = await SupabaseConfig.client
        .from('profiles')
        .select()
        .eq('id', user.id)
        .single();
    return UserProfile.fromJson(data, email: user.email ?? '');
  }

  Future<void> updateProfile({String? name, String? phone, String? bio}) async {
    final user = SupabaseConfig.client.auth.currentUser;
    if (user == null) return;
    final updates = <String, dynamic>{};
    if (name != null) updates['name'] = name;
    if (phone != null) updates['phone'] = phone;
    if (bio != null) updates['bio'] = bio;
    if (updates.isEmpty) return;
    await SupabaseConfig.client
        .from('profiles')
        .update(updates)
        .eq('id', user.id);
    ref.invalidateSelf();
  }

  Future<void> uploadAvatar(Uint8List bytes, String extension) async {
    final user = SupabaseConfig.client.auth.currentUser;
    if (user == null) return;
    final path = '${user.id}/avatar.$extension';
    await SupabaseConfig.client.storage.from('avatars').uploadBinary(
          path,
          bytes,
          fileOptions: const FileOptions(upsert: true),
        );
    final url =
        SupabaseConfig.client.storage.from('avatars').getPublicUrl(path);
    await SupabaseConfig.client
        .from('profiles')
        .update({'avatar_url': url})
        .eq('id', user.id);
    ref.invalidateSelf();
  }
}

final profileProvider =
    AsyncNotifierProvider<ProfileNotifier, UserProfile?>(ProfileNotifier.new);
