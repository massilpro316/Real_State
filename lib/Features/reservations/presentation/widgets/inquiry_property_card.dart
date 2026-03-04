import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Features/properties/model/property_model.dart';

class InquiryPropertyCard extends StatelessWidget {
  final Property property;

  const InquiryPropertyCard({super.key, required this.property});

  String _formatPrice(double price) {
    if (price >= 1000000000) {
      return '${(price / 1000000000).toStringAsFixed(1)}B CFA';
    } else if (price >= 1000000) {
      return '${(price / 1000000).toStringAsFixed(0)}M CFA';
    }
    return '${price.toStringAsFixed(0)} CFA';
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: context.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMD.r),
      ),
      child: Row(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppSpacing.radiusSM.r),
            child: Image.network(
              property.images.first,
              width: 80.w,
              height: 80.h,
              fit: BoxFit.cover,
              errorBuilder: (_, _, _) => Container(
                width: 80.w,
                height: 80.h,
                color: context.surfaceContainerHighest,
                child: const Icon(Icons.image),
              ),
            ),
          ),
          AppSpacing.hGapMD,
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  property.title,
                  style: context.titleSmall,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                AppSpacing.gapXS,
                Text(
                  _formatPrice(property.price.toDouble()),
                  style: context.titleMedium?.copyWith(
                    color: context.primary,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                AppSpacing.gapXS,
                Row(
                  children: [
                    Icon(
                      Icons.location_on,
                      size: 14,
                      color: context.onSurfaceVariant,
                    ),
                    AppSpacing.hGapXS,
                    Expanded(
                      child: Text(
                        property.country,
                        style: context.bodySmall?.copyWith(
                          color: context.onSurfaceVariant,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
