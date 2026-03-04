import 'package:chamsou/Features/properties/model/property_model.dart';
import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';

class SearchFiltersPanel extends StatelessWidget {
  final double minPrice;
  final double maxPrice;
  final List<String> selectedPropertyTypes;
  final int? selectedBedrooms;
  final int? selectedBathrooms;
  final List<String> selectedAmenities;
  final ValueChanged<RangeValues> onPriceChanged;
  final ValueChanged<String> onPropertyTypeToggled;
  final ValueChanged<int?> onBedroomsChanged;
  final ValueChanged<int?> onBathroomsChanged;
  final ValueChanged<String> onAmenityToggled;
  final VoidCallback onApply;
  final VoidCallback onReset;

  const SearchFiltersPanel({
    super.key,
    required this.minPrice,
    required this.maxPrice,
    required this.selectedPropertyTypes,
    required this.selectedBedrooms,
    required this.selectedBathrooms,
    required this.selectedAmenities,
    required this.onPriceChanged,
    required this.onPropertyTypeToggled,
    required this.onBedroomsChanged,
    required this.onBathroomsChanged,
    required this.onAmenityToggled,
    required this.onApply,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.all(AppSpacing.screenMargin),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Filters', style: context.titleLarge),
              TextButton(onPressed: onReset, child: const Text('Reset')),
            ],
          ),
          AppSpacing.gapLG,

          Text('Price Range', style: context.titleMedium),
          AppSpacing.gapSM,
          RangeSlider(
            values: RangeValues(minPrice, maxPrice),
            min: 0,
            max: 500000000,
            divisions: 50,
            labels: RangeLabels(
              '${(minPrice / 1000000).toInt()}M',
              '${(maxPrice / 1000000).toInt()}M',
            ),
            onChanged: onPriceChanged,
          ),

          AppSpacing.gapLG,
          Text('Property Type', style: context.titleMedium),
          AppSpacing.gapSM,
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: propertyTypes
                .map(
                  (type) => FilterChip(
                    label: Text(type),
                    selected: selectedPropertyTypes.contains(type),
                    onSelected: (_) => onPropertyTypeToggled(type),
                  ),
                )
                .toList(),
          ),

          AppSpacing.gapLG,
          Text('Bedrooms', style: context.titleMedium),
          AppSpacing.gapSM,
          Wrap(
            spacing: AppSpacing.sm,
            children: [0, 1, 2, 3, 4, 5]
                .map(
                  (count) => ChoiceChip(
                    label: Text(count == 0 ? 'Studio' : '$count+'),
                    selected: selectedBedrooms == count,
                    onSelected: (selected) =>
                        onBedroomsChanged(selected ? count : null),
                  ),
                )
                .toList(),
          ),

          AppSpacing.gapLG,
          Text('Bathrooms', style: context.titleMedium),
          AppSpacing.gapSM,
          Wrap(
            spacing: AppSpacing.sm,
            children: [1, 2, 3, 4]
                .map(
                  (count) => ChoiceChip(
                    label: Text('$count+'),
                    selected: selectedBathrooms == count,
                    onSelected: (selected) =>
                        onBathroomsChanged(selected ? count : null),
                  ),
                )
                .toList(),
          ),

          AppSpacing.gapLG,
          Text('Amenities', style: context.titleMedium),
          AppSpacing.gapSM,
          Wrap(
            spacing: AppSpacing.sm,
            runSpacing: AppSpacing.sm,
            children: amenitiesList
                .map(
                  (amenity) => FilterChip(
                    label: Text(amenity),
                    selected: selectedAmenities.contains(amenity),
                    onSelected: (_) => onAmenityToggled(amenity),
                  ),
                )
                .toList(),
          ),

          AppSpacing.gapXL,
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: onApply,
              child: const Text('Apply Filters'),
            ),
          ),
        ],
      ),
    );
  }
}
