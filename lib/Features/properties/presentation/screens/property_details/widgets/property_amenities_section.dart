import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'property_amenity_chip.dart';

class PropertyAmenitiesSection extends StatelessWidget {
  final List<String> amenities;

  const PropertyAmenitiesSection({super.key, required this.amenities});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Amenities', style: context.titleMedium),
        AppSpacing.gapMD,
        Wrap(
          spacing: AppSpacing.sm,
          runSpacing: AppSpacing.sm,
          children: amenities
              .map((amenity) => PropertyAmenityChip(amenity: amenity))
              .toList(),
        ),
      ],
    );
  }
}
