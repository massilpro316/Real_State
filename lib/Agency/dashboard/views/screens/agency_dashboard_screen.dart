import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Agency/orders/view_models/agency_orders_vm.dart';
import 'package:chamsou/Agency/dashboard/view_models/agency_dashboard_vm.dart';
import 'package:chamsou/Agency/dashboard/views/widgets/agency_stat_card.dart';
import 'package:chamsou/Agency/dashboard/views/widgets/agency_reservations_chart.dart';

class AgencyDashboardScreen extends ConsumerWidget {
  const AgencyDashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final stats = ref.watch(agencyDashboardStatsProvider);
    final reservations = ref.watch(agencyOrdersProvider).value ?? [];

    String formatRevenue(num v) {
      if (v >= 1000000000) return '${(v / 1000000000).toStringAsFixed(1)}B';
      if (v >= 1000000) return '${(v / 1000000).toStringAsFixed(0)}M';
      return v.toStringAsFixed(0);
    }

    return Scaffold(
      backgroundColor: context.surface,
      appBar: AppBar(
        title: const Text('Dashboard'),
        backgroundColor: context.surface,
        automaticallyImplyLeading: false,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(AppSpacing.screenMargin),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Stat cards 2×2 ───────────────────────────────
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisSpacing: AppSpacing.sm,
              mainAxisSpacing: AppSpacing.sm,
              childAspectRatio: 1.3,
              children: [
                AgencyStatCard(
                  label: 'Total Orders',
                  value: '${stats.total}',
                  icon: Icons.receipt_long_outlined,
                  containerColor: context.primaryContainer,
                  onContainerColor: context.onPrimaryContainer,
                ),
                AgencyStatCard(
                  label: 'Pending',
                  value: '${stats.pending}',
                  icon: Icons.hourglass_top_rounded,
                  containerColor: context.tertiaryContainer,
                  onContainerColor: context.onTertiaryContainer,
                ),
                AgencyStatCard(
                  label: 'Confirmed',
                  value: '${stats.confirmed}',
                  icon: Icons.check_circle_outline_rounded,
                  containerColor: context.secondaryContainer,
                  onContainerColor: context.onSecondaryContainer,
                ),
                AgencyStatCard(
                  label: 'Revenue (CFA)',
                  value: formatRevenue(stats.revenue),
                  icon: Icons.payments_outlined,
                  containerColor: context.primaryContainer,
                  onContainerColor: context.onPrimaryContainer,
                ),
              ],
            ),

            AppSpacing.gapLG,

            // ── Chart ─────────────────────────────────────────
            Text('Reservations Overview', style: context.titleMedium),

            Row(
              children: [
                _LegendDot(color: context.primary, label: 'Confirmed'),
                SizedBox(width: AppSpacing.sm),
                _LegendDot(color: context.tertiary, label: 'Pending'),
              ],
            ),
            AppSpacing.gapSM,
            AgencyReservationsChart(
              reservations: reservations.map((r) => r.reservation).toList(),
            ),

            AppSpacing.gapLG,

            AppSpacing.gapXXL,
          ],
        ),
      ),
    );
  }
}

class _LegendDot extends StatelessWidget {
  const _LegendDot({required this.color, required this.label});

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ),
        SizedBox(width: AppSpacing.xs),
        Text(
          label,
          style: context.bodySmall?.copyWith(
            color: Theme.of(context).colorScheme.onSurfaceVariant,
          ),
        ),
      ],
    );
  }
}
