import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';

class PropertyFilterChip extends StatelessWidget {
  final String label;
  final IconData? icon;
  final bool isActive;
  final VoidCallback? onTap;

  const PropertyFilterChip({
    super.key,
    required this.label,
    this.icon,
    this.isActive = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: AppSpacing.md12,
          vertical: AppSpacing.sm,
        ),
        decoration: BoxDecoration(
          color: isActive
              ? context.primaryContainer
              : context.surfaceContainerHigh,
          borderRadius: BorderRadius.circular(AppSpacing.radiusFull.r),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (icon != null) ...[
              Icon(
                icon,
                size: 18,
                color: isActive
                    ? context.onPrimaryContainer
                    : context.onSurfaceVariant,
              ),
              AppSpacing.hGapXS,
            ],
            Text(
              label,
              style: context.labelMedium?.copyWith(
                color: isActive
                    ? context.onPrimaryContainer
                    : context.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
