import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Features/notifications/model/notification_model.dart';

class NotificationTile extends StatelessWidget {
  final AppNotification notification;
  final VoidCallback onTap;

  const NotificationTile({
    super.key,
    required this.notification,
    required this.onTap,
  });

  String _timeAgo(DateTime dateTime) {
    final diff = DateTime.now().difference(dateTime);
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    if (diff.inDays < 7) return '${diff.inDays}d ago';
    return '${dateTime.day}/${dateTime.month}/${dateTime.year}';
  }

  IconData _icon(NotificationType type) {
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

  Color _color(NotificationType type, BuildContext context) {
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
    final color = _color(notification.type, context);
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: notification.isRead
              ? context.surfaceContainerLow
              : context.primaryContainer.withValues(alpha:0.3),
          borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.all(AppSpacing.sm),
              decoration: BoxDecoration(
                color: color.withValues(alpha:0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(_icon(notification.type), color: color, size: 20),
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
                        _timeAgo(notification.dateTime),
                        style: context.bodySmall
                            ?.copyWith(color: context.onSurfaceVariant),
                      ),
                    ],
                  ),
                  AppSpacing.gapXS,
                  Text(
                    notification.body,
                    style: context.bodyMedium
                        ?.copyWith(color: context.onSurfaceVariant),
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
