import 'package:supabase_flutter/supabase_flutter.dart';

abstract class AuthService {
  Future<void> signIn({required String email, required String password});

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
    required String role,
  });

  Future<void> signOut();

  Future<void> resetPassword(String email);

  Future<void> updatePassword(String newPassword);

  User? get currentUser;

  Stream<AuthState> get authStateChanges;
}
