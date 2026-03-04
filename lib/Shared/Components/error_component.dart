import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ErrorComponent extends StatelessWidget {
  const ErrorComponent({super.key, required this.error, this.onRetry});

  final String error;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: AppSpacing.screenPadding,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 72.w,
              height: 72.w,
              decoration: BoxDecoration(
                color: context.errorContainer,
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.error_outline_rounded,
                size: 36.w,
                color: context.onErrorContainer,
              ),
            ),
            AppSpacing.gapLG,
            // Text(
            //   'Something went wrong',
            //   style: context.titleLarge?.copyWith(color: context.onSurface),
            //   textAlign: TextAlign.center,
            // ),
            //            AppSpacing.gapSM,
            Text(
              error,
              style: context.bodyMedium?.copyWith(
                color: context.onSurfaceVariant,
              ),
              textAlign: TextAlign.center,
            ),
            if (onRetry != null) ...[
              AppSpacing.gapLG,
              FilledButton.tonal(
                onPressed: onRetry,
                child: const Text('Try again'),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
