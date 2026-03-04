import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:chamsou/Core/supabase_config.dart';
import 'package:chamsou/Features/profile/model/user_model.dart';

// ── Live auth stream ────────────────────────────────────────────────────────
final authStateProvider = StreamProvider<AuthState>(
  (_) => SupabaseConfig.client.auth.onAuthStateChange,
);

// ── Current Supabase user (null = signed out) ───────────────────────────────
final currentUserProvider = Provider<User?>((ref) {
  return ref.watch(authStateProvider).value?.session?.user;
});

// ── User role — drives shell routing ────────────────────────────────────────
final userRoleProvider = FutureProvider<UserRole?>((ref) async {
  final user = ref.watch(currentUserProvider);
  if (user == null) return null;
  try {
    final data = await SupabaseConfig.client
        .from('profiles')
        .select('role')
        .eq('id', user.id)
        .single();
    return UserRole.values.firstWhere(
      (e) => e.name == data['role'],
      orElse: () => UserRole.client,
    );
  } catch (_) {
    // profiles table missing or no row yet — default to client
    return UserRole.client;
  }
});

// ── Auth mutations (sign in / up / out / password) ──────────────────────────
class AuthNotifier extends Notifier<void> {
  @override
  void build() {}

  Future<void> signIn({required String email, required String password}) async {
    await SupabaseConfig.client.auth.signInWithPassword(
      email: email,
      password: password,
    );
  }

  Future<void> signUp({
    required String name,
    required String email,
    required String password,
    required String role, // 'client' or 'agency'
    String? phone,
  }) async {
    final response = await SupabaseConfig.client.auth.signUp(
      email: email,
      password: password,
      data: {'name': name, 'role': role, 'phone': phone},
    );

    final userId = response.user?.id;
    if (userId != null) {
      await SupabaseConfig.client.from('profiles').insert({
        'id': userId,
        'name': name,
        'phone': (phone != null && phone.isNotEmpty) ? phone : null,
        'role': role,
      });
    }
  }

  Future<void> signOut() async {
    await SupabaseConfig.client.auth.signOut();
  }

  Future<void> resetPassword(String email) async {
    await SupabaseConfig.client.auth.resetPasswordForEmail(email);
  }

  Future<void> updatePassword(String newPassword) async {
    await SupabaseConfig.client.auth.updateUser(
      UserAttributes(password: newPassword),
    );
  }
}

final authNotifierProvider = NotifierProvider<AuthNotifier, void>(
  AuthNotifier.new,
);
