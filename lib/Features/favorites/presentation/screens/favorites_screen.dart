import 'package:chamsou/Features/reservations/presentation/screens/inquiry_screen.dart';
import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Features/properties/model/property_model.dart';
import 'package:chamsou/Features/properties/presentation/screens/property_details/property_details_screen.dart';
import 'package:chamsou/Features/favorites/presentation/widgets/favorite_card.dart';

class FavoritesScreen extends StatefulWidget {
  const FavoritesScreen({super.key});

  @override
  State<FavoritesScreen> createState() => _FavoritesScreenState();
}

class _FavoritesScreenState extends State<FavoritesScreen> {
  late List<Property> _favorites;

  @override
  void initState() {
    super.initState();
    _favorites = [];
  }

  void _removeFavorite(Property property) {
    setState(() {
      _favorites.removeWhere((p) => p.id == property.id);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Removed from favorites'),
        action: SnackBarAction(
          label: 'Undo',
          onPressed: () {
            setState(() {
              _favorites.add(property);
            });
          },
        ),
      ),
    );
  }

  void _clearAll() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Clear Favorites'),
        content: const Text('Remove all saved properties?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              setState(() {
                _favorites.clear();
              });
              Navigator.pop(context);
            },
            child: const Text('Clear All'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: context.surface,
      appBar: AppBar(
        title: Text(
          'Favorites${_favorites.isNotEmpty ? ' (${_favorites.length})' : ''}',
        ),
        backgroundColor: context.surface,
        automaticallyImplyLeading: false,
        actions: [
          if (_favorites.isNotEmpty)
            TextButton(
              onPressed: _clearAll,
              child: Text('Clear All', style: TextStyle(color: context.error)),
            ),
        ],
      ),
      body: _favorites.isEmpty ? _buildEmptyState() : _buildFavoritesGrid(),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.favorite_border_rounded,
            size: 80,
            color: context.onSurfaceVariant,
          ),
          AppSpacing.gapMD,
          Text(
            'No favorites yet',
            style: context.titleLarge?.copyWith(
              color: context.onSurfaceVariant,
            ),
          ),
          AppSpacing.gapSM,
          Text(
            'Tap the heart on any property to save it here',
            style: context.bodyMedium?.copyWith(
              color: context.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildFavoritesGrid() {
    return GridView.builder(
      padding: EdgeInsets.all(AppSpacing.screenMargin),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: AppSpacing.cardGap * 1.5,
        mainAxisSpacing: AppSpacing.cardGap * 1.5,
        childAspectRatio: 0.68,
      ),
      itemCount: _favorites.length,
      itemBuilder: (context, index) {
        return FavoriteCard(
          property: _favorites[index],
          onRemove: () => _removeFavorite(_favorites[index]),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) =>
                    PropertyDetailsScreen(property: _favorites[index]),
              ),
            );
          },
          onReserve: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => InquiryScreen(property: _favorites[index]),
              ),
            );
          },
        );
      },
    );
  }
}
