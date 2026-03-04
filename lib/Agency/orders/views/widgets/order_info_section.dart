import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';

class OrderInfoSection extends StatelessWidget {
  const OrderInfoSection({
    super.key,
    required this.title,
    required this.children,
  });

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: context.titleSmall?.copyWith(color: context.onSurfaceVariant),
        ),
        AppSpacing.gapSM,
        Container(
          decoration: BoxDecoration(
            color: context.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
          ),
          child: Column(children: children),
        ),
      ],
    );
  }
}

class OrderInfoRow extends StatelessWidget {
  const OrderInfoRow({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    this.valueColor,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.md,
        vertical: AppSpacing.md12,
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: context.onSurfaceVariant),
          SizedBox(width: AppSpacing.md),
          Text(
            label,
            style: context.bodyMedium?.copyWith(color: context.onSurfaceVariant),
          ),
          const Spacer(),
          Text(
            value,
            style: context.bodyMedium?.copyWith(
              color: valueColor ?? context.onSurface,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
