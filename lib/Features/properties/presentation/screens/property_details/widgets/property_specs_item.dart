import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';

class PropertySpecsItem extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const PropertySpecsItem({
    super.key,
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: context.primary, size: 24),
        AppSpacing.gapXS,
        Text(
          value,
          style: context.titleMedium?.copyWith(fontWeight: FontWeight.bold),
        ),
        Text(
          label,
          style: context.bodySmall?.copyWith(color: context.onSurfaceVariant),
        ),
      ],
    );
  }
}
