import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Features/properties/model/property_model.dart';

class FavoriteCard extends StatelessWidget {
  final Property property;
  final VoidCallback onRemove;
  final VoidCallback onTap;
  final VoidCallback onReserve;

  const FavoriteCard({
    super.key,
    required this.property,
    required this.onRemove,
    required this.onTap,
    required this.onReserve,
  });

  String _formatPrice(num price) {
    if (price >= 1000000) {
      return '${(price / 1000000).toStringAsFixed(0)}M';
    }
    return '${price.toInt()}';
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: context.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Image + remove button ──────────────────────
            Expanded(
              child: Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(AppSpacing.radiusMD),
                    ),
                    child: Image.network(
                      property.images.first,
                      width: double.infinity,
                      height: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => Container(
                        color: context.surfaceContainerHighest,
                        child: Icon(
                          Icons.image_not_supported_rounded,
                          color: context.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                  // Type badge
                  Positioned(
                    top: AppSpacing.sm,
                    left: AppSpacing.sm,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: AppSpacing.xs,
                      ),
                      decoration: BoxDecoration(
                        color: context.primaryContainer,
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusSM,
                        ),
                      ),
                      child: Text(
                        property.propertyType,
                        style: context.labelSmall?.copyWith(
                          color: context.onPrimaryContainer,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  // Remove (X) button
                  Positioned(
                    top: AppSpacing.sm,
                    right: AppSpacing.sm,
                    child: GestureDetector(
                      onTap: onRemove,
                      child: Container(
                        width: 30.w,
                        height: 30.h,
                        decoration: BoxDecoration(
                          color: context.errorContainer,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.close_rounded,
                          size: 16,
                          color: context.onErrorContainer,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ── Details ────────────────────────────────────
            Padding(
              padding: EdgeInsets.all(AppSpacing.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${_formatPrice(property.price)} CFA',
                    style: context.titleSmall?.copyWith(
                      color: context.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    property.title,
                    style: context.bodySmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 2),
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 11,
                        color: context.onSurfaceVariant,
                      ),
                      const SizedBox(width: 2),
                      Expanded(
                        child: Text(
                          property.city,
                          style: context.labelSmall?.copyWith(
                            color: context.onSurfaceVariant,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  AppSpacing.gapSM,
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: onReserve,
                      style: FilledButton.styleFrom(
                        padding: EdgeInsets.symmetric(vertical: AppSpacing.xs),
                        minimumSize: Size(0, 32.h),
                        textStyle: context.labelMedium,
                      ),
                      child: const Text('Reserve'),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
