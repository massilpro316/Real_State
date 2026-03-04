import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';

class AgencyStatCard extends StatelessWidget {
  const AgencyStatCard({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
    required this.containerColor,
    required this.onContainerColor,
  });

  final String label;
  final String value;
  final IconData icon;
  final Color containerColor;
  final Color onContainerColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: containerColor,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLG),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: onContainerColor),
          AppSpacing.gapSM,
          Text(
            value,
            style: context.titleLarge?.copyWith(color: onContainerColor),
          ),
          AppSpacing.gapXS,
          Text(
            label,
            style: context.bodySmall?.copyWith(
              color: onContainerColor.withValues(alpha: 0.75),
            ),
          ),
        ],
      ),
    );
  }
}
