import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Features/reservations/model/reservation_model.dart';

class ReservationStatusBadge extends StatelessWidget {
  final ReservationStatus status;

  const ReservationStatusBadge({super.key, required this.status});

  ({Color bg, Color fg, String label, IconData icon}) _statusStyle(
    BuildContext context,
  ) {
    return switch (status) {
      ReservationStatus.pending => (
        bg: context.tertiaryContainer,
        fg: context.onTertiaryContainer,
        label: 'Pending',
        icon: Icons.hourglass_empty_rounded,
      ),
      ReservationStatus.confirmed => (
        bg: context.primaryContainer,
        fg: context.onPrimaryContainer,
        label: 'Confirmed',
        icon: Icons.check_circle_outline_rounded,
      ),
      ReservationStatus.completed => (
        bg: context.secondaryContainer,
        fg: context.onSecondaryContainer,
        label: 'Completed',
        icon: Icons.task_alt_rounded,
      ),
      ReservationStatus.cancelled => (
        bg: context.errorContainer,
        fg: context.onErrorContainer,
        label: 'Cancelled',
        icon: Icons.cancel_outlined,
      ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final style = _statusStyle(context);

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: style.bg,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(style.icon, size: 15, color: style.fg),
          SizedBox(width: AppSpacing.xs),
          Text(
            style.label,
            style: context.labelMedium?.copyWith(
              color: style.fg,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}
