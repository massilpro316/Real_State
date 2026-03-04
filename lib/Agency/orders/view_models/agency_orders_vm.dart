import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:chamsou/Features/reservations/model/reservation_model.dart';
import 'package:chamsou/Shared/providers/auth_provider.dart';
import 'package:chamsou/Agency/orders/repositories/agency_orders_repository.dart';

class AgencyOrdersNotifier
    extends AsyncNotifier<List<ReservationWithDetails>> {
  @override
  Future<List<ReservationWithDetails>> build() async {
    final user = ref.watch(currentUserProvider);
    if (user == null) return [];
    final repo = ref.read(agencyOrdersRepositoryProvider);
    return repo.getOrders(user.id);
  }

  Future<void> updateStatus(
      String orderId, ReservationStatus status) async {
    final repo = ref.read(agencyOrdersRepositoryProvider);
    await repo.updateStatus(orderId, status);
    ref.invalidateSelf();
  }
}

final agencyOrdersProvider =
    AsyncNotifierProvider<AgencyOrdersNotifier, List<ReservationWithDetails>>(
  AgencyOrdersNotifier.new,
);
