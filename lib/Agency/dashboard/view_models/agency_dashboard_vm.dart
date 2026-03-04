import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chamsou/Features/reservations/model/reservation_model.dart';
import 'package:chamsou/Agency/orders/view_models/agency_orders_vm.dart';

class AgencyDashboardStats {
  final int total;
  final int pending;
  final int confirmed;
  final int revenue;

  const AgencyDashboardStats({
    required this.total,
    required this.pending,
    required this.confirmed,
    required this.revenue,
  });
}

final agencyDashboardStatsProvider = Provider<AgencyDashboardStats>((ref) {
  final reservations = ref.watch(agencyOrdersProvider).value ?? [];
  return AgencyDashboardStats(
    total: reservations.length,
    pending: reservations
        .where((r) => r.reservation.status == ReservationStatus.pending)
        .length,
    confirmed: reservations
        .where((r) => r.reservation.status == ReservationStatus.confirmed)
        .length,
    revenue: reservations
        .where((r) => r.reservation.status == ReservationStatus.confirmed)
        .fold(0, (sum, r) => sum + r.propertyPrice),
  );
});
