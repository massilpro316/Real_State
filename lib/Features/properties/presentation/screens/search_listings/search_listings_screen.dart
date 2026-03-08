import 'package:chamsou/Shared/Components/property_card.dart';
import 'package:chamsou/Shared/Components/loading_component.dart';
import 'package:chamsou/Shared/Components/error_component.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Features/properties/model/property_model.dart';
import 'package:chamsou/Features/properties/presentation/screens/property_details/property_details_screen.dart';
import 'package:chamsou/Features/properties/viewmodel/properties_vm.dart';
import 'package:chamsou/Features/favorites/viewmodel/favorites_vm.dart';
import 'widgets/search_screen_header.dart';
import 'widgets/search_filter_bar.dart';
import 'widgets/search_filters_panel.dart';

class SearchListingsScreen extends ConsumerStatefulWidget {
  const SearchListingsScreen({super.key});

  @override
  ConsumerState<SearchListingsScreen> createState() =>
      _SearchListingsScreenState();
}

class _SearchListingsScreenState extends ConsumerState<SearchListingsScreen> {
  bool _isGridView = false;
  String _sortBy = 'Newest';
  bool _showFilters = false;

  final TextEditingController _searchController = TextEditingController();

  double _minPrice = 0;
  double _maxPrice = 500000000;
  List<String> _selectedPropertyTypes = [];
  int? _selectedBedrooms;
  int? _selectedBathrooms;
  List<String> _selectedAmenities = [];

  final List<String> _sortOptions = [
    'Newest',
    'Price: Low to High',
    'Price: High to Low',
    'Relevance',
  ];

  List<Property> _applyFilters(List<Property> source) {
    final query = _searchController.text.toLowerCase();

    var result = source.where((p) {
      if (p.price < _minPrice || p.price > _maxPrice) return false;
      if (_selectedPropertyTypes.isNotEmpty &&
          !_selectedPropertyTypes.contains(p.propertyType))
        return false;
      if (_selectedBedrooms != null && p.bedrooms < _selectedBedrooms!) {
        return false;
      }
      if (_selectedBathrooms != null && p.bathrooms < _selectedBathrooms!) {
        return false;
      }
      if (_selectedAmenities.isNotEmpty) {
        for (final a in _selectedAmenities) {
          if (!p.amenities.contains(a)) return false;
        }
      }
      if (query.isNotEmpty) {
        final match =
            p.title.toLowerCase().contains(query) ||
            p.city.toLowerCase().contains(query) ||
            p.propertyType.toLowerCase().contains(query);
        if (!match) return false;
      }
      return true;
    }).toList();

    switch (_sortBy) {
      case 'Price: Low to High':
        result.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 'Price: High to Low':
        result.sort((a, b) => b.price.compareTo(a.price));
        break;
      default:
        result.sort((a, b) => b.createdAt.compareTo(a.createdAt));
    }

    return result;
  }

