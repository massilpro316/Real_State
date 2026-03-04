import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Features/settings/presentation/screens/widgets/settings_widgets.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      backgroundColor: context.surface,
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: context.surface,
      ),
      body: ListView(
        padding: EdgeInsets.all(AppSpacing.screenMargin),
        children: [
          SettingsSection(
            title: 'Preferences',
            children: [
              const SettingsLanguageTile(),
              const SettingsThemeTile(),
            ],
          ),
          AppSpacing.gapLG,
          SettingsSection(
            title: 'Notifications',
            children: [
              SettingsNotificationTile(
                title: 'Push Notifications',
                subtitle: 'Receive notifications on your device',
                value: true,
                onChanged: (value) {},
              ),
            ],
          ),
          AppSpacing.gapLG,
          SettingsSection(
            title: 'Security',
            children: [
              SettingsMenuTile(
                icon: Icons.lock,
                title: 'Change Password',
                onTap: () {},
              ),
            ],
          ),
          AppSpacing.gapLG,
          SettingsSection(
            title: 'About',
            children: [
              SettingsMenuTile(
                icon: Icons.info,
                title: 'About Us',
                onTap: () {},
              ),
              SettingsMenuTile(
                icon: Icons.description,
                title: 'Terms & Conditions',
                onTap: () {},
              ),
              SettingsMenuTile(
                icon: Icons.privacy_tip,
                title: 'Privacy Policy',
                onTap: () {},
              ),
            ],
          ),
          AppSpacing.gapLG,
          SettingsMenuTile(
            icon: Icons.logout,
            title: 'Delete Account',
            onTap: () {},
          ),
          AppSpacing.gapXXL,
        ],
      ),
    );
  }
}
