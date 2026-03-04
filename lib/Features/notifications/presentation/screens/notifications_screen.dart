import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Features/notifications/model/notification_model.dart';
import 'package:chamsou/Features/notifications/viewmodel/notifications_vm.dart';
import 'package:chamsou/Features/notifications/presentation/widgets/notification_tile.dart';
import 'package:chamsou/Shared/Components/loading_component.dart';
import 'package:chamsou/Shared/Components/error_component.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final notificationsAsync = ref.watch(notificationsProvider);

    return Scaffold(
      backgroundColor: context.surface,
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: context.surface,
        actions: [
          notificationsAsync.maybeWhen(
            data: (notifications) {
              final hasUnread = notifications.any((n) => !n.isRead);
              if (!hasUnread) return const SizedBox.shrink();
              return TextButton(
                onPressed: () =>
                    ref.read(notificationsProvider.notifier).markAllRead(),
                child: const Text('Mark all read'),
              );
            },
            orElse: () => const SizedBox.shrink(),
          ),
        ],
      ),
      body: notificationsAsync.when(
        loading: () =>
            const LoadingComponent(message: 'Loading notifications...'),
        error: (error, _) => ErrorComponent(
          error: error.toString(),
          onRetry: () => ref.invalidate(notificationsProvider),
        ),
        data: (notifications) => notifications.isEmpty
            ? _buildEmptyState(context)
            : _buildList(context, ref, notifications),
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.notifications_none,
            size: 80,
            color: context.onSurfaceVariant,
          ),
          AppSpacing.gapMD,
          Text(
            'No notifications',
            style: context.titleLarge?.copyWith(color: context.onSurfaceVariant),
          ),
          AppSpacing.gapSM,
          Text(
            'You\'re all caught up!',
            style:
                context.bodyMedium?.copyWith(color: context.onSurfaceVariant),
          ),
        ],
      ),
    );
  }

  Widget _buildList(
    BuildContext context,
    WidgetRef ref,
    List<AppNotification> notifications,
  ) {
    return ListView.separated(
      padding: EdgeInsets.all(AppSpacing.screenMargin),
      itemCount: notifications.length,
      separatorBuilder: (_, _) => AppSpacing.gapSM,
      itemBuilder: (context, index) {
        final notification = notifications[index];
        return NotificationTile(
          notification: notification,
          onTap: () => ref
              .read(notificationsProvider.notifier)
              .markRead(notification.id),
        );
      },
    );
  }
}
