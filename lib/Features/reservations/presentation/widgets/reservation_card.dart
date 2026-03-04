import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_formatting.dart';
import 'package:chamsou/Features/reservations/model/reservation_model.dart';

class ReservationCard extends StatelessWidget {
  final ReservationWithDetails reservation;
  final VoidCallback? onTap;

  const ReservationCard({super.key, required this.reservation, this.onTap});

  ({Color bg, Color fg, String label}) _statusStyle(BuildContext context) {
    return switch (reservation.reservation.status) {
      ReservationStatus.pending => (
        bg: context.tertiaryContainer,
        fg: context.onTertiaryContainer,
        label: 'Pending',
      ),
      ReservationStatus.confirmed => (
        bg: context.primaryContainer,
        fg: context.onPrimaryContainer,
        label: 'Confirmed',
      ),
      ReservationStatus.completed => (
        bg: context.secondaryContainer,
        fg: context.onSecondaryContainer,
        label: 'Completed',
      ),
      ReservationStatus.cancelled => (
        bg: context.errorContainer,
        fg: context.onErrorContainer,
        label: 'Cancelled',
      ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final status = _statusStyle(context);

    return Material(
      color: context.surfaceContainerLow,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusLG),
      ),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Hero image + status badge ────────────────────
            Stack(
              children: [
                Image.network(
                  reservation.propertyImage,
                  height: 140,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => Container(
                    height: 140,
                    color: context.surfaceContainerHighest,
                    child: Icon(
                      Icons.image_not_supported_rounded,
                      color: context.onSurfaceVariant,
                    ),
                  ),
                ),
                Positioned(
                  top: AppSpacing.sm,
                  right: AppSpacing.sm,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSpacing.md12,
                      vertical: AppSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: status.bg,
                      borderRadius: BorderRadius.circular(
                        AppSpacing.radiusFull,
                      ),
                    ),
                    child: Text(
                      status.label,
                      style: context.labelMedium?.copyWith(
                        color: status.fg,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // ── Details ──────────────────────────────────────
            Padding(
              padding: EdgeInsets.all(AppSpacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          reservation.propertyTitle,
                          style: context.titleMedium,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      SizedBox(width: AppSpacing.sm),
                      Text(
                        context.formatPrice(reservation.propertyPrice),
                        style: context.titleSmall?.copyWith(
                          color: context.primary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  AppSpacing.gapXS,

                  Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 14,
                        color: context.onSurfaceVariant,
                      ),
                      SizedBox(width: AppSpacing.xs),
                      Expanded(
                        child: Text(
                          reservation.propertyCity,
                          style: context.bodySmall?.copyWith(
                            color: context.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),

                  AppSpacing.gapSM,
                  Divider(color: context.outlineVariant, height: 1),
                  AppSpacing.gapSM,

                  Row(
                    children: [
                      Icon(
                        Icons.calendar_today_outlined,
                        size: 15,
                        color: context.onSurfaceVariant,
                      ),
                      SizedBox(width: AppSpacing.xs),
                      Text(
                        context.formatDate(reservation.reservation.requestedDate),
                        style: context.bodySmall,
                      ),
                      SizedBox(width: AppSpacing.md),
                      Icon(
                        Icons.access_time_outlined,
                        size: 15,
                        color: context.onSurfaceVariant,
                      ),
                      SizedBox(width: AppSpacing.xs),
                      Text(
                        context.formatTime(reservation.reservation.requestedTime),
                        style: context.bodySmall,
                      ),
                      const Spacer(),
                      Icon(
                        Icons.chevron_right_rounded,
                        size: 20,
                        color: context.onSurfaceVariant,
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
}
