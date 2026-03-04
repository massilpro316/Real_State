import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Features/properties/model/property_model.dart';
import 'package:chamsou/Features/properties/presentation/screens/property_details/property_details_screen.dart';
import 'package:chamsou/Features/favorites/viewmodel/favorites_vm.dart';
import 'feature_chip.dart';

class HomePropertyCard extends ConsumerWidget {
  const HomePropertyCard({super.key, required this.property});

  final Property property;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favIds = ref.watch(favoritesProvider).value ?? {};
    final isFavorite = favIds.contains(property.id);

    final price = property.price >= 1000000
        ? '${(property.price / 1000000).toStringAsFixed(0)}M CFA'
        : '${property.price} CFA';

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => PropertyDetailsScreen(property: property),
          ),
        );
      },
      child: Card(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.vertical(
                    top: Radius.circular(AppSpacing.radiusLG),
                  ),
                  child: Image.network(
                    property.images.first,
                    height: 180,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (_, _, _) => Container(
                      height: 180,
                      color: context.surfaceContainerHighest,
                      child: const Icon(Icons.image_not_supported_rounded),
                    ),
                  ),
                ),
                Positioned(
                  top: AppSpacing.sm,
                  right: AppSpacing.sm,
                  child: GestureDetector(
                    onTap: () {
                      ref.read(favoritesProvider.notifier).toggle(property.id);
                    },
                    child: Container(
                      height: AppSpacing.touchTarget,
                      width: AppSpacing.touchTarget,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isFavorite
                            ? Icons.favorite_rounded
                            : Icons.favorite_border_rounded,
                        size: 20,
                        color: isFavorite
                            ? context.error
                            : context.onSurfaceVariant,
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: AppSpacing.sm,
                  left: AppSpacing.sm,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: AppSpacing.md12,
                      vertical: AppSpacing.xs,
                    ),
                    decoration: BoxDecoration(
                      color: context.primary,
                      borderRadius: BorderRadius.circular(AppSpacing.radiusSM),
                    ),
                    child: Text(
                      price,
                      style: context.labelLarge?.copyWith(
                        color: context.onPrimary,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: AppSpacing.cardInsets,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(property.title, style: context.titleMedium),
                  AppSpacing.gapXS,
                  Row(
                    children: [
                      Icon(
                        Icons.location_on_outlined,
                        size: 14,
                        color: context.onSurfaceVariant,
                      ),
                      SizedBox(width: AppSpacing.xs),
                      Text(
                        property.city,
                        style: context.bodySmall?.copyWith(
                          color: context.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  AppSpacing.gap12,
                  Row(
                    children: [
                      FeatureChip(
                        icon: Icons.bed_outlined,
                        label: '${property.bedrooms} Beds',
                      ),
                      SizedBox(width: AppSpacing.md),
                      FeatureChip(
                        icon: Icons.bathtub_outlined,
                        label: '${property.bathrooms} Baths',
                      ),
                      SizedBox(width: AppSpacing.md),
                      FeatureChip(
                        icon: Icons.square_foot_outlined,
                        label: '${property.area.toInt()} m²',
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
}
