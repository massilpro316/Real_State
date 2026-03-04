import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';

class PropertyLocationSection extends StatelessWidget {
  final String city;
  final String address;

  const PropertyLocationSection({
    super.key,
    required this.city,
    required this.address,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Location', style: context.titleMedium),
        AppSpacing.gapSM,
        Container(
          padding: EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            color: context.surfaceContainerHigh,
            borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
            border: Border.all(color: context.outlineVariant),
          ),
          child: Row(
            children: [
              Icon(Icons.location_on_rounded, color: context.primary, size: 28),
              AppSpacing.hGapMD,
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(city, style: context.titleSmall),
                    Text(
                      address,
                      style: context.bodySmall?.copyWith(
                        color: context.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
