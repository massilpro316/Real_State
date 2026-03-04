import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';

class PropertyThumbnailStrip extends StatelessWidget {
  final List<String> images;
  final int currentIndex;
  final Function(int) onTap;

  const PropertyThumbnailStrip({
    super.key,
    required this.images,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 70.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.screenMargin),
        itemCount: images.length,
        separatorBuilder: (_, _) => AppSpacing.hGapSM,
        itemBuilder: (context, index) {
          final isActive = currentIndex == index;
          return GestureDetector(
            onTap: () => onTap(index),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: 80.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppSpacing.radiusSM),
                border: Border.all(
                  color: isActive ? context.primary : Colors.transparent,
                  width: 2,
                ),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppSpacing.radiusSM - 2),
                child: Image.network(
                  images[index],
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => Container(
                    color: context.surfaceContainerHighest,
                    child: const Icon(Icons.image, size: 20),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
