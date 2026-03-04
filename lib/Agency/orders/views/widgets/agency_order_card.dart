import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Features/reservations/model/reservation_model.dart';

class AgencyOrderCard extends StatelessWidget {
  const AgencyOrderCard({
    super.key,
    required this.detail,
    required this.onTap,
  });

  final ReservationWithDetails detail;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final statusStyle = _statusStyle(context, detail.reservation.status);
    final price = detail.propertyPrice >= 1000000
        ? '${(detail.propertyPrice / 1000000).toStringAsFixed(0)}M CFA'
        : '${detail.propertyPrice} CFA';

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: context.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLG),
        ),
        child: Row(
          children: [
            // Property thumbnail
            ClipRRect(
              borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
              child: Image.network(
                detail.propertyImage,
                width: 72,
                height: 72,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Container(
                  width: 72,
                  height: 72,
                  color: context.surfaceContainerHighest,
                  child: Icon(Icons.home_outlined, color: context.onSurfaceVariant),
                ),
              ),
            ),
            SizedBox(width: AppSpacing.md),
            // Details
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          detail.propertyTitle,
                          style: context.titleSmall,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SizedBox(width: AppSpacing.xs),
                      _StatusChip(label: statusStyle.$1, color: statusStyle.$2),
                    ],
                  ),
                  AppSpacing.gapXS,
                  Row(
                    children: [
                      Icon(Icons.person_outline_rounded,
                          size: 14, color: context.onSurfaceVariant),
                      SizedBox(width: AppSpacing.xs),
                      Text(
                        detail.clientName,
                        style: context.bodyMedium
                            ?.copyWith(color: context.onSurfaceVariant),
                      ),
                    ],
                  ),
                  AppSpacing.gapXS,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          Icon(Icons.calendar_today_outlined,
                              size: 13, color: context.onSurfaceVariant),
                          SizedBox(width: AppSpacing.xs),
                          Text(
                            _formatDate(detail.reservation.requestedDate),
                            style: context.bodySmall
                                ?.copyWith(color: context.onSurfaceVariant),
                          ),
                        ],
                      ),
                      Text(
                        price,
                        style: context.labelLarge?.copyWith(color: context.primary),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${date.day} ${months[date.month - 1]} ${date.year}';
  }

  (String, Color) _statusStyle(BuildContext context, ReservationStatus status) {
    switch (status) {
      case ReservationStatus.pending:
        return ('Pending', Colors.orange.shade100);
      case ReservationStatus.confirmed:
        return ('Confirmed', Colors.blue.shade100);
      case ReservationStatus.completed:
        return ('Completed', Colors.green.shade100);
      case ReservationStatus.cancelled:
        return ('Cancelled', Colors.red.shade100);
    }
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.label, required this.color});

  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
      ),
      child: Text(
        label,
        style: context.labelSmall?.copyWith(color: Colors.black87),
      ),
    );
  }
}
