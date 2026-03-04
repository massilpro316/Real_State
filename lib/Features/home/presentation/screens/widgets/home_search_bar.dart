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

    return Material(
      color: cs.surfaceContainerHigh,
      elevation: 3,
      shadowColor: cs.shadow.withValues(alpha: 0.25),
      surfaceTintColor: cs.surfaceTint,
      shape: const StadiumBorder(),
      child: InkWell(
        onTap: onTap,
        customBorder: const StadiumBorder(),
        splashColor: cs.primary.withValues(alpha: 0.08),
        highlightColor: cs.primary.withValues(alpha: 0.04),
        child: SizedBox(
          height: 56.h,
          child: Row(
            children: [
              // ── Leading search icon ─────────────────────────
              Padding(
                padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
                child: Icon(
                  Icons.search_rounded,
                  size: 24,
                  color: cs.onSurface,
                ),
              ),

              // ── Hint text ───────────────────────────────────
              Expanded(
                child: Text(
                  'Search properties...',
                  style: context.bodyLarge?.copyWith(
                    color: cs.onSurfaceVariant,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),

              // ── Vertical divider ────────────────────────────
              Container(
                width: 1,
                height: 24.h,
                margin: EdgeInsets.symmetric(horizontal: AppSpacing.sm),
                color: cs.outlineVariant,
              ),

              // ── Filter icon button ──────────────────────────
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
          ),
        ),
      ),
    );
  }
}
