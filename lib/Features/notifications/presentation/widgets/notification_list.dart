import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Features/notifications/model/notification_model.dart';

class NotificationList extends StatelessWidget {
  final List<AppNotification> notifications;
  final Function(AppNotification)? onNotificationTap;
  final VoidCallback? onMarkAllRead;

  const NotificationList({
    super.key,
    required this.notifications,
    this.onNotificationTap,
    this.onMarkAllRead,
  });

  String _getTimeAgo(DateTime dateTime) {
    final difference = DateTime.now().difference(dateTime);
    if (difference.inMinutes < 60) {
      return '${difference.inMinutes}m ago';
    } else if (difference.inHours < 24) {
      return '${difference.inHours}h ago';
    } else if (difference.inDays < 7) {
      return '${difference.inDays}d ago';
    } else {
      return '${dateTime.day}/${dateTime.month}/${dateTime.year}';
    }
  }

  IconData _getNotificationIcon(NotificationType type) {
    switch (type) {
      case NotificationType.newListing:
        return Icons.home;
      case NotificationType.priceChange:
        return Icons.trending_down;
      case NotificationType.viewingConfirmation:
        return Icons.calendar_today;
      case NotificationType.agentReply:
        return Icons.message;
    }
  }

  Color _getNotificationColor(NotificationType type, BuildContext context) {
    switch (type) {
      case NotificationType.newListing:
        return context.primary;
      case NotificationType.priceChange:
        return Colors.green;
      case NotificationType.viewingConfirmation:
        return context.tertiary;
      case NotificationType.agentReply:
        return context.secondary;
    }
  }

  @override
  Widget build(BuildContext context) {
    final unreadCount = notifications.where((n) => !n.isRead).length;

    return Column(
      children: [
        if (unreadCount > 0 && onMarkAllRead != null)
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: onMarkAllRead,
              child: const Text('Mark all read'),
            ),
          ),
        Expanded(
          child: notifications.isEmpty
              ? _buildEmptyState(context)
              : ListView.separated(
                  padding: EdgeInsets.all(AppSpacing.screenMargin),
                  itemCount: notifications.length,
                  separatorBuilder: (_, __) => AppSpacing.gapSM,
                  itemBuilder: (context, index) {
                    final notification = notifications[index];
                    return _buildNotificationTile(context, notification);
                  },
                ),
        ),
      ],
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
            style: context.titleLarge?.copyWith(
              color: context.onSurfaceVariant,
            ),
          ),
          AppSpacing.gapSM,
          Text(
            'You\'re all caught up!',
            style: context.bodyMedium?.copyWith(
              color: context.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNotificationTile(BuildContext context, AppNotification notification) {
    final color = _getNotificationColor(notification.type, context);

    return GestureDetector(
      onTap: () => onNotificationTap?.call(notification),
      child: Container(
        padding: EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: notification.isRead
              ? context.surfaceContainerLow
              : context.primaryContainer.withOpacity(0.3),
          borderRadius: BorderRadius.circular(AppSpacing.radiusMD.r),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(AppSpacing.sm),
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(
                _getNotificationIcon(notification.type),
                color: color,
                size: 20,
              ),
            ),
            AppSpacing.hGapMD,
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          notification.title,
                          style: context.titleSmall?.copyWith(
                            fontWeight: notification.isRead
                                ? FontWeight.normal
                                : FontWeight.bold,
                          ),
                        ),
                      ),
                      Text(
                        _getTimeAgo(notification.dateTime),
                        style: context.bodySmall?.copyWith(
                          color: context.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  AppSpacing.gapXS,
                  Text(
                    notification.body,
                    style: context.bodyMedium?.copyWith(
                      color: context.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            if (!notification.isRead)
              Container(
                width: 8,
                height: 8,
                margin: EdgeInsets.only(left: AppSpacing.sm),
                decoration: BoxDecoration(
                  color: context.primary,
                  shape: BoxShape.circle,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
