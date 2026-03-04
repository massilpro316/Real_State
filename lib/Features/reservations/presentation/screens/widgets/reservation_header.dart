import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Features/reservations/model/reservation_model.dart';
import 'reservation_status_badge.dart';

class ReservationHeader extends StatelessWidget {
  final String propertyImage;
  final ReservationStatus status;

  const ReservationHeader({
    super.key,
    required this.propertyImage,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        // ── Property image ──────────────────────────
        Image.network(
          propertyImage,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => Container(
            color: context.surfaceContainerHighest,
            child: Icon(
              Icons.image_not_supported_rounded,
              size: 48,
              color: context.onSurfaceVariant,
            ),
          ),
        ),

        // ── Gradient overlay ────────────────────────
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                context.shadow.withValues(alpha: 0.5),
                Colors.transparent,
                context.shadow.withValues(alpha: 0.4),
              ],
              stops: const [0.0, 0.4, 1.0],
            ),
          ),
        ),

        // ── Status badge ────────────────────────────
        Positioned(
          bottom: AppSpacing.md,
          right: AppSpacing.screenMargin,
          child: ReservationStatusBadge(status: status),
        ),
      ],
    );
  }
}
