import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';

class HomeSearchBar extends StatelessWidget {
  final String location;
  final VoidCallback? onTap;
  final VoidCallback? onFilterTap;

  const HomeSearchBar({
    super.key,
    this.location = 'Abidjan',
    this.onTap,
    this.onFilterTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: AppSpacing.sm),
      child: SearchBar(
        onTap: onTap,
        readOnly: true,
        elevation: const WidgetStatePropertyAll(0),
        backgroundColor: WidgetStatePropertyAll(cs.surfaceContainerHigh),
        hintText: 'Search properties...',
        hintStyle: WidgetStatePropertyAll(
          context.bodyLarge?.copyWith(color: cs.onSurfaceVariant),
        ),
        leading: Padding(
          padding: EdgeInsets.only(left: AppSpacing.md),
          child: Icon(Icons.search_rounded, size: 24, color: cs.onSurface),
        ),
        trailing: [
          Padding(
            padding: EdgeInsets.only(right: AppSpacing.sm),
            child: IconButton(
              onPressed: onFilterTap ?? onTap,
              icon: Icon(Icons.tune_rounded, size: 22, color: cs.primary),
              style: IconButton.styleFrom(
                backgroundColor: cs.primaryContainer.withValues(alpha: 0.5),
                minimumSize: Size(40.w, 40.h),
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                shape: const CircleBorder(),
              ),
              tooltip: 'Filters',
            ),
          ),
        ],
        shape: const WidgetStatePropertyAll(StadiumBorder()),
        constraints: BoxConstraints(minHeight: 56.h, maxHeight: 56.h),
      ),
    );
  }
}
