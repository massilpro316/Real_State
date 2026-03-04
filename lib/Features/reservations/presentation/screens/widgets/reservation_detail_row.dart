import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';

class ReservationDetailRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const ReservationDetailRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Container(
        width: 40.r,
        height: 40.r,
        decoration: BoxDecoration(
          color: context.primaryContainer.withValues(alpha: 0.5),
          borderRadius: BorderRadius.circular(AppSpacing.radiusSM),
        ),
        child: Icon(icon, size: 20, color: context.primary),
      ),
      title: Text(
        label,
        style: context.labelSmall?.copyWith(color: context.onSurfaceVariant),
      ),
      trailing: Text(
        value,
        style: context.bodyMedium?.copyWith(fontWeight: FontWeight.w600),
      ),
      visualDensity: VisualDensity.compact,
    );
  }
}
