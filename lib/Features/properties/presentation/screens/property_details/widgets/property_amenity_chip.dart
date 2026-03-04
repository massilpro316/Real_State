import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';

class PropertyAmenityChip extends StatelessWidget {
  final String amenity;

  const PropertyAmenityChip({super.key, required this.amenity});

  IconData _getAmenityIcon(String amenity) {
    return switch (amenity.toLowerCase()) {
      'air conditioning' => Icons.ac_unit_rounded,
      'heating' => Icons.whatshot_rounded,
      'swimming pool' => Icons.pool_rounded,
      'gym' => Icons.fitness_center_rounded,
      'parking' => Icons.local_parking_rounded,
      'garden' => Icons.yard_rounded,
      'balcony' => Icons.balcony_rounded,
      'elevator' => Icons.elevator_rounded,
      'security' => Icons.security_rounded,
      'furnished' => Icons.chair_rounded,
      'pet friendly' => Icons.pets_rounded,
      'wifi' => Icons.wifi_rounded,
      'tv' => Icons.tv_rounded,
      'washer' => Icons.local_laundry_service_rounded,
      'dishwasher' => Icons.countertops_rounded,
      _ => Icons.check_circle_outline_rounded,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.md12,
        vertical: AppSpacing.sm,
      ),
      decoration: BoxDecoration(
        color: context.surfaceContainerHigh,
        borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            _getAmenityIcon(amenity),
            size: 16,
            color: context.primary,
          ),
          AppSpacing.hGapXS,
          Text(amenity, style: context.bodySmall),
        ],
      ),
    );
  }
}
