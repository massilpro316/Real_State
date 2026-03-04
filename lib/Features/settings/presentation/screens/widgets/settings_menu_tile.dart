import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';

class SettingsMenuTile extends StatelessWidget {
  const SettingsMenuTile({
    super.key,
    required this.icon,
    required this.title,
    this.onTap,
  });

  final IconData icon;
  final String title;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(
        icon,
        color: title == 'Delete Account' ? context.error : context.primary,
      ),
      title: Text(title, style: TextStyle(color: context.onSurface)),
      trailing: Icon(Icons.chevron_right, color: context.onSurfaceVariant),
      onTap: onTap,
    );
  }
}
