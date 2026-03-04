import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';

class EmptyState extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 80,
            color: context.onSurfaceVariant,
          ),
          AppSpacing.gapMD,
          Text(
            title,
            style: context.titleLarge?.copyWith(
              color: context.onSurfaceVariant,
            ),
          ),
          AppSpacing.gapSM,
          Text(
            subtitle,
            style: context.bodyMedium?.copyWith(
              color: context.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
