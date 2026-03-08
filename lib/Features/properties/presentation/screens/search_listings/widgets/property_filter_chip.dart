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
    return FilterChip(
      label: Text(label),
      selected: isActive,
      onSelected: onTap != null ? (_) => onTap!() : null,
      avatar: icon != null ? Icon(icon, size: 18) : null,
      showCheckmark: false,
      labelStyle: context.labelMedium,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull.r),
      ),
      side: BorderSide.none,
      backgroundColor: context.surfaceContainerHigh,
      selectedColor: context.primaryContainer,
    );
  }
}
