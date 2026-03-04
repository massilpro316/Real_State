import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Features/properties/model/property_model.dart';

class PropertyCard extends StatelessWidget {
  final Property property;
  final VoidCallback? onTap;
  final VoidCallback? onFavorite;
  final bool isGridView;
  final bool isFavorite;

  const PropertyCard({
    super.key,
    required this.property,
    this.onTap,
    this.onFavorite,
    this.isGridView = false,
    this.isFavorite = false,
  });

  String _formatPrice(num price) {
    if (price >= 1000000000) {
      return '${(price / 1000000000).toStringAsFixed(1)}B CFA';
    } else if (price >= 1000000) {
      return '${(price / 1000000).toStringAsFixed(0)}M CFA';
    }
    return '${price.toInt()} CFA';
  }

  @override
  Widget build(BuildContext context) {
    if (isGridView) {
      return _buildGridCard(context);
    }
    return _buildListCard(context);
  }

  Widget _buildGridCard(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: context.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMD.r),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(AppSpacing.radiusMD.r),
              ),
              child: Stack(
                children: [
                  AspectRatio(
                    aspectRatio: 16 / 10,
                    child: Image.network(
                      property.images.first,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: context.surfaceContainerHighest,
                        child: const Icon(Icons.image_not_supported),
                      ),
                    ),
                  ),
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
                          AppSpacing.radiusSM.r,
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
                  Positioned(
                    top: AppSpacing.sm,
                    right: AppSpacing.sm,
                    child: GestureDetector(
                      onTap: onFavorite,
                      child: Container(
                        padding: EdgeInsets.all(AppSpacing.sm),
                        decoration: BoxDecoration(
                          color: context.surface.withOpacity(0.9),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          isFavorite
                              ? Icons.favorite
                              : Icons.favorite_border,
                          size: 20,
                          color: isFavorite
                              ? context.error
                              : context.onSurfaceVariant,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(AppSpacing.md12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (property.previousPrice != null)
                    Text(
                      _formatPrice(property.previousPrice!),
                      style: context.bodySmall?.copyWith(
                        color: context.onSurfaceVariant,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  Text(
                    _formatPrice(property.price),
                    style: context.titleMedium?.copyWith(
                      color: context.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  AppSpacing.gapXS,
                  Text(
                    property.title,
                    style: context.titleSmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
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
                          property.city,
                          style: context.bodySmall?.copyWith(
                            color: context.onSurfaceVariant,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  AppSpacing.gapSM,
                  Row(
                    children: [
                      _buildSpec(Icons.bed, '${property.bedrooms}'),
                      AppSpacing.hGapSM,
                      _buildSpec(Icons.bathtub, '${property.bathrooms}'),
                      AppSpacing.hGapSM,
                      _buildSpec(
                        Icons.square_foot,
                        '${property.area.toInt()}m²',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListCard(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 140.h,
        decoration: BoxDecoration(
          color: context.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppSpacing.radiusMD.r),
        ),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.horizontal(
                left: Radius.circular(AppSpacing.radiusMD.r),
              ),
              child: Stack(
                children: [
                  SizedBox(
                    width: 120.w,
                    height: 140.h,
                    child: Image.network(
                      property.images.first,
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: context.surfaceContainerHighest,
                        child: const Icon(Icons.image_not_supported),
                      ),
                    ),
                  ),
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
                          AppSpacing.radiusSM.r,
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
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.all(AppSpacing.md12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    if (property.previousPrice != null)
                      Text(
                        _formatPrice(property.previousPrice!),
                        style: context.bodySmall?.copyWith(
                          color: context.onSurfaceVariant,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                    Text(
                      _formatPrice(property.price),
                      style: context.titleMedium?.copyWith(
                        color: context.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    AppSpacing.gapXS,
                    Text(
                      property.title,
                      style: context.titleSmall,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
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
                            property.city,
                            style: context.bodySmall?.copyWith(
                              color: context.onSurfaceVariant,
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    AppSpacing.gapSM,
                    Row(
                      children: [
                        _buildSpec(Icons.bed, '${property.bedrooms}'),
                        AppSpacing.hGapSM,
                        _buildSpec(Icons.bathtub, '${property.bathrooms}'),
                        AppSpacing.hGapSM,
                        _buildSpec(
                          Icons.square_foot,
                          '${property.area.toInt()}m²',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(AppSpacing.sm),
              child: GestureDetector(
                onTap: onFavorite,
                child: Container(
                  padding: EdgeInsets.all(AppSpacing.sm),
                  decoration: BoxDecoration(
                    color: context.surfaceContainerHigh,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isFavorite
                        ? Icons.favorite
                        : Icons.favorite_border,
                    size: 20,
                    color: isFavorite
                        ? context.error
                        : context.onSurfaceVariant,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpec(IconData icon, String value) {
    return Builder(
      builder: (context) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: context.onSurfaceVariant),
          AppSpacing.hGapXS,
          Text(
            value,
            style: context.bodySmall?.copyWith(color: context.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
