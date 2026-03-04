import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Features/profile/model/user_model.dart';

class ProfileRoleSelector extends StatelessWidget {
  final UserRole selected;
  final ValueChanged<UserRole> onChanged;

  const ProfileRoleSelector({
    super.key,
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ProfileRoleTile(
          role: UserRole.client,
          title: 'Client',
          subtitle: 'I\'m looking to rent or purchase a property',
          icon: Icons.house_outlined,
          selected: selected == UserRole.client,
          onTap: () => onChanged(UserRole.client),
        ),
        SizedBox(height: AppSpacing.sm),
        ProfileRoleTile(
          role: UserRole.agency,
          title: 'Agency',
          subtitle: 'I manage and list properties for clients',
          icon: Icons.home_outlined,
          selected: selected == UserRole.agency,
          onTap: () => onChanged(UserRole.agency),
        ),
      ],
    );
  }
}

class ProfileRoleTile extends StatelessWidget {
  final UserRole role;
  final String title;
  final String subtitle;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const ProfileRoleTile({
    super.key,
    required this.role,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = selected ? context.primary : context.onSurfaceVariant;
    final bgColor =
        selected ? context.primaryContainer : context.surfaceContainerLow;
    final borderColor =
        selected ? context.primary : context.outlineVariant;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
        border: Border.all(color: borderColor, width: selected ? 1.5 : 1),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.all(AppSpacing.md),
          child: Row(
            children: [
              Icon(icon, color: color, size: 24.w),
              SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: context.bodyLarge?.copyWith(
                        color: color,
                        fontWeight: selected
                            ? FontWeight.w600
                            : FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 2.h),
                    Text(
                      subtitle,
                      style: context.bodySmall?.copyWith(
                        color: context.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              if (selected)
                Icon(
                  Icons.check_circle_rounded,
                  color: context.primary,
                  size: 20.w,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