  @override
  Widget build(BuildContext context) {
    final propertiesAsync = ref.watch(propertiesProvider);

    return Scaffold(
      backgroundColor: context.surface,
      body: SafeArea(
        child: Column(
          children: [
            SearchScreenHeader(
              isGridView: _isGridView,
              onToggleGridView: () =>
                  setState(() => _isGridView = !_isGridView),
            ),
            _buildSearchBar(),
            SizedBox(height: 12.h),
            SearchFilterBar(
              sortBy: _sortBy,
              showFilters: _showFilters,
              onToggleFilters: () =>
                  setState(() => _showFilters = !_showFilters),
              onShowSortOptions: _showSortOptions,
            ),
            SizedBox(height: 8.h),
            Expanded(
              child: _showFilters
                  ? SearchFiltersPanel(
                      minPrice: _minPrice,
                      maxPrice: _maxPrice,
                      selectedPropertyTypes: _selectedPropertyTypes,
                      selectedBedrooms: _selectedBedrooms,
                      selectedBathrooms: _selectedBathrooms,
                      selectedAmenities: _selectedAmenities,
                      onPriceChanged: (values) => setState(() {
                        _minPrice = values.start;
                        _maxPrice = values.end;
                      }),
                      onPropertyTypeToggled: (type) => setState(() {
                        _selectedPropertyTypes.contains(type)
                            ? _selectedPropertyTypes.remove(type)
                            : _selectedPropertyTypes.add(type);
                      }),
                      onBedroomsChanged: (val) =>
                          setState(() => _selectedBedrooms = val),
                      onBathroomsChanged: (val) =>
                          setState(() => _selectedBathrooms = val),
                      onAmenityToggled: (amenity) => setState(() {
                        _selectedAmenities.contains(amenity)
                            ? _selectedAmenities.remove(amenity)
                            : _selectedAmenities.add(amenity);
                      }),
                      onApply: () => setState(() => _showFilters = false),
                      onReset: () => setState(() {
                        _minPrice = 0;
                        _maxPrice = 500000000;
                        _selectedPropertyTypes = [];
                        _selectedBedrooms = null;
                        _selectedBathrooms = null;
                        _selectedAmenities = [];
                      }),
                    )
                  : propertiesAsync.when(
                      loading: () => const LoadingComponent(
                        message: 'Loading properties...',
                      ),
                      error: (error, _) => ErrorComponent(
                        error: error.toString(),
                        onRetry: () => ref.invalidate(propertiesProvider),
                      ),
                      data: (all) => _buildPropertyList(_applyFilters(all)),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.screenMargin,
        AppSpacing.sm,
        AppSpacing.screenMargin,
        0,
      ),
      child: SearchBar(
        controller: _searchController,
        hintText: 'Search location, property type...',
        elevation: const WidgetStatePropertyAll(0),
        backgroundColor: WidgetStatePropertyAll(cs.surfaceContainerHigh),
        leading: Icon(Icons.search_rounded, color: cs.onSurface),
        trailing: [
          if (_searchController.text.isNotEmpty)
            IconButton(
              icon: const Icon(Icons.close_rounded),
              tooltip: 'Clear',
              onPressed: () {
                _searchController.clear();
                setState(() {});
              },
            ),
        ],
        onChanged: (_) => setState(() {}),
        shape: const WidgetStatePropertyAll(StadiumBorder()),
        constraints: BoxConstraints(minHeight: 56.h, maxHeight: 56.h),
      ),
    );
  }

  void _showSortOptions() {
    showModalBottomSheet(
      context: context,
      builder: (context) => Container(
        padding: EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Sort By', style: context.titleLarge),
            AppSpacing.gapMD,
            ..._sortOptions.map(
              (option) => ListTile(
                title: Text(option),
                leading: Radio<String>(
                  value: option,
                  groupValue: _sortBy,
                  onChanged: (value) {
                    setState(() => _sortBy = value!);
                    Navigator.pop(context);
                  },
                ),
                onTap: () {
                  setState(() => _sortBy = option);
                  Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPropertyList(List<Property> properties) {
    if (properties.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.search_off, size: 64, color: context.onSurfaceVariant),
            AppSpacing.gapMD,
            Text(
              'No properties found',
              style: context.titleMedium?.copyWith(
                color: context.onSurfaceVariant,
              ),
            ),
            AppSpacing.gapSM,
            Text(
              'Try adjusting your filters',
              style: context.bodyMedium?.copyWith(
                color: context.onSurfaceVariant,
              ),
            ),
          ],
        ),
      );
    }

    final favIds = ref.watch(favoritesProvider).value ?? {};

    return ListView.separated(
      padding: EdgeInsets.all(AppSpacing.screenMargin),
      itemCount: properties.length,
      separatorBuilder: (_, _) => AppSpacing.gapMD,
      itemBuilder: (context, index) {
        final property = properties[index];
        return PropertyCard(
          property: property,
          isGridView: _isGridView,
          isFavorite: favIds.contains(property.id),
          onTap: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => PropertyDetailsScreen(property: property),
            ),
          ),
          onFavorite: () =>
              ref.read(favoritesProvider.notifier).toggle(property.id),
        );
      },
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }
}
