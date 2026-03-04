import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';

class OrderImagePlaceholder extends StatelessWidget {
  const OrderImagePlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.surfaceContainerHighest,
      child: Icon(Icons.home_outlined, size: 48, color: context.onSurfaceVariant),
    );
  }
}
