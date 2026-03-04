import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Agency/orders/view_models/agency_orders_vm.dart';
import 'package:chamsou/Agency/orders/views/widgets/agency_order_card.dart';
import 'package:chamsou/Agency/orders/views/screens/agency_order_detail_screen.dart';

class AgencyUserDetailScreen extends ConsumerWidget {
  const AgencyUserDetailScreen({
    super.key,
    required this.clientName,
    required this.clientPhone,
    required this.clientAvatarUrl,
  });

  final String clientName;
  final String clientPhone;
  final String clientAvatarUrl;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final reservations = ref.watch(agencyOrdersProvider).value ?? [];
    final clientReservations = reservations
        .where((r) => r.clientName == clientName)
        .toList();

    return Scaffold(
      backgroundColor: context.surface,
      appBar: AppBar(title: Text(clientName), backgroundColor: context.surface),
      body: CustomScrollView(
        slivers: [
          // ── Client header ────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(AppSpacing.screenMargin),
              child: Column(
                children: [
                  // Avatar
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: clientAvatarUrl.isNotEmpty
                        ? NetworkImage(clientAvatarUrl)
                        : null,
                    onBackgroundImageError: clientAvatarUrl.isNotEmpty
                        ? (_, _) {}
                        : null,
                    backgroundColor: context.primaryContainer,
                    child: Text(
                      clientName.isNotEmpty ? clientName[0].toUpperCase() : '?',
                      style: context.headlineSmall?.copyWith(
                        color: context.onPrimaryContainer,
                      ),
                    ),
                  ),
                  AppSpacing.gapMD,
                  Text(clientName, style: context.headlineSmall),
                  AppSpacing.gapXS,
                  Text(
                    clientPhone,
                    style: context.bodyMedium?.copyWith(
                      color: context.onSurfaceVariant,
                    ),
                  ),
                  AppSpacing.gapMD,
                  // Call button
                  OutlinedButton.icon(
                    onPressed: () {
                      // tel: launch handled here if url_launcher is available
                    },
                    icon: Icon(Icons.call_outlined, color: context.primary),
                    label: Text(
                      'Call',
                      style: TextStyle(color: context.primary),
                    ),
                    style: OutlinedButton.styleFrom(
                      minimumSize: Size(
                        double.infinity,
                        AppSpacing.touchTarget,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // ── Section header ────────────────────────────────────────
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.screenMargin,
                AppSpacing.sm,
                AppSpacing.screenMargin,
                AppSpacing.sm,
              ),
              child: Text(
                'Reservations (${clientReservations.length})',
                style: context.titleMedium,
              ),
            ),
          ),

          // ── Reservations list ─────────────────────────────────────
          if (clientReservations.isEmpty)
            SliverFillRemaining(
              hasScrollBody: false,
              child: Center(
                child: Text(
                  'No reservations',
                  style: context.bodyLarge?.copyWith(
                    color: context.onSurfaceVariant,
                  ),
                ),
              ),
            )
          else
            SliverPadding(
              padding: EdgeInsets.fromLTRB(
                AppSpacing.screenMargin,
                0,
                AppSpacing.screenMargin,
                AppSpacing.screenMargin,
              ),
              sliver: SliverList.separated(
                itemCount: clientReservations.length,
                separatorBuilder: (_, _) => SizedBox(height: AppSpacing.sm),
                itemBuilder: (context, index) => AgencyOrderCard(
                  detail: clientReservations[index],
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => AgencyOrderDetailScreen(
                        detail: clientReservations[index],
                      ),
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
