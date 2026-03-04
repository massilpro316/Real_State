import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chamsou/Core/supabase_config.dart';
import 'package:chamsou/Features/notifications/model/notification_model.dart';
import 'package:chamsou/Shared/providers/auth_provider.dart';

class NotificationsNotifier extends AsyncNotifier<List<AppNotification>> {
  @override
  Future<List<AppNotification>> build() async {
    final user = ref.watch(currentUserProvider);
    if (user == null) return [];
    final data = await SupabaseConfig.client
        .from('notifications')
        .select()
        .eq('user_id', user.id)
        .order('created_at', ascending: false)
        .limit(50);
    return data.map((e) => AppNotification.fromJson(e)).toList();
  }

  Future<void> markRead(String notificationId) async {
    await SupabaseConfig.client
        .from('notifications')
        .update({'is_read': true})
        .eq('id', notificationId);
    ref.invalidateSelf();
  }

  Future<void> markAllRead() async {
    final user = SupabaseConfig.client.auth.currentUser;
    if (user == null) return;
    await SupabaseConfig.client
        .from('notifications')
        .update({'is_read': true})
        .eq('user_id', user.id)
        .eq('is_read', false);
    ref.invalidateSelf();
  }
}

final notificationsProvider =
    AsyncNotifierProvider<NotificationsNotifier, List<AppNotification>>(
  NotificationsNotifier.new,
);
