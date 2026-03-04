import 'package:flutter/material.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';

class SettingsLanguageTile extends StatelessWidget {
  const SettingsLanguageTile({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(Icons.language, color: context.primary),
      title: const Text('Language'),
      subtitle: const Text('English'),
      trailing: const Icon(Icons.chevron_right),
      onTap: () {
        showModalBottomSheet(
          context: context,
          builder: (context) => Container(
            padding: EdgeInsets.all(AppSpacing.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Select Language', style: context.titleLarge),
                AppSpacing.gapMD,
                ListTile(
                  leading: Radio<String>(
                    value: 'en',
                    groupValue: 'en',
                    onChanged: (_) => Navigator.pop(context),
                  ),
                  title: const Text('English'),
                  onTap: () => Navigator.pop(context),
                ),
                ListTile(
                  leading: Radio<String>(
                    value: 'fr',
                    groupValue: 'en',
                    onChanged: (_) => Navigator.pop(context),
                  ),
                  title: const Text('French'),
                  onTap: () => Navigator.pop(context),
                ),
                ListTile(
                  leading: Radio<String>(
                    value: 'ar',
                    groupValue: 'en',
                    onChanged: (_) => Navigator.pop(context),
                  ),
                  title: const Text('Arabic'),
                  onTap: () => Navigator.pop(context),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
