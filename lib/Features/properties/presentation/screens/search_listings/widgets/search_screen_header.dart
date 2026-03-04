import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';

class SearchScreenHeader extends StatelessWidget {
  final bool isGridView;
  final VoidCallback onToggleGridView;

  const SearchScreenHeader({
    super.key,
    required this.isGridView,
    required this.onToggleGridView,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.fromLTRB(
        AppSpacing.screenMargin,
        AppSpacing.md,
        AppSpacing.screenMargin,
        0,
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'Find Your Dream Home',
              style: context.headlineMedium,
            ),
          ),
          IconButton(
            onPressed: onToggleGridView,
            icon: Icon(
              isGridView ? Icons.view_list : Icons.grid_view,
              color: context.primary,
            ),
          ),
        ],
      ),
    );
  }
}
