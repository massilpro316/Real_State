import 'dart:typed_data';
import 'package:chamsou/Features/profile/model/user_model.dart';

abstract class ProfileService {
  Future<UserProfile> fetchProfile(String userId, String email);

  Future<void> updateProfile(UserProfile profile);

  Future<String> uploadAvatar(String userId, Uint8List bytes, String extension);
}
