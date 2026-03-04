import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Features/reservations/model/reservation_model.dart';

class OrderStatusBadge extends StatelessWidget {
  const OrderStatusBadge({super.key, required this.status, this.large = false});

  final ReservationStatus status;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final (label, bg, fg) = switch (status) {
      ReservationStatus.pending =>
        ('Pending', Colors.orange.shade100, Colors.orange.shade900),
      ReservationStatus.confirmed =>
        ('Confirmed', Colors.blue.shade100, Colors.blue.shade900),
      ReservationStatus.completed =>
        ('Completed', Colors.green.shade100, Colors.green.shade900),
      ReservationStatus.cancelled =>
        ('Cancelled', Colors.red.shade100, Colors.red.shade900),
    };

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: large ? AppSpacing.lg : AppSpacing.sm,
        vertical: large ? AppSpacing.sm : AppSpacing.xs,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
      ),
      child: Text(
        label,
        style: (large ? context.labelLarge : context.labelSmall)
            ?.copyWith(color: fg),
      ),
    );
  }
}
