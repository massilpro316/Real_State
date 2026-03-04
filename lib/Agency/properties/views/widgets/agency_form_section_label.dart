import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';

/// Reusable section label used in the Add and Edit property forms.
class AgencyFormSectionLabel extends StatelessWidget {
  final String text;

  const AgencyFormSectionLabel(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: AppSpacing.xs),
      child: Text(
        text,
        style: context.labelLarge?.copyWith(color: context.onSurfaceVariant),
      ),
    );
  }
}
