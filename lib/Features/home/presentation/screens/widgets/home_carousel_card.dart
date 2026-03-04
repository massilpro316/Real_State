import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Features/properties/model/property_model.dart';

class HomeCarouselCard extends StatelessWidget {
  final Property property;
  final VoidCallback? onTap;

  const HomeCarouselCard({super.key, required this.property, this.onTap});

  String _formatPrice(num price) {
    return price >= 1000000
        ? '${(price / 1000000).toStringAsFixed(0)}M CFA'
        : '${price.toInt()} CFA';
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 280,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppSpacing.radiusXL),
          image: DecorationImage(
            image: NetworkImage(property.images.first),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.black.withValues(alpha: 0.35),
              BlendMode.darken,
            ),
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              bottom: AppSpacing.md,
              left: AppSpacing.md,
              right: AppSpacing.md,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSpacing.sm,
                      vertical: AppSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white24,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusSM),
                    ),
                    child: Text(
                      property.propertyType,
                      style: context.labelSmall?.copyWith(
                        color: context.onPrimary,
                      ),
                    ),
                  ),
                  AppSpacing.gapXS,
                  Text(
                    property.title,
                    style: context.titleLarge?.copyWith(
                      color: context.onPrimary,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  AppSpacing.gapXS,
                  Text(
                    _formatPrice(property.price),
                    style: context.bodyMedium?.copyWith(
                      color: context.onPrimary.withValues(alpha: 0.85),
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
