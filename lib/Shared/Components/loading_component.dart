import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:flutter/material.dart';

class LoadingComponent extends StatelessWidget {
  const LoadingComponent({
    super.key,
    this.message,
  });

  final String? message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularProgressIndicator(
            color: context.primary,
          ),
          if (message != null) ...[
            AppSpacing.gapMD,
            Text(
              message!,
              style: context.bodyMedium?.copyWith(color: context.onSurfaceVariant),
            ),
          ],
        ],
      ),
    );
  }
}