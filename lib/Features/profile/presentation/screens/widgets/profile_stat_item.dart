import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';

class ProfileStatItem extends StatelessWidget {
  final String value;
  final String label;

  const ProfileStatItem({
    super.key,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: context.headlineSmall?.copyWith(color: context.primary),
        ),
        Text(
          label,
          style: context.bodySmall?.copyWith(color: context.onSurfaceVariant),
        ),
      ],
    );
  }
}
