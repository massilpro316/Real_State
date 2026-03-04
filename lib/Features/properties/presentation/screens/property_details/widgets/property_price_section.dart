import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Utils/Extensions/e_formatting.dart';

class PropertyPriceSection extends StatelessWidget {
  final int price;
  final int? previousPrice;
  final String priceSuffix;

  const PropertyPriceSection({
    super.key,
    required this.price,
    this.previousPrice,
    this.priceSuffix = '',
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        if (previousPrice != null) ...[
          Text(
            context.formatPrice(previousPrice!),
            style: context.bodyLarge?.copyWith(
              color: context.onSurfaceVariant,
              decoration: TextDecoration.lineThrough,
            ),
          ),
          AppSpacing.hGapSM,
        ],
        Text(
          context.formatPrice(price),
          style: context.headlineMedium?.copyWith(
            color: context.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
        if (priceSuffix.isNotEmpty)
          Text(
            priceSuffix,
            style: context.bodyMedium?.copyWith(color: context.onSurfaceVariant),
          ),
      ],
    );
  }
}
