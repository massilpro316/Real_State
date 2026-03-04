import 'package:chamsou/Features/favorites/presentation/screens/favorites_screen.dart';
import 'package:chamsou/Features/profile/presentation/screens/edit_profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Features/profile/viewmodel/profile_vm.dart';
import 'package:chamsou/Shared/providers/auth_provider.dart';
import 'package:chamsou/Features/settings/presentation/screens/settings_screen.dart';
import 'package:chamsou/Features/profile/presentation/widgets/profile_screen_header.dart';
import 'package:chamsou/Features/profile/presentation/widgets/profile_menu_item.dart';
import 'package:chamsou/Shared/Components/loading_component.dart';
import 'package:chamsou/Shared/Components/error_component.dart';

class MyProfileScreen extends ConsumerWidget {
  const MyProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(profileProvider);

    return Scaffold(
      backgroundColor: context.surface,
      appBar: AppBar(
        title: const Text('My Profile'),
        backgroundColor: context.surface,
        automaticallyImplyLeading: false,
      ),
      body: profileAsync.when(
        loading: () => const LoadingComponent(message: 'Loading profile...'),
        error: (error, _) => ErrorComponent(
          error: error.toString(),
          onRetry: () => ref.invalidate(profileProvider),
        ),
        data: (user) {
          if (user == null) {
            return const ErrorComponent(error: 'Profile not found.');
          }
          return SingleChildScrollView(
            padding: EdgeInsets.all(AppSpacing.screenMargin),
            child: Column(
              children: [
                ProfileScreenHeader(
                  user: user,
                  onEdit: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => EditProfileScreen(user: user),
                    ),
                  ),
                ),
                AppSpacing.gapLG,
                _buildQuickLinks(context),
                AppSpacing.gapXXL,
                _buildLogout(context, ref),
                AppSpacing.gapXL,
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildQuickLinks(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Quick Links',
          style: context.titleSmall?.copyWith(color: context.onSurfaceVariant),
        ),
        AppSpacing.gapSM,
        Container(
          decoration: BoxDecoration(
            color: context.surfaceContainerLow,
            borderRadius: BorderRadius.circular(AppSpacing.radiusMD),
          ),
          child: Column(
            children: [
              ProfileMenuItem(
                icon: Icons.favorite_border_rounded,
                title: 'My Favorites',
                subtitle: 'Your saved properties',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const FavoritesScreen()),
                ),
              ),
              Divider(
                height: 1,
                indent: AppSpacing.lg + AppSpacing.md,
                color: context.outlineVariant,
              ),
              ProfileMenuItem(
                icon: Icons.settings_outlined,
                title: 'Settings',
                subtitle: 'Manage your settings',
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => SettingsScreen()),
                ),
              ),
              Divider(
                height: 1,
                indent: AppSpacing.lg + AppSpacing.md,
                color: context.outlineVariant,
              ),
              ProfileMenuItem(
                icon: Icons.help_outline_rounded,
                title: 'Help & Support',
                subtitle: 'Get help with your account',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildLogout(BuildContext context, WidgetRef ref) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton.icon(
        onPressed: () async {
          await ref.read(authNotifierProvider.notifier).signOut();
          // auth gate in main.dart navigates to LoginScreen automatically
        },
        icon: Icon(Icons.logout_rounded, color: context.error),
        label: Text('Log Out', style: TextStyle(color: context.error)),
        style: OutlinedButton.styleFrom(side: BorderSide(color: context.error)),
      ),
    );
  }
}
