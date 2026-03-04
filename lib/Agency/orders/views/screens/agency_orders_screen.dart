import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chamsou/Utils/Extensions/e_colors.dart';
import 'package:chamsou/Utils/Extensions/e_spacing.dart';
import 'package:chamsou/Utils/Extensions/e_typography.dart';
import 'package:chamsou/Features/reservations/model/reservation_model.dart';
import 'package:chamsou/Agency/orders/view_models/agency_orders_vm.dart';
import 'package:chamsou/Agency/orders/views/widgets/agency_order_card.dart';
import 'package:chamsou/Agency/orders/views/screens/agency_order_detail_screen.dart';

class AgencyOrdersScreen extends ConsumerStatefulWidget {
  const AgencyOrdersScreen({super.key});

  @override
  ConsumerState<AgencyOrdersScreen> createState() => _AgencyOrdersScreenState();
}

class _AgencyOrdersScreenState extends ConsumerState<AgencyOrdersScreen> {
  final _searchController = TextEditingController();
  String _searchQuery = '';
  ReservationStatus? _selectedStatus;

  static const _statusFilters = <String, ReservationStatus?>{
    'All': null,
    'Pending': ReservationStatus.pending,
    'Confirmed': ReservationStatus.confirmed,
    'Completed': ReservationStatus.completed,
    'Cancelled': ReservationStatus.cancelled,
  };

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<ReservationWithDetails> _apply(List<ReservationWithDetails> all) {
    return all.where((d) {
      final q = _searchQuery.toLowerCase();
      final matchesSearch =
          q.isEmpty ||
          d.clientName.toLowerCase().contains(q) ||
          d.propertyTitle.toLowerCase().contains(q);
      final matchesStatus =
          _selectedStatus == null || d.reservation.status == _selectedStatus;
      return matchesSearch && matchesStatus;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final reservationsAsync = ref.watch(agencyOrdersProvider);

    return Scaffold(
      backgroundColor: context.surface,
      appBar: AppBar(
        title: const Text('Orders'),
        backgroundColor: context.surface,
        automaticallyImplyLeading: false,
      ),
      body: reservationsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, _) => Center(child: Text('Error: $err')),
        data: (reservations) {
          final filtered = _apply(reservations);
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Search ─────────────────────────────────────────────
              Padding(
                padding: EdgeInsets.fromLTRB(
                  AppSpacing.screenMargin,
                  AppSpacing.sm,
                  AppSpacing.screenMargin,
                  AppSpacing.sm,
                ),
                child: TextField(
                  controller: _searchController,
                  onChanged: (v) => setState(() => _searchQuery = v),
                  decoration: InputDecoration(
                    hintText: 'Search by client or property…',
                    prefixIcon: const Icon(Icons.search_rounded),
                    suffixIcon: _searchQuery.isNotEmpty
                        ? IconButton(
                            icon: const Icon(Icons.close_rounded),
                            onPressed: () {
                              _searchController.clear();
                              setState(() => _searchQuery = '');
                            },
                          )
                        : null,
                    filled: true,
                    fillColor: context.surfaceContainerLow,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(
                        AppSpacing.radiusFull,
                      ),
                      borderSide: BorderSide.none,
                    ),
                    contentPadding: EdgeInsets.symmetric(
                      vertical: AppSpacing.sm,
                    ),
                  ),
                ),
              ),

              // ── Status filters ─────────────────────────────────────
              SizedBox(
                height: 48,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  padding: EdgeInsets.symmetric(
                    horizontal: AppSpacing.screenMargin,
                    vertical: AppSpacing.xs,
                  ),
                  children: _statusFilters.entries.map((entry) {
                    final selected = _selectedStatus == entry.value;
                    return Padding(
                      padding: EdgeInsets.only(right: AppSpacing.xs),
                      child: FilterChip(
                        label: Text(entry.key),
                        selected: selected,
                        onSelected: (_) =>
                            setState(() => _selectedStatus = entry.value),
                        showCheckmark: false,
                      ),
                    );
                  }).toList(),
                ),
              ),

              SizedBox(height: AppSpacing.xs),

              // ── List ───────────────────────────────────────────────
              Expanded(
                child: filtered.isEmpty
                    ? _EmptyOrders(
                        hasFilters:
                            _searchQuery.isNotEmpty || _selectedStatus != null,
                      )
                    : ListView.separated(
                        padding: EdgeInsets.fromLTRB(
                          AppSpacing.screenMargin,
                          0,
                          AppSpacing.screenMargin,
                          AppSpacing.screenMargin,
                        ),
                        itemCount: filtered.length,
                        separatorBuilder: (_, _) =>
                            SizedBox(height: AppSpacing.sm),
                        itemBuilder: (context, index) => AgencyOrderCard(
                          detail: filtered[index],
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => AgencyOrderDetailScreen(
                                detail: filtered[index],
                              ),
                            ),
                          ),
                        ),
                      ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _EmptyOrders extends StatelessWidget {
  const _EmptyOrders({required this.hasFilters});

  final bool hasFilters;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.receipt_long_outlined,
            size: 48,
            color: context.onSurfaceVariant,
          ),
          AppSpacing.gapMD,
          Text(
            hasFilters ? 'No matching orders' : 'No orders yet',
            style: context.bodyLarge?.copyWith(color: context.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}
