import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Features/properties/model/property_model.dart';
import 'package:chamsou/Agency/properties/view_models/agency_properties_vm.dart';
import 'package:chamsou/Agency/properties/views/screens/agency_edit_property_screen.dart';
import 'package:chamsou/Agency/properties/views/widgets/property_type_chip.dart';

class PropertyListTile extends ConsumerWidget {
  const PropertyListTile({super.key, required this.property});

  final Property property;

  Future<void> _confirmDelete(BuildContext context, WidgetRef ref) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Property'),
        content: Text(
          'Are you sure you want to delete "${property.title}"? This action cannot be undone.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
    if (confirmed == true && context.mounted) {
      try {
        await ref
            .read(agencyPropertiesProvider.notifier)
            .deleteProperty(property.id);
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Error deleting property: $e')),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final price = property.price >= 1000000
        ? '${(property.price / 1000000).toStringAsFixed(0)}M CFA'
        : '${property.price} CFA';

    return Container(
      decoration: BoxDecoration(
        color: context.surfaceContainerLow,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLG),
        border: Border.all(
          color: property.isActive
              ? Colors.transparent
              : context.error.withValues(alpha: 0.3),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ── Thumbnail + info ─────────────────────────────────────
          Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(AppSpacing.radiusLG),
                  bottomLeft: Radius.circular(AppSpacing.radiusLG),
                ),
                child: property.images.isNotEmpty
                    ? Image.network(
                        property.images.first,
                        width: 90,
                        height: 90,
                        fit: BoxFit.cover,
                        errorBuilder: (_, err, _) => _placeholder(context),
                      )
                    : _placeholder(context),
              ),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              property.title,
                              style: context.titleSmall,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: AppSpacing.xs,
                              vertical: 2,
                            ),
                            decoration: BoxDecoration(
                              color: property.isActive
                                  ? Colors.green.shade100
                                  : Colors.red.shade100,
                              borderRadius:
                                  BorderRadius.circular(AppSpacing.radiusFull),
                            ),
                            child: Text(
                              property.isActive ? 'Active' : 'Inactive',
                              style: context.labelSmall?.copyWith(
                                color: property.isActive
                                    ? Colors.green.shade800
                                    : Colors.red.shade800,
                              ),
                            ),
                          ),
                        ],
                      ),
                      AppSpacing.gapXS,
                      Text(
                        '${property.city}, ${property.country}',
                        style: context.bodySmall
                            ?.copyWith(color: context.onSurfaceVariant),
                      ),
                      AppSpacing.gapXS,
                      Row(
                        children: [
                          Text(
                            price,
                            style: context.labelMedium
                                ?.copyWith(color: context.primary),
                          ),
                          SizedBox(width: AppSpacing.xs),
                          PropertyTypeChip(
                            label: property.transactionType ==
                                    TransactionType.rent
                                ? 'Rent'
                                : 'Sell',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          // ── Actions ──────────────────────────────────────────────
          Padding(
            padding: EdgeInsets.fromLTRB(
              AppSpacing.md,
              0,
              AppSpacing.md,
              AppSpacing.sm,
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => ref
                        .read(agencyPropertiesProvider.notifier)
                        .toggleActive(property.id, !property.isActive),
                    icon: Icon(
                      property.isActive
                          ? Icons.visibility_off_outlined
                          : Icons.visibility_outlined,
                      size: 16,
                    ),
                    label: Text(property.isActive ? 'Hide' : 'Show'),
                    style: OutlinedButton.styleFrom(
                        padding:
                            EdgeInsets.symmetric(vertical: AppSpacing.xs)),
                  ),
                ),
                SizedBox(width: AppSpacing.sm),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            AgencyEditPropertyScreen(property: property),
                      ),
                    ),
                    icon: const Icon(Icons.edit_outlined, size: 16),
                    label: const Text('Edit'),
                    style: FilledButton.styleFrom(
                        padding:
                            EdgeInsets.symmetric(vertical: AppSpacing.xs)),
                  ),
                ),
                SizedBox(width: AppSpacing.sm),
                IconButton(
                  onPressed: () => _confirmDelete(context, ref),
                  icon: const Icon(Icons.delete_outline_rounded, size: 20),
                  color: context.error,
                  tooltip: 'Delete',
                  style: IconButton.styleFrom(
                    backgroundColor: context.error.withValues(alpha: 0.1),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _placeholder(BuildContext context) {
    return Container(
      width: 90,
      height: 90,
      color: context.surfaceContainerHighest,
      child: Icon(Icons.home_outlined, color: context.onSurfaceVariant),
    );
  }
}
