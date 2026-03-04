import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Shared/theme/theme.dart';

class SettingsThemeTile extends ConsumerWidget {
  const SettingsThemeTile({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeMode = ref.watch(themeProvider);

    return ListTile(
      leading: Icon(
        themeMode == ThemeMode.dark ? Icons.dark_mode : Icons.light_mode,
        color: context.primary,
      ),
      title: const Text('Appearance'),
      subtitle: Text(
        themeMode == ThemeMode.dark
            ? 'Dark'
            : themeMode == ThemeMode.light
            ? 'Light'
            : 'System',
      ),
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
                Text('Select Theme', style: context.titleLarge),
                AppSpacing.gapMD,
                ListTile(
                  leading: Radio<ThemeMode>(
                    value: ThemeMode.light,
                    groupValue: themeMode,
                    onChanged: (value) {
                      ref.read(themeProvider.notifier).state = value!;
                      Navigator.pop(context);
                    },
                  ),
                  title: const Text('Light'),
                  onTap: () {
                    ref.read(themeProvider.notifier).state = ThemeMode.light;
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading: Radio<ThemeMode>(
                    value: ThemeMode.dark,
                    groupValue: themeMode,
                    onChanged: (value) {
                      ref.read(themeProvider.notifier).state = value!;
                      Navigator.pop(context);
                    },
                  ),
                  title: const Text('Dark'),
                  onTap: () {
                    ref.read(themeProvider.notifier).state = ThemeMode.dark;
                    Navigator.pop(context);
                  },
                ),
                ListTile(
                  leading: Radio<ThemeMode>(
                    value: ThemeMode.system,
                    groupValue: themeMode,
                    onChanged: (value) {
                      ref.read(themeProvider.notifier).state = value!;
                      Navigator.pop(context);
                    },
                  ),
                  title: const Text('System'),
                  onTap: () {
                    ref.read(themeProvider.notifier).state = ThemeMode.system;
                    Navigator.pop(context);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
