import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'property_specs_item.dart';

class PropertySpecsSection extends StatelessWidget {
  final int bedrooms;
  final int bathrooms;
  final double area;

  const PropertySpecsSection({
    super.key,
    required this.bedrooms,
    required this.bathrooms,
    required this.area,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: context.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          PropertySpecsItem(
            icon: Icons.bed_rounded,
            value: '$bedrooms',
            label: 'Beds',
          ),
          _buildDivider(context),
          PropertySpecsItem(
            icon: Icons.bathtub_rounded,
            value: '$bathrooms',
            label: 'Baths',
          ),
          _buildDivider(context),
          PropertySpecsItem(
            icon: Icons.square_foot_rounded,
            value: '${area.toInt()}',
            label: 'Area m²',
          ),
        ],
      ),
    );
  }

  Widget _buildDivider(BuildContext context) {
    return Container(height: 40.h, width: 1, color: context.outlineVariant);
  }
}
