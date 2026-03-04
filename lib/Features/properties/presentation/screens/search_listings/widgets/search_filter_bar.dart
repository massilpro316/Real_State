import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'property_filter_chip.dart';

class SearchFilterBar extends StatelessWidget {
  final String sortBy;
  final bool showFilters;
  final VoidCallback onToggleFilters;
  final VoidCallback onShowSortOptions;

  const SearchFilterBar({
    super.key,
    required this.sortBy,
    required this.showFilters,
    required this.onToggleFilters,
    required this.onShowSortOptions,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenMargin),
      child: Row(
        children: [
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  PropertyFilterChip(
                    label: 'Filters',
                    icon: Icons.tune,
                    isActive: showFilters,
                    onTap: onToggleFilters,
                  ),
                  AppSpacing.hGapSM,
                  PropertyFilterChip(
                    label: sortBy,
                    icon: Icons.sort,
                    onTap: onShowSortOptions,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
