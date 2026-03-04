import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';

class PropertyMapPreview extends StatelessWidget {
  final String address;
  final VoidCallback? onTap;

  const PropertyMapPreview({
    super.key,
    required this.address,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Location', style: context.titleMedium),
        AppSpacing.gapSM,
        GestureDetector(
          onTap: onTap,
          child: Container(
            height: 120.h,
            decoration: BoxDecoration(
              color: context.surfaceContainerHigh,
              borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
              border: Border.all(color: context.outlineVariant),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.map_rounded, color: context.primary, size: 32),
                AppSpacing.hGapSM,
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'View on Google Maps',
                      style: context.titleSmall?.copyWith(
                        color: context.primary,
                      ),
                    ),
                    Text(
                      address,
                      style: context.bodySmall?.copyWith(
                        color: context.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
                AppSpacing.hGapSM,
                Icon(
                  Icons.open_in_new_rounded,
                  color: context.primary,
                  size: 18,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
