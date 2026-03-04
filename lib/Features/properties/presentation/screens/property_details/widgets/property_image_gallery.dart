import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';

class PropertyImageGallery extends StatefulWidget {
  final List<String> images;
  final bool isFavorite;
  final VoidCallback onToggleFavorite;
  final VoidCallback onShare;
  final PageController pageController;
  final int currentIndex;
  final Function(int) onPageChanged;

  const PropertyImageGallery({
    super.key,
    required this.images,
    required this.isFavorite,
    required this.onToggleFavorite,
    required this.onShare,
    required this.pageController,
    required this.currentIndex,
    required this.onPageChanged,
  });

  @override
  State<PropertyImageGallery> createState() => _PropertyImageGalleryState();
}

class _PropertyImageGalleryState extends State<PropertyImageGallery> {
  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 300.h,
      pinned: true,
      backgroundColor: context.surface,
      leading: Padding(
        padding: EdgeInsets.all(AppSpacing.sm),
        child: CircleAvatar(
          backgroundColor: context.surface.withValues(alpha: 0.9),
          child: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () => Navigator.pop(context),
          ),
        ),
      ),
      actions: [
        Padding(
          padding: EdgeInsets.all(AppSpacing.sm),
          child: CircleAvatar(
            backgroundColor: context.surface.withValues(alpha: 0.9),
            child: IconButton(
              icon: Icon(
                widget.isFavorite
                    ? Icons.favorite_rounded
                    : Icons.favorite_border_rounded,
                color: widget.isFavorite ? context.error : null,
              ),
              onPressed: widget.onToggleFavorite,
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.all(AppSpacing.sm),
          child: CircleAvatar(
            backgroundColor: context.surface.withValues(alpha: 0.9),
            child: IconButton(
              icon: const Icon(Icons.share_rounded),
              onPressed: widget.onShare,
            ),
          ),
        ),
      ],
      flexibleSpace: FlexibleSpaceBar(
        background: Stack(
          children: [
            PageView.builder(
              controller: widget.pageController,
              itemCount: widget.images.length,
              onPageChanged: widget.onPageChanged,
              itemBuilder: (context, index) {
                return Image.network(
                  widget.images[index],
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => Container(
                    color: context.surfaceContainerHighest,
                    child: const Icon(Icons.image_not_supported, size: 64),
                  ),
                );
              },
            ),
            // Dot indicator
            Positioned(
              bottom: AppSpacing.md,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(
                  widget.images.length,
                  (index) => AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    width: widget.currentIndex == index ? 20 : 8,
                    height: 8,
                    margin: EdgeInsets.symmetric(horizontal: 3.w),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        AppSpacing.radiusFull,
                      ),
                      color: widget.currentIndex == index
                          ? context.primary
                          : context.onSurface.withValues(alpha: 0.4),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
