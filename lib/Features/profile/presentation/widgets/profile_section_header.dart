import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';

class ProfileSectionHeader extends StatelessWidget {
  final String label;

  const ProfileSectionHeader({super.key, required this.label});

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: context.titleSmall?.copyWith(color: context.onSurfaceVariant),
    );
  }
}
