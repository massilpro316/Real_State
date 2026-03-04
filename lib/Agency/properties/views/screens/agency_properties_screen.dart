import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Agency/properties/view_models/agency_properties_vm.dart';
import 'package:chamsou/Agency/properties/views/screens/agency_add_property_screen.dart';
import 'package:chamsou/Agency/properties/views/widgets/property_list_tile.dart';

class AgencyPropertiesScreen extends ConsumerWidget {
  const AgencyPropertiesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final propertiesAsync = ref.watch(agencyPropertiesProvider);

    return Scaffold(
      backgroundColor: context.surface,
      appBar: AppBar(
        title: const Text('My Properties'),
        backgroundColor: context.surface,
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.add_rounded),
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AgencyAddPropertyScreen()),
            ),
          ),
        ],
      ),
      body: propertiesAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error: $err')),
        data: (properties) {
          if (properties.isEmpty) {
            return Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.home_outlined,
                      size: 48, color: context.onSurfaceVariant),
                  AppSpacing.gapMD,
                  Text('No properties yet',
                      style: context.bodyLarge
                          ?.copyWith(color: context.onSurfaceVariant)),
                  AppSpacing.gapMD,
                  FilledButton.icon(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => const AgencyAddPropertyScreen()),
                    ),
                    icon: const Icon(Icons.add_rounded),
                    label: const Text('Add Property'),
                  ),
                ],
              ),
            );
          }

          return ListView.separated(
            padding: EdgeInsets.all(AppSpacing.screenMargin),
            itemCount: properties.length,
            separatorBuilder: (_, _) => SizedBox(height: AppSpacing.sm),
            itemBuilder: (context, index) {
              final p = properties[index];
              return PropertyListTile(property: p);
            },
          );
        },
      ),
      floatingActionButton: propertiesAsync.value?.isNotEmpty == true
          ? FloatingActionButton.extended(
              onPressed: () => Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => const AgencyAddPropertyScreen()),
              ),
              icon: const Icon(Icons.add_rounded),
              label: const Text('Add Property'),
            )
          : null,
    );
  }
}
