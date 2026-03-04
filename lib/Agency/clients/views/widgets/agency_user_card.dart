import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';

class AgencyUserCard extends StatelessWidget {
  const AgencyUserCard({
    super.key,
    required this.name,
    required this.phone,
    required this.avatarUrl,
    required this.reservationCount,
    required this.onTap,
  });

  final String name;
  final String phone;
  final String avatarUrl;
  final int reservationCount;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: context.surfaceContainerLow,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLG),
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 24,
              backgroundImage: NetworkImage(avatarUrl),
              onBackgroundImageError: (_, _) {},
              backgroundColor: context.primaryContainer,
              child: Text(
                name.isNotEmpty ? name[0].toUpperCase() : '?',
                style: context.titleSmall?.copyWith(
                  color: context.onPrimaryContainer,
                ),
              ),
            ),
            SizedBox(width: AppSpacing.md),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(name, style: context.titleSmall),
                  AppSpacing.gapXS,
                  Text(
                    phone,
                    style: context.bodySmall?.copyWith(
                      color: context.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: AppSpacing.sm,
                vertical: AppSpacing.xs,
              ),
              decoration: BoxDecoration(
                color: context.primaryContainer,
                borderRadius: BorderRadius.circular(AppSpacing.radiusFull),
              ),
              child: Text(
                '$reservationCount ${reservationCount == 1 ? 'order' : 'orders'}',
                style: context.labelSmall?.copyWith(
                  color: context.onPrimaryContainer,
                ),
              ),
            ),
            SizedBox(width: AppSpacing.xs),
            Icon(
              Icons.chevron_right_rounded,
              color: context.onSurfaceVariant,
            ),
          ],
        ),
      ),
    );
  }
}
