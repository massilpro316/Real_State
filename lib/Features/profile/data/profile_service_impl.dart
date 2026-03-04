import 'dart:typed_data';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:chamsou/Core/supabase_config.dart';
import 'package:chamsou/Features/profile/model/user_model.dart';
import 'package:chamsou/Features/profile/data/profile_service.dart';

class ProfileServiceImpl implements ProfileService {
  SupabaseClient get _supabase => SupabaseConfig.client;

  @override
  Future<UserProfile> fetchProfile(String userId, String email) async {
    final data = await _supabase
        .from('profiles')
        .select()
        .eq('id', userId)
        .single();
    return UserProfile.fromJson(data, email: email);
  }

  @override
  Future<void> updateProfile(UserProfile profile) async {
    await _supabase
        .from('profiles')
        .update(profile.toJson())
        .eq('id', profile.id);
  }

  @override
  Future<String> uploadAvatar(
    String userId,
    Uint8List bytes,
    String extension,
  ) async {
    final path = '$userId/avatar.$extension';
    await _supabase.storage
        .from('avatars')
        .uploadBinary(
          path,
          bytes,
          fileOptions: const FileOptions(upsert: true),
        );
    return _supabase.storage.from('avatars').getPublicUrl(path);
  }
}
