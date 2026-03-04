import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';

class ProfileFieldDivider extends StatelessWidget {
  const ProfileFieldDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Divider(
      height: 1,
      indent: AppSpacing.lg + AppSpacing.md,
      endIndent: 0,
      color: context.outlineVariant,
    );
  }
}
