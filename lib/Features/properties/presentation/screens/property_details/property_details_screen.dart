import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Features/properties/model/property_model.dart';
import 'package:chamsou/Features/favorites/viewmodel/favorites_vm.dart';
import 'package:chamsou/Features/reservations/presentation/screens/inquiry_screen.dart';

// Extracted widgets
import 'widgets/property_image_gallery.dart';
import 'widgets/property_thumbnail_strip.dart';
import 'widgets/property_price_section.dart';
import 'widgets/property_specs_section.dart';
import 'widgets/property_amenities_section.dart';
import 'widgets/property_location_section.dart';

class PropertyDetailsScreen extends ConsumerStatefulWidget {
  final Property property;

  const PropertyDetailsScreen({super.key, required this.property});

  @override
  ConsumerState<PropertyDetailsScreen> createState() =>
      _PropertyDetailsScreenState();
}

class _PropertyDetailsScreenState
    extends ConsumerState<PropertyDetailsScreen> {
  int _currentImageIndex = 0;
  late PageController _pageController;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _shareProperty() {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Share link copied!')));
  }

  String _priceSuffix(Property p) {
    if (p.transactionType == TransactionType.rent) {
      return p.pricePeriod == PricePeriod.yearly ? ' / an' : ' / mois';
    }
    return '';
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.property;
    final favIds = ref.watch(favoritesProvider).value ?? {};
    final isFavorite = favIds.contains(p.id);
    return Scaffold(
      backgroundColor: context.surface,
      body: CustomScrollView(
        slivers: [
          PropertyImageGallery(
            images: p.images,
            isFavorite: isFavorite,
            onToggleFavorite: () =>
                ref.read(favoritesProvider.notifier).toggle(p.id),
            onShare: _shareProperty,
            pageController: _pageController,
            currentIndex: _currentImageIndex,
            onPageChanged: (index) =>
                setState(() => _currentImageIndex = index),
          ),
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (p.images.length > 1) ...[
                  AppSpacing.gapSM,
                  PropertyThumbnailStrip(
                    images: p.images,
                    currentIndex: _currentImageIndex,
                    onTap: (index) {
                      _pageController.animateToPage(
                        index,
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeInOut,
                      );
                    },
                  ),
                ],
                Padding(
                  padding: EdgeInsets.all(AppSpacing.screenMargin),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      PropertyPriceSection(
                        price: p.price,
                        previousPrice: p.previousPrice,
                        priceSuffix: _priceSuffix(p),
                      ),
                      AppSpacing.gapMD,
                      _buildTitleSection(p),
                      AppSpacing.gapSM,
                      _buildAddressSection(p),
                      AppSpacing.gapLG,
                      PropertySpecsSection(
                        bedrooms: p.bedrooms,
                        bathrooms: p.bathrooms,
                        area: p.area,
                      ),
                      AppSpacing.gapLG,
                      _buildDescriptionSection(p),
                      AppSpacing.gapLG,
                      PropertyAmenitiesSection(amenities: p.amenities),
                      AppSpacing.gapLG,
                      PropertyLocationSection(
                        city: p.city,
                        address: p.fullAddress ?? p.city,
                      ),

                      AppSpacing.gapXXL,
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomBar(),
    );
  }

  Widget _buildTitleSection(Property p) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(p.title, style: context.headlineSmall),
        AppSpacing.gapXS,
        Container(
          padding: EdgeInsets.symmetric(
            horizontal: AppSpacing.sm,
            vertical: AppSpacing.xs,
          ),
          decoration: BoxDecoration(
            color: context.primaryContainer,
            borderRadius: BorderRadius.circular(AppSpacing.radiusSM),
          ),
          child: Text(
            p.propertyType,
            style: context.labelMedium?.copyWith(
              color: context.onPrimaryContainer,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAddressSection(Property p) {
    return Row(
      children: [
        Icon(
          Icons.location_on_rounded,
          color: context.onSurfaceVariant,
          size: 20,
        ),
        AppSpacing.hGapXS,
        Expanded(
          child: Text(
            p.fullAddress ?? '${p.city}, ${p.country}',
            style: context.bodyMedium?.copyWith(
              color: context.onSurfaceVariant,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDescriptionSection(Property p) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Description', style: context.titleMedium),
        AppSpacing.gapSM,
        Text(
          p.description ?? 'No description available.',
          style: context.bodyMedium?.copyWith(color: context.onSurfaceVariant),
        ),
      ],
    );
  }

  Widget _buildBottomBar() {
    return Container(
      padding: EdgeInsets.all(AppSpacing.screenMargin),
      decoration: BoxDecoration(
        color: context.surface,
        border: Border(top: BorderSide(color: context.outlineVariant)),
      ),
      child: SafeArea(
        child: FilledButton.icon(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => InquiryScreen(property: widget.property),
              ),
            );
          },
          icon: const Icon(Icons.calendar_today_rounded),
          label: const Text('Make Reservation'),
        ),
      ),
    );
  }
}
